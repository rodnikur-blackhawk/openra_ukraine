## Buttons

button-cancel = Скасувати
button-retry = Повторити
button-back = Назад
button-continue = Продовжити
button-quit = Вийти

## Server Orders

notification-custom-rules = Ця мапа містить власні правила. Перебіг гри може відрізнятися.
notification-map-bots-disabled = На цій мапі боти недоступні.
notification-two-humans-required = Для початку матчу потрібні щонайменше два гравці.
notification-unknown-server-command = Невідома команда сервера: { $command }.
notification-admin-start-game = Тільки хост може почати гру.
notification-no-start-until-required-slots-full = Заповніть усі обов’язкові місця, щоб почати гру.
notification-no-start-without-players = Для початку гри потрібні гравці.
notification-insufficient-enabled-spawn-points = Увімкніть більше стартових позицій, щоб почати гру.
notification-malformed-command = Некоректна команда { $command }.
notification-state-unchanged-ready = Скасуйте готовність, щоб внести зміни.
notification-invalid-faction-selected = Недоступна фракція: { $faction }.
notification-state-unchanged-game-started = Стан не може бути змінений після того, як почалася гра ({ $command }).
notification-requires-host = Тільки хост може це зробити.
notification-invalid-bot-slot = Не додавати боти до слота іншим клієнтом.
notification-invalid-bot-type = Недійсний тип бота.
notification-admin-change-map = Тільки хост може змінити карту.
notification-player-disconnected = { $player } від’єднався.
notification-team-player-disconnected = { $player } (команда { $team }) від’єднався.
notification-observer-disconnected = Спостерігач { $player } від’єднався.
notification-unknown-map = Сервер не знайшов мапу.
notification-searching-map = Пошук мапи в Центрі ресурсів…
notification-admin-change-configuration = Тільки хост може змінити конфігурацію.
notification-changed-map = { $player } вибрав мапу «{ $map }».
notification-option-changed = { $player } змінив параметр «{ $name }» на «{ $value }».
notification-you-were-kicked = Вас виключено із сервера.
notification-admin-kicked = { $admin } виключив гравця { $player } із сервера.
notification-kicked = Гравця { $player } виключено із сервера.
notification-temp-ban = { $admin } тимчасово заблокував гравця { $player }.
notification-admin-transfer-admin = Лише адміністратор може передати свої права іншому гравцеві.
notification-admin-move-spectators = Лише організатор може перевести гравців у спостерігачі.
notification-empty-slot = Це місце порожнє.
notification-move-spectators = { $admin } перевів гравця { $player } у спостерігачі.
notification-nick-changed = Гравець { $player } змінив ім’я на { $name }.
notification-player-dropped = Гравця від’єднано через вичерпання часу очікування.
notification-connection-problems = Проблеми зі з’єднанням у гравця { $player }
notification-timeout-dropped = Гравця { $player } від’єднано через вичерпання часу очікування.
notification-timeout-dropped-in = Гравця { $player } буде від’єднано за { $timeout } с.
notification-error-game-started = У гру вже розпочато.
notification-requires-password = Для входу на сервер потрібен пароль.
notification-incorrect-password = Некоректний пароль.
notification-incompatible-mod = Сервер працює несумісним модом.
notification-incompatible-version = Сервер працює несумісною версією.
notification-incompatible-protocol = Сервер працює несумісним протоколом.
notification-you-were-banned = Доступ до сервера заблоковано.
notification-you-were-temp-banned = Доступ до сервера тимчасово заблоковано.
notification-game-full = Вільних місць у грі немає.
notification-new-admin = { $player } тепер адміністратор.
notification-option-locked = { $option } не можна змінити.
notification-invalid-configuration-command = Некоректна команда налаштування.
notification-admin-option = Лише організатор може змінити цей параметр.
notification-error-number-teams = Некоректна кількість команд: { $raw }.
notification-admin-kick = Лише організатор може виключати гравців.
notification-kick-self = Організатор не може виключити себе.
notification-kick-none = Немає в цьому слоті.
notification-no-kick-game-started = Після початку гри можна виключати лише спостерігачів і гравців, які програли.
notification-admin-clear-spawn = Лише адміністратор може скинути стартові позиції.
notification-spawn-occupied = Цю стартову позицію вже зайнято.
notification-spawn-locked = Цю стартову позицію закріплено за іншим місцем.
notification-admin-lobby-info = До послуг гостей також доступні послуги лобі-провайдера.
notification-invalid-lobby-info = Некоректні дані лобі.
notification-player-color-terrain = Колір змінено, щоб він краще відрізнявся від місцевості.
notification-player-color-player = Колір змінено, щоб він краще відрізнявся від кольору іншого гравця.
notification-invalid-player-color = Не вдалося визначити допустимий колір. Вибрано випадковий.
notification-invalid-error-code = Не вдалося записати повідомлення про помилку.
notification-master-server-connected = З’єднано з головним сервером.
notification-master-server-error = Не вдалося з’єднатися з головним сервером.
notification-game-offline = Гра не відображається в загальнодоступному списку серверів.
notification-no-port-forward = Порт сервера недоступний з інтернету.
notification-blacklisted-server-name = Назва сервера містить заборонене слово.
notification-requires-authentication = Для входу потрібен обліковий запис форуму OpenRA.
notification-no-permission-to-join = Ви не маєте дозволу приєднатися до цього сервера.
notification-slot-closed = Організатор закрив ваше місце.

