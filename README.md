# Red Alert: Ukraine - OpenRA Edition

[Версії та зміни](CHANGELOG.md)

Мод для OpenRA `release-20250330` додає українську фракцію до Red Alert. Українська локалізація вмикається автоматично під час запуску мода. Вона охоплює меню, налаштування, редактор мап, підказки, сповіщення, описи юнітів усіх фракцій та кампанії Red Alert.

Розпакуйте архів у теку OpenRA поруч із `RedAlert.exe`, щоб обидва пакети мода потрапили до `OpenRA/mods`. Запустіть мод через `RedAlert-Ukraine.exe` або `RedAlert-Ukraine.cmd`. Якщо Windows блокує ці файли, створіть ярлик на встановлений `RedAlert.exe` із параметром `Game.Mod=ra-ukraine`. [Докладне встановлення](INSTALL.md)

Якщо Windows блокує `OpenRA.Mods.Ukraine.dll` із помилкою `0x800711C7`, розпакуйте сумісну збірку в теку OpenRA та відкрийте мод через ярлик. У ній місії кампаній мають оригінальні тексти, бій у меню може бути стандартним, а ракета «Фламінго» з’являється після заряджання. [Завантажити сумісну збірку](OpenRA-Red-Alert-Ukraine-1.5.5-Compatibility.zip)

## Локалізація

- `mods/ra-ukraine/fluent/common` і `fluent/ra` містять переклади каталогів OpenRA й Red Alert. Ідентифікатори й параметри Fluent відповідають оригінальним каталогам версії `release-20250330`.
- `mods/ra-ukraine/fluent/ukraine.ftl` містить тексти української фракції, а `mods/ra-ukraine-content/installer.ftl` — тексти встановлювача.
- `fluent/maps/mission-text.json` містить переклади назв, брифінгів і окремих рядків сценаріїв. Мод застосовує їх під час читання штатних мап. Збереження та повтори, створені до локалізації на відповідних місіях, можуть посилатися на старий ідентифікатор мапи. Ролики, написи в графіці та назви сторонніх мап зберігають мову джерела.

Каталоги рушія й кампаній та конфігурація встановлювача походять з [OpenRA release-20250330](https://github.com/OpenRA/OpenRA/tree/release-20250330) і поширюються за [GPL-3.0-or-later](mods/ra-ukraine/fluent/COPYING.OpenRA).


## Підготовка релізу

Додайте новий запис на початку `CHANGELOG.md` із заголовком `## MAJOR.MINOR.PATCH`. Для наступного виправлення збільшуйте останнє число. Записи йдуть від найновішого до найстарішого.

Запустіть `python3 tools/build-release.py` з робочої копії Git. Скрипт оновить `Metadata.Version` в обох маніфестах OpenRA та збере два ZIP у `dist/`. Меню показує версію з маніфесту, а сумісний пакет додає до неї суфікс `-compat`. Додайте оновлені маніфести до коміту разом із ченджлогом.

Для публікації в `dual-launcher` замініть сумісний ZIP у корені репозиторію новим і оновіть посилання на нього в цьому README.

## Збірка лаунчера для Windows x64

З кореня репозиторію, з установленим Zig 0.15.2:

```sh
zig rc /fo launcher/RedAlert-Ukraine.res launcher/RedAlert-Ukraine.rc
zig cc -target x86_64-windows-gnu -Os -Wl,--subsystem,windows -s -o RedAlert-Ukraine.exe launcher/RedAlert-Ukraine.c launcher/RedAlert-Ukraine.res -luser32
```
