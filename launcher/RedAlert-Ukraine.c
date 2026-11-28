#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <wchar.h>

static const wchar_t title[] = L"Red Alert: Ukraine - OpenRA Edition";

static int show_error(const wchar_t *message)
{
    MessageBoxW(NULL, message, title, MB_OK | MB_ICONERROR);
    return 1;
}

static BOOL check_file(wchar_t *path, size_t size, const wchar_t *directory,
    const wchar_t *filename)
{
    if (swprintf(path, size, L"%ls%ls", directory, filename) < 0)
        return FALSE;

    DWORD attributes = GetFileAttributesW(path);
    return attributes != INVALID_FILE_ATTRIBUTES && !(attributes & FILE_ATTRIBUTE_DIRECTORY);
}

int WINAPI WinMain(HINSTANCE instance, HINSTANCE previous, LPSTR arguments, int show)
{
    (void)instance;
    (void)previous;
    (void)arguments;
    (void)show;

    static wchar_t directory[32768];
    static wchar_t path[32768];
    DWORD length = GetModuleFileNameW(NULL, directory, ARRAYSIZE(directory));
    if (length == 0 || length >= ARRAYSIZE(directory))
        return show_error(L"Не вдалося визначити теку запуску.");

    wchar_t *separator = wcsrchr(directory, L'\\');
    if (!separator)
        return show_error(L"Не вдалося визначити теку запуску.");

    separator[1] = L'\0';

    if (!check_file(path, ARRAYSIZE(path), directory, L"mods\\ra-ukraine\\mod.yaml")
        || !check_file(path, ARRAYSIZE(path), directory, L"mods\\ra-ukraine-content\\mod.yaml")
        || !check_file(path, ARRAYSIZE(path), directory, L"RedAlert.exe"))
    {
        return show_error(L"Розпакуйте весь архів мода в теку OpenRA, де міститься RedAlert.exe.");
    }

    wchar_t command[] = L"RedAlert.exe Game.Mod=ra-ukraine";
    STARTUPINFOW startup = { .cb = sizeof(startup) };
    PROCESS_INFORMATION process = { 0 };
    if (!CreateProcessW(path, command, NULL, NULL, FALSE, 0, NULL, directory, &startup, &process))
    {
        DWORD error = GetLastError();
        wchar_t message[192];
        swprintf(message, ARRAYSIZE(message), L"Не вдалося запустити OpenRA. Код помилки Windows: %lu.", error);
        return show_error(message);
    }

    CloseHandle(process.hThread);
    CloseHandle(process.hProcess);
    return 0;
}