## LobbySettingsNotification

notification-lobby-option = { $name }: { $value }.

## ServerOrders, UnitOrders

notification-joined = { $player } приєднався до гри.
notification-lobby-disconnected = { $player } вийшов із гри.

## UnitOrders

notification-game-has-started = Гра почалася.
notification-game-saved = Гра збережена.
notification-game-paused = { $player } призупинив гру.
notification-game-unpaused = { $player } відновив гру.

## Server

notification-game-started = Гра почалася.

## PlayerMessageTracker

notification-chat-temp-disabled = Чат вимкнено. Спробуйте ще раз за { $remaining } с.

## VoteKickTracker

notification-unable-to-start-a-vote = Неможливо почати голосування.
notification-insufficient-votes-to-kick = Недостатньо голосів, щоб виключити гравця { $kickee }.
notification-kick-already-voted = Ви вже проголосили.
notification-vote-kick-started = { $kicker } почав голосування за виключення гравця { $kickee }.
notification-vote-kick-in-progress = За виключення гравця { $kickee } проголосувало { $percentage }% гравців.
notification-vote-kick-ended = Голосування за виключення гравця { $kickee } не набрало достатньо голосів.

## ActorEditLogic

label-duplicate-actor-id = Дублікат Актор ID
label-actor-id = Введіть номер мобільного, який Ви вказали при укладаннi договору з банком
label-actor-owner = Власники

## ActorSelectorLogic

label-actor-type = Тип: { $actorType }

## CommonSelectorLogic

options-common-selector =
    .search-results = Результати пошуку
    .all = Усі
    .multiple = Кілька років
    .none = Немає

## SaveMapLogic

label-unpacked-map = розпакування
dialog-save-map-failed =
    .title = Не вдалося зберегти карту
    .prompt = Див. Debug.log для деталей.
    .confirm = Гаразд
dialog-overwrite-map-failed =
    .title = Зареєструватися
    .prompt =
        Збережіть вас перезаписати
        вже існуюча карта.
    .confirm = Зберегти
dialog-overwrite-map-outside-edit =
    .title = Зареєструватися
    .prompt =
        Карта була відредагована з-за редактора.
        Збережіть, ви можете перезаписати прогрес.
    .confirm = Зберегти
notification-save-current-map = Збережена поточна карта.

## GameInfoLogic

menu-game-info =
    .objectives = Завдання
    .briefing = Брифінг
    .options = Налаштування
    .debug = Дебюг
    .chat = Чат

## GameInfoObjectivesLogic, GameInfoStatsLogic

label-mission-in-progress = Триває
label-mission-accomplished = Виконано
label-mission-failed = Провалено

## GameInfoStatsLogic

label-client-state-disconnected = Від’єднано
label-mute-player = Вимкнути звук гравця
label-unmute-player = Увімкнути звук гравця
button-kick-player = Виключити гравця
button-vote-kick-player = Голосувати за виключення
dialog-kick =
    .title = Виключити { $player }?
    .prompt = Цей гравець більше не зможе приєднатися до поточної гри.
    .confirm = Виключити
dialog-vote-kick =
    .title = Почати голосування за виключення гравця { $player }?
    .prompt = Цей гравець більше не зможе приєднатися до поточної гри.
    .prompt-break-bots = Якщо виключити адміністратора гри, пов’язані боти також залишать гру ({ $bots }).
    .vote-start = Почати голосування
    .vote-for = За
    .vote-against = Проти
    .vote-cancel = Утриматися
notification-vote-kick-disabled = Голосування за виключення на цьому сервері вимкнене.

## GameTimerLogic

label-paused = Пауза
label-max-speed = Максимальна швидкість
label-replay-speed = Швидкість: { $percentage }%
label-replay-complete = Переглянуто: { $percentage }%

## LobbyLogic, InGameChatLogic

label-chat-disabled = Чат вимкнено
label-chat-availability = Чат стане доступним за { $seconds } с…

## LobbyLogic, ServerListLogic

label-bot-player = Бот

## IngameMenuLogic

