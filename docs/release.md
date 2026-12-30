# Выпуск RestTimer

План и границы выпуска — [спека](specs/2026-11-11-app-store.md).
Публичный бесплатный watch-only релиз, русский и английский, без рекламы,
покупок, регистрации и собственной аналитики. Выпуск в магазине — вручную.

## Карточка App Store

| Поле | Значение |
|---|---|
| Название магазина | RestTimer: Between Sets (короткое RestTimer занято) |
| Название RU | RestTimer: отдых в зале |
| App Store Connect ID | `6833644871` |
| Версия | 1.0 |
| Категория | Health & Fitness |
| Цена | Бесплатно |
| Территории | Все доступные для аккаунта |
| Support URL RU / EN | `https://resttimer.artfaal.ru/` / `https://resttimer.artfaal.ru/en/` |
| Privacy URL RU / EN | `https://resttimer.artfaal.ru/privacy/` / `https://resttimer.artfaal.ru/en/privacy/` |
| Контакт поддержки | `sys.dll+resttimer@gmail.com` |
| App Privacy | Data Not Collected: у приложения нет передачи данных разработчику |
| Способ выпуска | Manually release this version |
| Письма Apple о статусах | `artfaal@gmail.com`, «Отчёты о статусе приложения» → «Все страны» |

Контакт App Review и данные владельца берутся из действующего аккаунта
и не подменяются публичной почтой без проверки требований формы.
Возрастную анкету и export compliance заполнять по фактическому содержимому
сборки: нет пользовательского контента, рекламы, общения, покупок и собственной
криптографии. Не копировать ответы от других приложений.

### Русский

**Подзаголовок:** Таймер отдыха между подходами

**Ключевые слова:** зал,подходы,отдых,таймер,тренировка,фитнес,силовая,секундомер

**Описание:**

RestTimer помогает следить за отдыхом между подходами прямо на Apple Watch.
Выбери число подходов и время отдыха, начни упражнение и касайся экрана после
каждого подхода. Таймер предупредит за 10 секунд до конца и подаст сигнал,
когда пора продолжать.

• От 1 до 10 подходов и отдых от 30 секунд до 5 минут.
• Зелёный экран во время подхода, оранжевый — во время отдыха.
• Поправка оставшегося времени колесом Digital Crown с шагом 15 секунд.
• Пропуск отдыха касанием и системный Double Tap на совместимых моделях.
• Компликация для быстрого запуска с циферблата.
• Системный отсчёт на always-on дисплее совместимых часов.
• Русский и английский интерфейс.

RestTimer работает без регистрации и интернета. Нет рекламы, покупок
и аналитики. Настройки сохраняются на часах, история тренировок не ведётся.
Приложение не читает данные «Здоровья» и не запускает собственную тренировку:
родное приложение «Тренировка» можно использовать параллельно.

Для сигналов при опущенной руке разреши уведомления. Их доставку и заметность
могут менять режимы фокусирования и настройки звука и тактильных сигналов.
Перед первой тренировкой проверь короткий таймер на своих часах.

Требуется watchOS 11 или новее. Double Tap и always-on доступны не на всех моделях.

### English

**Subtitle:** Gym Rest & Set Timer

**Keywords:** gym,sets,rest,timer,workout,fitness,strength,training,weightlifting

**Description:**

Keep track of rest between sets, right on your Apple Watch. Choose your set
count and rest duration, start your exercise and tap the screen after each set.
RestTimer warns you with 10 seconds to go and alerts you when it’s time to continue.

• Choose 1–10 sets and 30 seconds to 5 minutes of rest.
• Green while you work. Orange while you rest.
• Adjust remaining rest with the Digital Crown in 15-second steps.
• Tap to skip rest, or use the system Double Tap gesture on compatible watches.
• Open the app from a watch-face complication.
• System countdown on the always-on display of compatible watches.
• English and Russian interfaces.

RestTimer works without an account or internet connection. No ads, purchases
or analytics. Settings stay on your watch; no workout history is kept.
It does not read Health data or start its own workout, so you can use Apple’s
Workout app alongside it.

Allow notifications for alerts when your wrist is down. Focus modes and sound
and haptic settings can affect delivery and how noticeable alerts are.
Try a short timer on your watch before your first workout.

Requires watchOS 11 or later. Double Tap and always-on are model-dependent.

## TestFlight

**What to test — RU:** Полный цикл из двух подходов, конец отдыха с опущенной
рукой, работа рядом с родной «Тренировкой», always-on, Double Tap, поправка
времени колесом и запуск из компликации. Проверь оба языка и экран
«О приложении и данных». Укажи модель часов и watchOS при описании ошибки.

