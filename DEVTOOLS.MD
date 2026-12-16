# Инструменты разработки

Клонируем этот репозиторий, устанавливаем инструменты разработки и создаём ссылки на настройки.


## Клонирование репозитория. Git

Укажем имя и почту для коммитов (либо то же самое можно настроить в IDE).

```
git config --global user.name "Aleksandr Kravtsov"
git config --global user.email "sabahtalateh@gmail.com"
```

Эти значения используются только как подпись автора в коммитах и к доступу к репозиторию (`pull`/`push`) отношения не имеют.

> При возникновении проблем с аутентификацией по SSH-ключам (например, не удаётся выполнить `pull` или `push`) обратитесь к официальной документации GitHub: https://docs.github.com/en/authentication/connecting-to-github-with-ssh


### Клонируем этот репозиторий

Переходим в домашнюю директорию пользователя.

```
cd ~
```

Клонируем репозиторий в директорию `${HOME}/.dotfiles`.

```
git clone https://github.com/sabahtalateh/dotfiles.git .dotfiles
```

Если система только что установлена будет предложено установить инструменты разработчика.

<img src="./images/devtools.png" width="500"/>

Установим их и выполним команду выше ещё раз.

Перейдём в склонированную директорию.

```
cd ~/.dotfiles
```


## Настраиваем терминал

Импортируем профиль из `~/.dotfiles/terminal/Man Page Custom.terminal`.

<img src="./images/terminal-import.png" width="700"/>

Делаем этот профиль профилем по умолчанию и перезапускаем терминал.

<img src="./images/terminal-default-profile.png" width="700"/>

:warning: При изменении настроек профиля или добавлении нового, нужно его экспортировать в `~/.dotfiles/terminal`.


## Установим тру-хакерский софт

### Brew

Иногда не устанавливается из терминала, пишет `warning` и `fatal`. В этом случае пробуем несколько раз, если всё равно не работает то можно скачать `.pkg` установщик, эта опция тоже есть на главной странице.

https://brew.sh

<img src="./images/brew.png" width="700"/>

:warning: После установки Homebrew предложит дописать `$PATH` в профиль — вручную этого делать не нужно, постоянно `brew` подключится ниже, на шаге [настройка `~/.zshrc`](#настройка-zshrc).

Чтобы пользоваться `brew` уже сейчас (в текущей сессии), активируем его.

```
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### Программы

Установим программы.

```
brew install jq yq tree fzf lf
```

- `jq` - программа для редактирования и запросов к `JSON`-файлам (https://github.com/jqlang/jq)
- `yq` - программа для редактирования и запросов к `YAML`-файлам (https://github.com/mikefarah/yq)
- `tree` - файловое дерево в консоли (https://formulae.brew.sh/formula/tree)
- `fzf` - удобный поиск по файлам и по истории команд по `Ctrl+R` (донастраивается в `.dotfiles/zsh/zshrc`) (https://github.com/junegunn/fzf)
- `lf` - консольный файловый менеджер (https://github.com/gokcehan/lf)

### Настройка установленных программ

Настройки требует только `lf`. После настройки по нажатию `Enter` будет осуществляться переход в директорию а по нажатию `q`, `lf` завершит работу и рабочая директория `shell`-а будет последней открытой в `lf`.

Для поиска файла по имени используется кнопка `f`.

```
./link_lfrc.sh
```


## Шрифты

Ставим Nerd Fonts из Homebrew.

```
brew install --cask font-hurmit-nerd-font font-jetbrains-mono-nerd-font
```


## Настройка ZSH

### Z shell

`zsh` является дефолтным `shell`-ом начиная с какой-то версии `macOS` так что ставить его не надо, но если надо то вот.

https://github.com/ohmyzsh/ohmyzsh/wiki/Installing-ZSH


### OMZ

Фреймворк для настройки `zsh`. После установки терминал сразу станет разноцветный. `OMZ` заменит текущий файл `~/.zshrc`, и сохранит текущий в бэкап рядом, можно перенести из бэкапа всё что нужно.

https://ohmyz.sh

<img src="./images/omz.png" width="700"/>

### OMZ Plugins

Установим 2 плагина, для подсветки синтаксиса в терминале и для подсказывания недавно использованных команд.

```
./omz_plugins.sh
```

### Настройка `~/.zshrc`

Теперь, когда плагины и программы установлены, подключим наш конфиг. Всё что нам нужно есть в файле `.dotfiles/zsh/zshrc`, добавим загрузку этого файла в `~/.zshrc`.

Для этого
- Откроем файл `~/.zshrc`
- Удалим из него всё что там есть
- Добавим
  ```
  # Load zshrc from .dotfiles
  source ${HOME}/.dotfiles/zsh/zshrc
  ```

После чего перезагрузим терминал — всё подхватится без ошибок.



## VSCode

https://code.visualstudio.com

После установки откроем `VSCode`, нажмём `Cmd+Shift+P` и выполним команду `Shell Command: Install 'code' command in PATH`. Это добавит бинарник `code` в `$PATH`, после чего из консоли можно будет открыть `VSCode` написав `code`.

<img src="./images/code.png" width="700"/>

:warning: Этот шаг обязателен. Без бинарника `code` в `$PATH` следующий скрипт не сможет установить расширения, так как он вызывает `code --install-extension`.

После этого создадим ссылки на настройки из `.dotfiles` и установим расширения.

```
./link_vscode_configs.sh
```

После выполнения скрипта настройки `VSCode` будут ссылками на папку `~/.dotfiles`.

<img src="./images/code-settings.png" width="700"/>

<img src="./images/code-settings-2.png" width="700"/>


## Комбинации клавиш для `XCode`

<img src="./images/xcode-shortcuts.png" width="700"/>


## Переназначение клавиш

`Caps Lock` → `Esc` настраивается встроенными средствами macOS: `System Settings → Keyboard → Keyboard Shortcuts… → Modifier Keys`, там напротив `Caps Lock` выбрать `Escape`. Замена работает в одну сторону: `Esc` остаётся `Esc`, а `Caps Lock` пропадает.

<img src="./images/caps2esc.png" width="700"/>

Замена `§` ↔ `` ` `` (клавиша слева от `1` и клавиша слева от `Z` на неамериканских клавиатурах) делается встроенной командой `hidutil`. Чтобы замена работала после перезагрузки, она запускается через LaunchAgent при каждом входе в систему:

```
./link_keyswap.sh
```

Скрипт копирует [launchagents/local.dotfiles.keyswap.plist](./launchagents/local.dotfiles.keyswap.plist) в `~/Library/LaunchAgents` и регистрирует его в `launchctl` (`launchctl bootstrap`): замена включается сразу и потом при каждом входе в систему.

Коды клавиш для `hidutil` взяты из таблицы в [Apple TN2450: Remapping Keys in macOS](https://developer.apple.com/library/archive/technotes/tn2450/_index.html). Код из таблицы дописывается к `0x7000000`, например у `` ` `` код `0x35`, получается `0x700000035`.

Как убрать замену:

```
launchctl bootout gui/$(id -u)/local.dotfiles.keyswap
rm ~/Library/LaunchAgents/local.dotfiles.keyswap.plist
hidutil property --set '{"UserKeyMapping":[]}'
```

Karabiner больше не используется, старая инструкция: [DEPRECATED.MD](./DEPRECATED.MD).