menu-ingame =
    .leave = Вийти
    .abort = Перервати місію
    .restart = Почати заново
    .surrender = Здатися
    .load-game = Завантажити гру
    .save-game = Зберегти гру
    .music = Музика
    .settings = Налаштування
    .return-to-map = Повернутися на мапу
    .resume = Продовжити
    .save-map = Зберегти мапу
    .exit-map = Вийти з редактора
dialog-leave-mission =
    .title = Вихід із місії
    .prompt = Вийти з гри й повернутися до меню?
    .confirm = Вийти
    .cancel = Залишитися
dialog-restart-mission =
    .title = Почати заново
    .prompt = Почати місію заново?
    .confirm = Почати заново
    .cancel = Залишитися
dialog-surrender =
    .title = Здатися
    .prompt = Ви справді хочете здатися?
    .confirm = Здатися
    .cancel = Залишитися
dialog-error-max-player =
    .title = Помилка: Макс кількість гравців перевищено
    .prompt = Є занадто багато гравців, які визначаються ({ $players }/{ $max }).
    .confirm = Назад
dialog-exit-map-editor =
    .title = Редактор Exit Map
    .prompt-unsaved = Виграти і втратити всі незгоджені зміни?
    .prompt-deleted = Карта може бути видалена за межами редактора
    .confirm-anyway = В будь-якому випадку
    .confirm = Вийти
dialog-play-map-warning =
    .title = Зареєструватися
    .prompt =
        Карта може бути видалена або містить
        помилки, які запобігають її завантаженню.
    .cancel = Океа
dialog-exit-to-map-editor =
    .title = Залишити коментар
    .prompt = Залиште цю гру і поверніть до редактора?
    .confirm = Редактор
    .cancel = Проживання

## IngamePowerBarLogic
## IngamePowerCounterLogic

label-power-usage = Енергія: { $usage } із { $capacity }
label-infinite-power = Необмежено

## IngameSiloBarLogic
## IngameCashCounterLogic

label-silo-usage = Заповнення сховища: { $usage } із { $capacity }

## ObserverShroudSelectorLogic

options-shroud-selector =
    .all-players = Усі гравці
    .disable-shroud = Відкрити всю мапу
    .other = Інші

## ObserverStatsLogic

options-observer-stats =
    .none = Без статистики
    .basic = Основне
    .economy = Економіка
    .production = Виробництво
    .support-powers = Підтримка
    .combat = Бій
    .army = Війська
    .earnings-graph = Графік доходів
    .army-graph = Графік військ

## WorldTooltipLogic

label-unrevealed-terrain = Нерозвідана місцевість

## DownloadPackageLogic

label-downloading = Завантаження { $title }
label-fetching-mirror-list = Отримання списку дзеркал…
label-downloading-from = Завантаження з { $host } { $received } { $suffix }
label-downloading-from-progress = Завантаження з { $host } { $received } / { $total } { $suffix } ({ $progress }%)
label-unknown-host = Невідомий хост
label-download-failed = Не вдалося завантажити
label-verifying-archive = Перевірка архіву
label-archive-validation-failed = Не вдалося перевірити архів
label-extracting-archive = Розпакування архіву…
label-extracting-archive-entry = Розпакування { $entry }
label-archive-extraction-failed = Не вдалося розпакувати архів
label-mirror-selection-failed = Завантаження недоступне. Встановіть файли з оригінального диска.

## InstallFromSourceLogic

label-detecting-sources = Виявлення дисків
label-checking-sources = Перевірити джерела
label-searching-source-for = Шукаємо { $title }
label-content-package-installation = Виберіть пакети для встановлення:
label-game-sources = Ігрові джерела
label-digital-installs = Цифрові установки
label-game-content-not-found = Зміст гри Не знайдено
label-alternative-content-sources = Будь ласка, вставте або встановіть один з наступних джерел вмісту:
label-installing-content = Встановлення контенту
label-copying-filename = Копіювання { $filename }
label-copying-filename-progress = Копіювання { $filename } ({ $progress }%)
label-installation-failed = Монтаж Незрощений
label-check-install-log = Подробиці у файлі install.log у теці журналів.
label-extracting-filename = Вилучення { $filename }
label-extracting-filename-progress = Вилучення { $filename } ({ $progress }%)

## ModContentLogic

button-manual-install = Ручна установка

## KickClientLogic

dialog-kick-client =
    .prompt = Виключити { $player }?

## KickSpectatorsLogic

dialog-kick-spectators =
    .prompt =
        { $count ->
            [one] Ви впевнені, що ви хочете кинути один глядач?
           *[other] Ви впевнені, що ви хочете { $count } глядачі?
        }

## LobbyLogic

options-slot-admin =
    .add-bots = Додати
    .remove-bots = Вибрані
    .configure-bots = Налаштувати боти
    .teams-count = { $count } Команди
    .humans-vs-bots = Люди проти ботів
    .free-for-all = Безкоштовно для всіх
    .configure-teams = Налаштувати команди