**What to test — EN:** Run a full two-set cycle. Check rest-end alerts with your
wrist down and alongside Apple’s Workout app, always-on, Double Tap, crown
adjustments and complication launch. Check both languages and About and privacy.
Include your watch model and watchOS version when reporting an issue.

**Review notes (EN):** [актуальный текст для App Review](app-review-notes-en.txt).
При подготовке следующей версии обновить номер сборки, сведения о демонстрации
и имя прикреплённого видео. Запись должна показывать физическое устройство.

## Проверка перед App Review

1. Установить через TestFlight на реальные часы; проверить, что это новая
   сборка, а не прежняя установка через Xcode. При смене Bundle ID это отдельное
   приложение; настройки прежней установки сами не переносятся.
2. Разрешить уведомления, выполнить два подхода с отдыхом 30 секунд:
   предупреждение за 10 секунд, серия сигналов в конце, переход к следующему
   подходу и завершение.
3. Повторить с опущенной рукой и включённой родной «Тренировкой». Проверить
   настройки Focus и тактильных сигналов; записать фактический результат.
4. Проверить always-on и Double Tap на поддерживающих их часах, поправку отдыха
   колесом, свайп номера подхода, пропуск отдыха и досрочное завершение.
5. Добавить компликацию и открыть приложение с циферблата.
6. Проверить RU/EN, экран политики и публичные ссылки поддержки и privacy.
7. После полевого теста подтвердить отправку на App Review. Оставить ручной
   выпуск; публично выпускать только после отдельного решения пользователя.

## Сборка

Перед командами задай `RESTTIMER_TASK` полным путём к существующей папке
материалов текущей задачи.

```bash
: "${RESTTIMER_TASK:?Укажи существующую папку материалов задачи}"
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
xcodebuild -project RestTimer.xcodeproj -scheme RestTimer \
  -destination 'generic/platform=watchOS Simulator' \
  -derivedDataPath "$RESTTIMER_TASK/tmp/DerivedData" build CODE_SIGNING_ALLOWED=NO
```

`RESTTIMER_TASK` — существующая папка материалов задачи. Для запуска на часах
используется схема `RestTimer`, для Archive и App Store — **RestTimerStore**.
Общая схема Run остаётся без отладчика намеренно.

| Target | Назначение | Bundle ID |
|---|---|---|
| RestTimerStore | Штатный iOS container/stub для упаковки | `ru.artfaal.RestTimer` |
| RestTimer | Watch-only приложение | `ru.artfaal.RestTimer.watchkitapp` |
| RestTimerComplication | WidgetKit-компликация | `ru.artfaal.RestTimer.watchkitapp.LaunchWidget` |

Для всех трёх targets нужны одна платная команда и Automatic Signing.
Watch-приложение сохраняет `WKWatchOnly=YES`; `WKCompanionAppBundleIdentifier`
не задаётся, как в штатном Watch-only шаблоне Xcode. Контейнер не добавляет
приложению интерфейс или функции на iPhone. Он включает watch app в `Watch/`,
а компликация остаётся внутри watch app. Для watch app и виджета задан
`SKIP_INSTALL=YES`, чтобы Archive содержал единственный верхний контейнер.

В Xcode → Settings → Components должны быть установлены iOS и watchOS.
Для сборки системных ассетов stub также нужен доступный iOS Simulator runtime;
ошибка actool `No available simulator runtimes for platform iphonesimulator`
означает, что этот компонент ещё не установлен.

```bash
xcodebuild -project RestTimer.xcodeproj -scheme RestTimerStore \
  -destination 'generic/platform=iOS' \
  -derivedDataPath "$RESTTIMER_TASK/tmp/StoreDerivedData" \
  -archivePath "$RESTTIMER_TASK/result/RestTimerStore.xcarchive" \
  -allowProvisioningUpdates archive
```

При экспорте этого архива используется `method=app-store-connect`.
Архивирование watch app напрямую через схему `RestTimer` не создаёт
магазинную упаковку. Доступность экспорта и успешная загрузка подтверждаются
отдельной проверкой; наличие контейнера само по себе их не доказывает.

При переходе со старого Bundle ID `ru.artfaal.RestTimer` на часах устанавливается
новое watch-приложение с ID `.watchkitapp`. Настройки прежней установки
автоматически не переносятся.

## Сайт на Ukko

Канон файлов: `site/`, `deploy/compose.yaml`, `deploy/config/default.conf`.
Удалённый каталог: `/var/docker/compose/resttimer/`, рядом с другими Compose.
Существующий Caddy подключается через внешнюю сеть `caddy` и обслуживает HTTPS;
порт nginx на хосте не публикуется. DNS домена ведёт на Ukko.

