# Red Alert: Ukraine - OpenRA Edition

**Версія 1.5.0** · [Нотатки до релізу](CHANGELOG.md)

Мод для OpenRA `release-20250330` додає українську фракцію до Red Alert. Українська локалізація вмикається автоматично під час запуску мода. Вона охоплює меню, налаштування, редактор мап, підказки, сповіщення, описи юнітів усіх фракцій та кампанії Red Alert.

Розпакуйте архів у теку OpenRA поруч із `RedAlert.exe`, щоб обидва пакети мода потрапили до `OpenRA/mods`. Запустіть мод через `RedAlert-Ukraine.exe` або `RedAlert-Ukraine.cmd`. Якщо Windows блокує ці файли, створіть ярлик на встановлений `RedAlert.exe` із параметром `Game.Mod=ra-ukraine`. [Докладне встановлення](INSTALL.md)

Якщо Windows блокує `OpenRA.Mods.Ukraine.dll` із помилкою `0x800711C7`, розпакуйте сумісну збірку в теку OpenRA та відкрийте мод через ярлик. У ній місії кампаній мають оригінальні тексти, бій у меню може бути стандартним, а ракета «Фламінго» з’являється під час запуску. [Завантажити сумісну збірку](OpenRA-Red-Alert-Ukraine-1.5.0-Compatibility.zip)

## Локалізація

- `mods/ra-ukraine/fluent/common` і `fluent/ra` містять переклади каталогів OpenRA й Red Alert. Ідентифікатори й параметри Fluent відповідають оригінальним каталогам версії `release-20250330`.
- `mods/ra-ukraine/fluent/ukraine.ftl` містить тексти української фракції, а `mods/ra-ukraine-content/installer.ftl` — тексти встановлювача.
- `fluent/maps/mission-text.json` містить переклади назв, брифінгів і окремих рядків сценаріїв. Мод застосовує їх під час читання штатних мап. Збереження та повтори, створені до локалізації на відповідних місіях, можуть посилатися на старий ідентифікатор мапи. Ролики, написи в графіці та назви сторонніх мап зберігають мову джерела.

Каталоги рушія й кампаній та конфігурація встановлювача походять з [OpenRA release-20250330](https://github.com/OpenRA/OpenRA/tree/release-20250330) і поширюються за [GPL-3.0-or-later](mods/ra-ukraine/fluent/COPYING.OpenRA).


## Збірка лаунчера для Windows x64

З кореня репозиторію, з установленим Zig 0.15.2:

```sh
zig rc /fo launcher/RedAlert-Ukraine.res launcher/RedAlert-Ukraine.rc
zig cc -target x86_64-windows-gnu -Os -Wl,--subsystem,windows -s -o RedAlert-Ukraine.exe launcher/RedAlert-Ukraine.c launcher/RedAlert-Ukraine.res -luser32
```