## LobbyLogic, InGameChatLogic

button-general-chat = Усі
button-team-chat = Команда

## LobbyOptionsLogic, MissionBrowserLogic

label-not-available = Недоступний

## LobbyUtils

options-lobby-slot =
    .slot = Місце
    .open = Відкрите
    .closed = Закрите
    .bots = Боти
    .bots-disabled = Боти вимкнені

## MapPreviewLogic

label-connecting = З'єднання...
label-downloading-map = Завантаження { $size } КБ
label-downloading-map-progress = Завантаження { $size } кБ ({ $progress }%)
button-retry-install = Повторити встановлення
button-retry-search = Повторити пошук

## also MapChooserLogic

label-created-by = Створено { $author }

## SpawnSelectorTooltipLogic

label-disabled-spawn = Стартову позицію вимкнено
label-available-spawn = Доступна стартова позиція

## DisplaySettingsLogic

options-camera =
    .close = Близько
    .medium = Середньо
    .far = Далеко
    .furthest = Найдалі
options-display-mode =
    .windowed = Віконний
    .legacy-fullscreen = Повноекранний (сумісний)
    .fullscreen = Повноекранний
label-video-display-index = Дисплей { $number }
options-status-bars =
    .standard = Типово
    .show-on-damage = Для пошкоджених
    .always-show = Завжди
options-target-lines =
    .automatic = Автоматично
    .manual = Вручну
    .disabled = Вимкнено