Первый деплой и обновление выполняются основным агентом в разрешённой задаче.
Перед обновлением сохранить существующую версию сайта/конфига для отката;
не заменять чужие каталоги и не выполнять общий prune.

```bash
ssh ukko.artfaal.ru 'mkdir -p /var/docker/compose/resttimer/site /var/docker/compose/resttimer/config'
rsync -az site/ ukko.artfaal.ru:/var/docker/compose/resttimer/site/
rsync -az deploy/config/ ukko.artfaal.ru:/var/docker/compose/resttimer/config/
rsync -az deploy/compose.yaml ukko.artfaal.ru:/var/docker/compose/resttimer/compose.yaml
ssh ukko.artfaal.ru 'cd /var/docker/compose/resttimer && docker compose config --quiet && docker compose up -d && docker compose exec -T web nginx -t && docker compose exec -T web nginx -s reload'
```

Проверка: HTTPS для `/`, `/en/`, `/privacy/`, `/en/privacy/`, CSS и иконки;
неизвестный путь — 404, запись — отказ. Проверить обе локализации в браузере,
мобильную ширину, ссылки и консоль. Контейнер не пишет в сайт, access log nginx
отключён; error log ограничен Docker logging driver. Общая инфраструктура
описана в [INFRA-DOCS](../../INFRA-DOCS/servers/ukko.md).

Откат сайта: вернуть сохранённую версию файлов только этого проекта и
`docker compose up -d --force-recreate`. При первой установке, когда предыдущей
версии нет, остановить только `resttimer-web`; удаление DNS — отдельное действие.

## Статус выпуска

RU/EN и privacy подготовлены в проекте. Сайт работает по HTTPS; обе локализации
проверены при ширинах 1440, 390 и 320 пикселей, ссылки и навигация работают.
Штатная Store-упаковка собрана и загружена: версия 1.0, сборка 1 обработана
в TestFlight; внутренняя группа Personal содержит эту сборку.
Владелец аккаунта и `artfaal@gmail.com` добавлены как внутренние тестировщики.
На личный аккаунт также выдан доступ администратора App Store Connect;
Individual-членство и подпись сборок остаются у оплаченного аккаунта.

Карточка App Store Connect `6833644871`: сохранены RU/EN тексты, по четыре
скриншота часов на язык, support/privacy URL, контакт проверки, категория
Health & Fitness, рейтинг 4+, бесплатная цена и 174 территории. Континентальный Китай исключён.
Сборка прикреплена, выбран ручной выпуск. Ответы «данные не собираются»
опубликованы; статус DSA «не продавец» подтверждён владельцем.
Приложение не заявлено как регулируемое медицинское устройство.
Пользователь проверил сборку 1.0 (1) с родной «Тренировкой»: предупреждение
за 10 секунд и сигнал окончания заметны при опущенной и поднятой руке.
В TestFlight подтверждена установка 1.0 (1) на личном аккаунте. Пользователь
также подтвердил прежние успешные проверки Double Tap, Crown, AOD и компликации
на реальных часах.
Версия 1.0 (1) повторно отправлена на App Review после запроса
2.1 Information Needed / New App Submission. В App Review Information сохранены
[расширенные Notes](app-review-notes-en.txt) по всем шести пунктам запроса
и вложение `RestTimer-1.0-build1-physical-watch-demo.mov`.
45-секундная запись с физического устройства через Apple Watch Mirroring
показывает запуск, два подхода, полный 30-секундный отдых, автоматический
переход к следующему подходу, завершение и возврат к настройкам.
Сохранение полного текста Notes и видео проверено после обновления страницы.
Повторная отправка выполнена личным администратором Max Solovyev;
сборка осталась 1.0 (1).

18 ноября Apple отклонила версию по пункту 5.2.5 из-за слов Apple Watch
в английском подзаголовке. Подзаголовок заменён на Gym Rest & Set Timer,
в Notes добавлено пояснение. Для повторной отправки из списка территорий
исключён континентальный Китай. Гонконг и Макао остались в списке.
Сборка 1.0 (1) повторно отправлена 18 ноября в 14:48. Apple подтвердила
одобрение 24 ноября в 17:05 МСК. Макс выпустил версию вручную через свой
аккаунт. В 18:24 МСК Apple присвоила статус Ready for Distribution.
Публичные карточки RU и US открываются, обе проверены после выпуска.
Ссылка на карточку — https://apps.apple.com/ru/app/id6833644871.

При таком запросе дополни Notes и вложение App Review Information,
затем нажми «Обновить данные для проверки» и «Повторно отправить
на проверку приложения». Ручной выпуск сохраняется: после одобрения Apple
публичный выпуск требует отдельного решения.
