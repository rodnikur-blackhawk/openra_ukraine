#!/usr/bin/env python3
"""Sync OpenRA manifests from CHANGELOG.md and package both builds."""

import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
MOD = "mods/ra-ukraine"
CONTENT = "mods/ra-ukraine-content"
MANIFESTS = (f"{MOD}/mod.yaml", f"{CONTENT}/mod.yaml")
DLL = f"{MOD}/OpenRA.Mods.Ukraine.dll"


def release_version():
    changelog = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    versions = re.findall(r"^## ([0-9]+\.[0-9]+\.[0-9]+)$", changelog, re.MULTILINE)
    numbers = [tuple(map(int, version.split("."))) for version in versions]
    if not versions or numbers != sorted(set(numbers), reverse=True):
        raise ValueError("Use distinct '## MAJOR.MINOR.PATCH' headings, newest first.")
    return versions[0]


def set_version(manifest, version):
    updated, count = re.subn(
        r"(?m)^(Metadata:\n(?:\t[^\n]*\n)*?\tVersion: )[^\n]+$",
        lambda match: match[1] + version,
        manifest,
    )
    if count != 1:
        raise ValueError("Expected one Metadata.Version in the OpenRA manifest.")
    return updated


def replace_once(text, original, replacement):
    if text.count(original) != 1:
        raise ValueError(f"Compatibility build expected one occurrence of {original!r}")
    return text.replace(original, replacement)


def compatibility_files(manifests, version):
    compatible_version = f"{version}-compat"
    mod_manifest = replace_once(
        manifests[MANIFESTS[0]], "FileSystem: UkrainianContentFileSystem\n",
        "FileSystem: ContentInstallerFileSystem\n",
    )
    mod_manifest = replace_once(mod_manifest, "\tukrainian-ra-maps|maps: System\n", "\tra|maps: System\n")
    mod_manifest = replace_once(mod_manifest, f", {DLL}\n", "\n")

    rules_path = f"{MOD}/rules/ukraine.yaml"
    rules = (ROOT / rules_path).read_text(encoding="utf-8")
    launch_power = re.search(r"(?m)^\tNukePower@flamingo:\n((?:\t\t[^\n]*\n)+)", rules)
    charge = re.search(r"(?m)^\t\tChargeInterval: ([0-9]+)$", launch_power[1] if launch_power else "")
    if not charge:
        raise ValueError("Expected a charge interval for the Flamingo support power.")
    # Cloak receives the stock support-power activation event and restarts its timer.
    # A dedicated detector for each player keeps this visual timer from providing stealth.
    rules = replace_once(
        rules,
        "\tGrantConditionOnSupportPowerReady:\n"
        "\t\tCondition: flamingo-ready\n",
        "\tExternalCondition@FLAMINGOTIMER:\n"
        "\t\tCondition: flamingo-timer-enabled\n"
        "\tExternalCondition@FLAMINGOTIMERRESET:\n"
        "\t\tCondition: flamingo-timer-reset\n"
        "\tCloak@FLAMINGOREADY:\n"
        f"\t\tInitialDelay: {charge[1]}\n"
        f"\t\tCloakDelay: {charge[1]}\n"
        "\t\tUncloakOn: SupportPower\n"
        "\t\tCloakedCondition: flamingo-ready\n"
        "\t\tCloakStyle: None\n"
        "\t\tDetectionTypes: FlamingoReady\n"
        "\t\tPauseOnCondition: disabled || build-incomplete\n"
        "\t\tRequiresCondition: flamingo-timer-enabled && !flamingo-timer-reset\n",
    )
    rules += (
        "\n\nflamingo-ready-detector:\n"
        "\tAlwaysVisible:\n"
        "\tImmobile:\n"
        "\t\tOccupiesSpace: false\n"
        "\tDetectCloaked@FLAMINGOREADY:\n"
        "\t\tDetectionTypes: FlamingoReady\n"
        "\t\tRange: 1000000c0\n"
    )

    install = (ROOT / "tools/INSTALL.compat.md").read_text(encoding="utf-8").replace("@VERSION@", version)
    return {
        MANIFESTS[0]: set_version(mod_manifest, compatible_version),
        MANIFESTS[1]: set_version(manifests[MANIFESTS[1]], compatible_version),
        rules_path: rules,
        "INSTALL.md": install,
        f"{MOD}/INSTALL.md": install,
    }


def release_paths():
    tracked = subprocess.check_output(
        ["git", "ls-files", "-z", "--", "README.md", "INSTALL.md", "CHANGELOG.md",
         "RedAlert-Ukraine.exe", "RedAlert-Ukraine.cmd", "launcher", MOD, CONTENT],
        cwd=ROOT,
    )
    return sorted(set(tracked.decode("utf-8").rstrip("\0").split("\0")))


def write_archive(output, paths, overrides):
    with ZipFile(output, "w", compression=ZIP_DEFLATED) as archive:
        for path in paths:
            if path in overrides:
                archive.writestr(path, overrides[path])
            else:
                archive.write(ROOT / path, path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-dir", type=Path, default=ROOT / "dist")
    args = parser.parse_args()

    version = release_version()
    manifests = {
        path: set_version((ROOT / path).read_text(encoding="utf-8"), version)
        for path in MANIFESTS
    }
    compatible = compatibility_files(manifests, version)
    paths = release_paths()
    compatible_paths = [
        path for path in paths
        if path in {"CHANGELOG.md", "INSTALL.md"}
        or (path.startswith((f"{MOD}/", f"{CONTENT}/"))
            and not path.startswith(f"{MOD}/src/")
            and Path(path).suffix.lower() not in {".dll", ".exe", ".cmd"})
    ]

    output_dir = args.output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    name = f"OpenRA-Red-Alert-Ukraine-{version}"
    with TemporaryDirectory(dir=output_dir) as temporary:
        staging = Path(temporary)
        full_zip = staging / f"{name}.zip"
        compat_zip = staging / f"{name}-Compatibility.zip"
        write_archive(full_zip, paths, manifests)
        write_archive(compat_zip, compatible_paths, compatible)
        for archive in (full_zip, compat_zip):
            print(archive.replace(output_dir / archive.name))

    for path, manifest in manifests.items():
        target = ROOT / path
        if target.read_text(encoding="utf-8") != manifest:
            target.write_text(manifest, encoding="utf-8")


if __name__ == "__main__":
    main()