checkbox-frame-limiter = Увімкнути лімітатор рамки ({ $fps } ФПС

## HotkeysSettingsLogic

label-original-notice = Типова клавіша: «{ $key }»
label-duplicate-notice = Клавішу вже призначено дії «{ $key }» у розділі «{ $context }».
hotkey-context-any = Будь-яка

## InputSettingsLogic

options-mouse-scroll-type =
    .disabled = Вимкнено
    .standard = Звичайне
    .inverted = Інвертоване
    .joystick = Джойстик

## InputSettingsLogic, IntroductionPromptLogic

options-control-scheme =
    .classic = Класична
    .modern = Сучасна

## SettingsLogic

dialog-settings-save =
    .title = Потрібен перезапуск
    .prompt = Деякі зміни набудуть чинності після перезапуску гри.
    .cancel = Продовжити
dialog-settings-restart =
    .title = Перезапустити гру зараз?
    .prompt = Деякі зміни набудуть чинності після перезапуску. Перезапустити зараз?
    .confirm = Забронюйте зараз
    .cancel = Решта далі
dialog-settings-reset =
    .title = Скинути { $panel }
    .prompt =
        Ви впевнені, що ви хочете скидати
        всі налаштування в цій панелі?
    .confirm = Скинути
    .cancel = Скасувати

## AssetBrowserLogic

label-all-packages = Всі пакети
label-length-in-seconds = { $length } с

## ConnectionLogic

label-connecting-to-endpoint = Підключення до { $endpoint }...
label-could-not-connect-to-target = Не можна підключитися до { $target }
label-unknown-error = Невідома помилка
label-password-required = Потрібен пароль
label-connection-failed = Не вдалося з’єднатися
notification-mod-switch-failed = Не вдалося перемкнути мод.

## GameSaveBrowserLogic

dialog-rename-save =
    .title = Заощаджувати
    .prompt = Введіть ім'я нового файлу:
    .confirm = Ім'я
dialog-delete-save =
    .title = Видалити вибрані ігри зберегти?
    .prompt = Видалити '{ $save }'.
    .confirm = Видалити
dialog-delete-all-saves =
    .title = Видалити всі ігри економить?
    .prompt =
        { $count ->
            [one] Видалити { $count } Збережіть.
           *[other] Видалити { $count } економить.
        }
    .confirm = Видалити всі
notification-save-deletion-failed = Не вдалося видалити файл збереження '{ $savePath }'. Див. колоди для деталей.
dialog-overwrite-save =
    .title = Записати збережену гру?
    .prompt = Зареєструватися { $file }?
    .confirm = Зареєструватися

## MainMenuLogic

label-loading-news = Завантаження новин
label-news-retrieval-failed = Не вдалося отримати новини: { $message }
label-news-parsing-failed = Не вдалося прочитати новини: { $message }
label-author-datetime = { $author }, { $datetime }

## MapChooserLogic

label-all-maps = Усі мапи
label-no-matches = Збігів немає
label-player-count =
    { $players ->
        [one] { $players } Гравець
       *[other] { $players } Гравці
    }
label-map-size-huge = (Величезна)
label-map-size-large = (Велика)
label-map-size-medium = (Середня)
label-map-size-small = (Мала)
label-map-searching-count =
    { $count ->
        [one] Пошук ресурсного центру OpenRA { $count } мапи...
       *[other] Пошук ресурсного центру OpenRA { $count } Карти...
    }
label-map-unavailable-count =
    { $count ->
        [one] { $count } Карта не знайдено на ресурсному центрі OpenRA
       *[other] { $count } не знайдено на ресурсному центрі OpenRA
    }
notification-map-deletion-failed = В’язаний для видалення карти '{ $map }'. Див. файл debug.log для деталей.
dialog-delete-map =
    .title = Видалити карту
    .prompt = Видалити карту '{ $title }'?
    .confirm = Видалити
dialog-delete-all-maps =
    .title = Видалити карти
    .prompt = Видалити всі карти на цій сторінці?
    .confirm = Видалити
options-order-maps =
    .player-count = Гравці
    .title = Головна
    .date = Дата проведення
    .size = Розмір

## MissionBrowserLogic

dialog-no-video =
    .title = Відео не встановлена
    .prompt =
        У грі відео можна встановити з
        Меню "Управління контентом" в модному оглядачі.
    .cancel = Назад
dialog-cant-play-video =
    .title = Неможливо грати відео
    .prompt = Хтось пішов неправильно під час відтворення відео.
    .cancel = Назад

## MusicPlayerLogic

label-sound-muted = Аудіо було приглушено в налаштуваннях.
label-no-song-playing = Музика не відтворюється

## MuteHotkeyLogic

label-audio-muted = Звук вимкнено.
label-audio-unmuted = Звук увімкнено.

## PlayerProfileLogic

label-loading-player-profile = Завантаження профілю гравця…
label-loading-player-profile-failed = Не вдалося завантажити профіль гравця.

## ProductionTooltipLogic, EncyclopediaLogic

label-requires = Потрібно: { $prerequisites }.

## ReplayBrowserLogic

label-duration = Тривалість: { $time }
options-replay-type =
    .singleplayer = Одиночна гра
    .multiplayer = Мережева гра
options-winstate =
    .victory = Перемога
    .defeat = Поразка
options-replay-date =
    .today = Сьогодні
    .last-week = Останній 7 днів
    .last-fortnight = Останній 14 днів
    .last-month = Останній 30 днів
options-replay-duration =
    .very-short = До 5 хв
    .short = Короткий (10 хв)
    .medium = Середній (30 хв)
    .long = Довгий (60+ хв)
dialog-rename-replay =
    .title = Rename Респлей
    .prompt = Введіть ім'я нового файлу:
    .confirm = Ім'я
dialog-delete-replay =
    .title = Видалення вибраного відтворення?
    .prompt = Видалити повторення { $replay }?
    .confirm = Видалити
dialog-delete-all-replays =
    .title = Видалити всі вибрані повтори?
    .prompt =
        { $count ->
            [one] Видалити { $count } повторення.
           *[other] Видалити { $count } респлей.
        }
    .confirm = Видалити всі
notification-replay-deletion-failed = Не вдалося видалити файл повторення '{ $file }'. Див. файл debug.log для деталей.

## ReplayUtils

-incompatible-replay-recorded = Записався з
dialog-incompatible-replay =
    .title = Несумісне відтворення
    .prompt = Респлей метаданих не може прочитати.
    .confirm = Гаразд
    .prompt-unknown-version = { -incompatible-replay-recorded } невідомий варіант.
    .prompt-unknown-mod = { -incompatible-replay-recorded } невідомий мод.
    .prompt-unavailable-mod = { -incompatible-replay-recorded } безоплатний мод: { $mod }.
    .prompt-incompatible-version =
        { -incompatible-replay-recorded } несумісна версія:
        { $version }.
    .prompt-unavailable-map =
        { -incompatible-replay-recorded } мапа недоступна:
        { $map }.
# SelectUnitsByTypeHotkeyLogic
nothing-selected = Ніщо вибрано.

## SelectUnitsByTypeHotkeyLogic, SelectAllUnitsHotkeyLogic

selected-units-across-screen =
    { $units ->
        [one] Вибраний один блок по екрану.
       *[other] Вибрані { $units } блоки на екрані.
    }
selected-units-across-map =
    { $units ->
        [one] Вибраний один блок по карті.
       *[other] Вибрані { $units } одиниці по карті.
    }

## ServerCreationLogic

label-internet-server-nat-A = Статус на сервери
label-internet-server-nat-B-enabled = Увімкнути
label-internet-server-nat-B-not-supported = Не підтримується
label-internet-server-nat-B-disabled = Вимкнено
label-internet-server-nat-C = ):
label-local-server = Статус на сервери
dialog-server-creation-failed =
    .prompt = Чи не слухайте на порту { $port }.
    .prompt-port-used = Перевірити, якщо порт вже використовується.
    .prompt-error = Помилка: "{ $message }" ({ $code }).
    .title = Створення серверів, розміщених на сайті
    .cancel = Назад

## ServerListLogic

label-players-online-count =
    { $players ->
        [one] { $players } Гравці онлайн
       *[other] { $players } Гравці онлайн
    }
label-search-status-failed = Переміщений до списку запитів.
label-search-status-no-games = Не знайдено ігор. Спробуйте змінити фільтри.
label-no-server-selected = Ні Сервер вибрано
label-map-status-searching = Шукаємо...
label-map-classification-unknown = Невідомі карти
label-players-count =
    { $players ->
        [0] Ні плеєри
        [one] Один гравець
       *[other] { $players } Гравці
    }
label-bots-count =
    { $bots ->
        [0] Немає ботів
        [one] Один бот
       *[other] { $bots } Боти
    }

## ServerListLogic, ReplayBrowserLogic, ObserverShroudSelectorLogic

label-players = Гравці

## ServerListLogic, GameInfoStatsLogic

label-spectators = Спектратори
label-spectators-count =
    { $spectators ->
        [0] Немає Спектраторів
        [one] Один спостерігач
       *[other] { $spectators } Спектратори
    }

## ServerlistLogic, GameInfoStatsLogic, ObserverShroudSelectorLogic, SpawnSelectorTooltipLogic, ReplayBrowserLogic

label-team-name = Команда { $team }
label-no-team = Немає команди
label-playing = Грати
label-waiting = Очікування
label-other-players-count =
    { $players ->
        [one] Один інший гравець
       *[other] { $players } інші гравці
    }
label-in-progress-for =
    { $minutes ->
        [0] Ведуться менше хвилини.
        [one] Вступ до { $minutes } хвилина.
       *[other] Вступ до { $minutes } хвилини.
    }
label-password-protected = Захист пароля
label-waiting-for-players = Очікується гравцям
label-server-shutting-down = Сервер вимкнено
label-unknown-server-state = Невідомий стан сервера

## Game

notification-saved-screenshot = Збережено скріншот { $filename }

## ChatCommands

notification-invalid-command = { $name } не є дійсним командуванням.

## DebugVisualizationCommands

description-combat-geometry = торкнутися бойової геометрії накладка.
description-render-geometry = торкнувшись, надаючи геометрію накладки.
description-screen-map-overlay = накладка на екрані.
description-depth-buffer = накладки глибини буфера.
description-actor-tags-overlay = накладає акторські теги.

## DevCommands

notification-cheats-disabled = Зрада вимкнена.
notification-invalid-cash-amount = Неоцінна сума готівки.
description-toggle-visibility = контроль видимості та міні-карти.
description-give-cash = дає за замовчуванням або вказану кількість грошей.
description-give-cash-all = надає за замовчуванням або вказану кількість грошей для всіх гравців і AI.
description-instant-building = торкнувшись миттєвого будівництва.
description-build-anywhere = Можливість побудови будь-якої складності.
description-unlimited-power = торкнувшись нескінченної потужності.
description-enable-tech = переключає здатність будувати все.
description-fast-charge = торкнувшись під час зарядки потужності.
description-dev-cheat-all = Вимкніть всі обмани і ви отримаєте гроші для вашої неприємності.
description-dev-crash = збиває гру.
description-levelup-actor = додано вказану кількість рівнів до вибраних акторів.
description-player-experience = додає вказану кількість досвіду гравця до власника(-ів) обраних акторів.
description-power-outage = викликає 5-секундний вихід живлення для власника(-ів) обраних акторів.
description-kill-selected-actors = вбиває вибрані актори.
description-dispose-selected-actors = розпоряджує вибрані актори.

## HelpCommands

notification-available-commands = Ось доступні команди:
description-no-description = немає опису.
description-help-description = надає корисну інформацію про різні команди.

## PlayerCommands

description-pause-description = пауза або непристосувати гру.
description-surrender-description = самозахисту все і втратити гру.

## DeveloperMode

notification-cheat-used = Зрада використовується: { $cheat } за допомогою { $player }{ $suffix }.

## CustomTerrainDebugOverlay

description-custom-terrain-debug-overlay = перемикає настройку на накладної місцевості.

## CellTriggerOverlay

description-cell-triggers-overlay = переключає накладення скриптів.

## ExitsDebugOverlay

description-exits-overlay = Відображається вихід на заводи.

## HierarchicalPathFinderOverlay

description-hpf-debug-overlay = переключає ієрархічну перекладку.

## PathFinderOverlay

description-path-debug-overlay = торкнувшись візуалізації шляху пошуку.

## TerrainGeometryOverlay

description-terrain-geometry-overlay = переключає перекриття геометрії місцевості.

## MapOptions, MissionBrowserLogic

options-game-speed =
    .slowest = Найповільніша
    .slower = Повільна
    .normal = Нормальна
    .fast = Швидка
    .faster = Дуже швидка
    .fastest = Найшвидша

## TimeLimitManager

options-time-limit =
    .no-limit = Немає обмежень
    .options = { $minutes } хв
notification-time-limit-expired = Час вичерпано.

## EditorActorBrush

notification-added-actor = Додати { $name } ({ $id })

## EditorCopyPasteBrush

notification-copied-tiles =
    { $amount ->
        [one] Копіюється одна плитка
       *[other] Панчохи { $amount } ковбойши
    }

## EditorDefaultBrush

notification-selected-area = Вибрані площі { $x },{ $y } ({ $width },{ $height })
notification-removed-area = Зняти площу { $x },{ $y } ({ $width },{ $height })
notification-selected-actor = Вибраний актор { $id }
notification-cleared-selection = Очистити вибір
notification-removed-actor = Вибрані { $name } ({ $id })
notification-removed-resource = Вибрані { $type }
notification-moved-actor = Мовний { $id } з { $x1 },{ $y1 } до { $x2 },{ $y2 }

## EditorResourceBrush

notification-added-resource =
    { $amount ->
        [one] Додано одну клітинку { $type }
       *[other] Додати { $amount } клітинки { $type }
    }

## EditorTileBrush

notification-added-tile = Додана плитка { $id }
notification-filled-tile = Начинка з плиткою { $id }

## EditorMarkerLayerBrush

notification-added-marker-tiles =
    { $amount ->
        [one] Додана одна маркерна плитка типу { $type }
       *[other] Додати { $amount } маркерна плитка типу { $type }
    }
notification-removed-marker-tiles =
    { $amount ->
        [one] Вийнята одна маркерна плитка
       *[other] Вибрані { $amount } маркерна плитка
    }
notification-cleared-selected-marker-tiles = Прозорий { $amount } маркерна плитка типу { $type }
notification-cleared-all-marker-tiles = Прозорий { $amount } маркерна плитка

## EditorActionManager

notification-opened = Відкрито

## MapOverlaysLogic

mirror-mode =
    .none = Немає
    .flip = Фліп
    .rotate = Обертання

## ActorEditLogic

notification-edited-actor = Редагування { $name } ({ $id })
notification-edited-actor-id = Редагування { $name } ({ $old-id }-> { $new-id })

## ConquestVictoryConditions, StrategicVictoryConditions

notification-player-is-victorious = Переможець: { $player }.
notification-player-is-defeated = Поразка: { $player }.

## OrderManager

notification-desync-compare-logs = Розсинхронізація на кадрі { $frame }. Порівняйте файл syncreport.log з іншими гравцями.

## SupportPowerTimerWidget

support-power-timer = { $player } — { $support-power }: { $time }

## WidgetUtils

label-win-state-won = Перемога
label-win-state-lost = Поразка

## Player

enumerated-bot-name =
    { $name } { $number ->
       *[zero] { "" }
        [other] { $number }
    }

## ModifiersExts

keycode-modifier =
    .alt = Alt
    .ctrl = Ctrl
    .meta = Meta
    .cmd = Cmd
    .shift = Shift
    .none = Немає

## KeycodeExts

keycode =
    .unknown = Невідома клавіша
    .return = Enter
    .escape = Esc
    .backspace = Backspace
    .tab = Tab
    .space = Пробіл
    .exclaim = !
    .quotedbl = "
    .hash = #
    .percent = %
    .dollar = $
    .ampersand = &
    .quote = '
    .leftparen = (
    .rightparen = )
    .asterisk = *
    .plus = +
    .comma = ,
    .minus = -
    .period = .
    .slash = /
    .number_0 = 0
    .number_1 = 1
    .number_2 = 2
    .number_3 = 3
    .number_4 = 4
    .number_5 = 5
    .number_6 = 6
    .number_7 = 7
    .number_8 = 8
    .number_9 = 9
    .colon = :
    .semicolon = ;
    .less = <
    .equals = =
    .greater = >
    .question = ?
    .at = @
    .leftbracket = [
    .backslash = \
    .rightbracket = ]
    .caret = ^
    .underscore = _
    .backquote = `
    .a = A
    .b = B
    .c = C
    .d = D
    .e = E
    .f = F
    .g = G
    .h = H
    .i = I
    .j = J
    .k = K
    .l = L
    .m = M
    .n = N
    .o = O
    .p = P
    .q = Q
    .r = R
    .s = S
    .t = T
    .u = U
    .v = V
    .w = W
    .x = X
    .y = Y
    .z = Z
    .capslock = CapsLock
    .f1 = F1
    .f2 = F2
    .f3 = F3
    .f4 = F4
    .f5 = F5
    .f6 = F6
    .f7 = F7
    .f8 = F8
    .f9 = F9
    .f10 = F10
    .f11 = F11
    .f12 = F12
    .printscreen = PrintScreen
    .scrolllock = ScrollLock
    .pause = Pause
    .insert = Insert
    .home = Home
    .pageup = PageUp
    .delete = Delete
    .end = End
    .pagedown = PageDown
    .right = →
    .left = ←
    .down = ↓
    .up = ↑
    .numlockclear = Numlock
    .kp_divide = Num /
    .kp_multiply = Num *
    .kp_minus = Num -
    .kp_plus = Num +
    .kp_enter = Num Enter
    .kp_1 = Num 1
    .kp_2 = Num 2
    .kp_3 = Num 3
    .kp_4 = Num 4
    .kp_5 = Num 5
    .kp_6 = Num 6
    .kp_7 = Num 7
    .kp_8 = Num 8
    .kp_9 = Num 9
    .kp_0 = Num 0
    .kp_period = Num .
    .application = Application
    .power = Power
    .kp_equals = Num =
    .f13 = F13
    .f14 = F14
    .f15 = F15
    .f16 = F16
    .f17 = F17
    .f18 = F18
    .f19 = F19
    .f20 = F20
    .f21 = F21
    .f22 = F22
    .f23 = F23
    .f24 = F24
    .execute = Execute
    .help = Help
    .menu = Menu
    .select = Select
    .stop = Stop
    .again = Again
    .undo = Undo
    .cut = Cut
    .copy = Copy
    .paste = Paste
    .find = Find
    .mute = Mute
    .volumeup = VolumeUp
    .volumedown = VolumeDown
    .kp_comma = Num ,
    .kp_equalsas400 = Num (AS400)
    .alterase = AltErase
    .sysreq = SysReq
    .cancel = Cancel
    .clear = Clear
    .prior = Prior
    .return2 = Return
    .separator = Separator
    .out = Out
    .oper = Oper
    .clearagain = Clear / Again
    .crsel = CrSel
    .exsel = ExSel
    .kp_00 = Num 00
    .kp_000 = Num 000
    .thousandsseparator = ThousandsSeparator
    .decimalseparator = DecimalSeparator
    .currencyunit = CurrencyUnit
    .currencysubunit = CurrencySubUnit
    .kp_leftparen = Num (
    .kp_rightparen = Num )
    .kp_leftbrace = Num { "{" }
    .kp_rightbrace = Num { "}" }
    .kp_tab = Num Tab
    .kp_backspace = Num Backspace
    .kp_a = Num A
    .kp_b = Num B
    .kp_c = Num C
    .kp_d = Num D
    .kp_e = Num E
    .kp_f = Num F
    .kp_xor = Num XOR
    .kp_power = Num ^
    .kp_percent = Num %
    .kp_less = Num <
    .kp_greater = Num >
    .kp_ampersand = Num &
    .kp_dblampersand = Num &&
    .kp_verticalbar = Num |
    .kp_dblverticalbar = Num ||
    .kp_colon = Num :
    .kp_hash = Num #
    .kp_space = Num Space
    .kp_at = Num @
    .kp_exclam = Num !
    .kp_memstore = Num MemStore
    .kp_memrecall = Num MemRecall
    .kp_memclear = Num MemClear
    .kp_memadd = Num MemAdd
    .kp_memsubtract = Num MemSubtract
    .kp_memmultiply = Num MemMultiply
    .kp_memdivide = Num MemDivide
    .kp_plusminus = Num +/-
    .kp_clear = Num Clear
    .kp_clearentry = Num ClearEntry
    .kp_binary = Num Binary
    .kp_octal = Num Octal
    .kp_decimal = Num Decimal
    .kp_hexadecimal = Num Hexadecimal
    .lctrl = Лівий Ctrl
    .lshift = Лівий Shift
    .lalt = Лівий Alt
    .lgui = Ліва клавіша ОС
    .rctrl = Правий Ctrl
    .rshift = Правий Shift
    .ralt = Правий Alt
    .rgui = Права клавіша ОС
    .mode = ModeSwitch
    .audionext = AudioNext
    .audioprev = AudioPrev
    .audiostop = AudioStop
    .audioplay = AudioPlay
    .audiomute = AudioMute
    .mediaselect = MediaSelect
    .www = WWW
    .mail = Mail
    .calculator = Calculator
    .computer = Computer
    .ac_search = AC Search
    .ac_home = AC Home
    .ac_back = AC Back
    .ac_forward = AC Forward
    .ac_stop = AC Stop
    .ac_refresh = AC Refresh
    .ac_bookmarks = AC Bookmarks
    .brightnessdown = BrightnessDown
    .brightnessup = BrightnessUp
    .displayswitch = DisplaySwitch
    .kbdillumtoggle = KBDIllumToggle
    .kbdillumdown = KBDIllumDown
    .kbdillumup = KBDIllumUp
    .eject = Eject
    .sleep = Sleep
    .mouse4 = Миша 4
    .mouse5 = Миша 5
