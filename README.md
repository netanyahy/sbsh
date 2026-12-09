# sbsh

[Русский](#русский) | [English](#english)

---

## Русский

sbsh - современный форк MirBSD Korn Shell (mksh) со встроенными в C-редактор строки подсветкой синтаксиса в реальном времени, inline-подсказками и интерактивным меню дополнения по Tab.

### Возможности

- Полная совместимость с mksh / Korn shell
- Подсветка синтаксиса в реальном времени для команд, ключевых слов, аргументов, строк, переменных, операторов и комментариев
- Inline-подсказки (ghost text) из истории команд, алиасов, встроенных команд, функций, `$PATH`, а также локальных файлов и директорий
- Подсказки только директорий для `cd` и `rmdir`
- Сохранение `~/` при дополнении по Tab
- Интерактивное монохромное меню дополнения столбиками без лишних подписей
- Интерактивный поиск по истории (`Ctrl+R`) с живой фильтрацией и выбором стрелками
- Сборка из исходников через стандартные `make` и `make install`
- Настройка цветов и поведения через `~/.sbshrc`

### Зависимости

- Компилятор C (`cc`, `gcc` или `clang`)
- GNU `make`

### Установка

Склонируйте репозиторий и соберите из исходников:

```sh
git clone https://github.com/netanyahy/sbsh.git
cd sbsh
make
make install
```

По умолчанию `make install` устанавливает бинарник в `~/.local/bin/sbsh` и автоматически копирует стандартный конфиг `dot.sbshrc` в `~/.sbshrc`, если файла ещё нет (для принудительной перезаписи конфига: `make install-config`).

Для установки в систему:

```sh
sudo make PREFIX=/usr/local install
```

Удаление и очистка артефактов сборки:

```sh
make uninstall
make clean
```

### Использование

Запуск оболочки:

```sh
sbsh
```

#### Горячие клавиши

- `Right` / `End` / `Ctrl+E` (в конце строки) -- принять подсказку целиком
- `Alt+F` (в конце строки) -- принять следующее слово из подсказки
- `Tab` -- дополнить или открыть интерактивное меню выбора
- `Tab` / `Right` (в меню) -- следующий вариант
- `Shift+Tab` / `Left` (в меню) -- предыдущий вариант
- `Up` / `Down` (в меню) -- переход по строкам меню
- `Enter` (в меню) -- подтвердить выбранный вариант
- `Esc` / `Ctrl+C` (в меню) -- отменить и вернуть исходный ввод
- `Ctrl+R` -- открыть интерактивный поиск по истории (`Up` / `Down` / `Ctrl+R` / `Tab` для навигации, `Enter` / `Right` для вставки, `Esc` / `Ctrl+C` для отмены)

### Настройка

Конфигурация интерактивной оболочки загружается из `~/.sbshrc` (если не задана переменная `SBSHRC`).

Пример `~/.sbshrc`:

```sh
export HISTFILE="$HOME/.sbsh_history"
export HISTSIZE=5000

bind '^I'=complete-list

PS1=$'\1\r\1\e[1;37m\1# \1\e[0m\1'

# ANSI SGR коды цветов
SBSH_COLOR_COMMAND="1;37"
SBSH_COLOR_KEYWORD="1;37"
SBSH_COLOR_PARAM="37"
SBSH_COLOR_QUOTE="37"
SBSH_COLOR_OPERATOR="37"
SBSH_COLOR_VAR="1;37"
SBSH_COLOR_ERROR="37"
SBSH_COLOR_COMMENT="38;2;136;136;144"
SBSH_COLOR_AUTOSUGGEST="38;2;136;136;144"
```

### Лицензия

Лицензия BSD 2-Clause. Подробности в файле `LICENSE` в репозитории.
Основан на MirBSD Korn Shell (mksh).

---

## English

sbsh is a modern fork of MirBSD Korn Shell (mksh) with real-time syntax highlighting, inline autosuggestions, and an interactive Tab completion menu built directly into the C line editor.

### Features

- Full mksh / Korn shell compatibility
- Real-time syntax highlighting for commands, keywords, arguments, strings, variables, operators, and comments
- Inline autosuggestions (ghost text) from command history, aliases, builtins, functions, `$PATH`, and local files/directories
- Directory-only autosuggestions for `cd` and `rmdir`
- Tilde (`~/`) preservation during Tab completion
- Interactive monochrome column menu for Tab completion without extra type annotations
- Interactive history search picker (`Ctrl+R`) with live filtering and arrow navigation
- Source-based build with standard `make` and `make install`
- Configurable colors and behavior via `~/.sbshrc`

### Requirements

- C compiler (`cc`, `gcc`, or `clang`)
- GNU `make`

### Installation

Clone the repository and build from source:

```sh
git clone https://github.com/netanyahy/sbsh.git
cd sbsh
make
make install
```

By default, `make install` installs the binary to `~/.local/bin/sbsh` and automatically copies the default `dot.sbshrc` to `~/.sbshrc` if it does not exist yet (run `make install-config` to overwrite it).

To install system-wide:

```sh
sudo make PREFIX=/usr/local install
```

To uninstall or clean build artifacts:

```sh
make uninstall
make clean
```

### Usage

Start the shell:

```sh
sbsh
```

#### Interactive Keybindings

- `Right` / `End` / `Ctrl+E` (at end of line) -- accept full autosuggestion
- `Alt+F` (at end of line) -- accept next word of autosuggestion
- `Tab` -- complete or open interactive completion menu
- `Tab` / `Right` (in menu) -- next completion item
- `Shift+Tab` / `Left` (in menu) -- previous completion item
- `Up` / `Down` (in menu) -- move between rows in completion menu
- `Enter` (in menu) -- confirm selected item
- `Esc` / `Ctrl+C` (in menu) -- cancel and restore original input
- `Ctrl+R` -- open interactive history search (`Up` / `Down` / `Ctrl+R` / `Tab` to navigate, `Enter` / `Right` to insert, `Esc` / `Ctrl+C` to cancel)

### Configuration

Interactive configuration is loaded from `~/.sbshrc` (unless `SBSHRC` is set).

Example `~/.sbshrc`:

```sh
export HISTFILE="$HOME/.sbsh_history"
export HISTSIZE=5000

bind '^I'=complete-list

PS1=$'\1\r\1\e[1;37m\1# \1\e[0m\1'

# ANSI SGR color codes
SBSH_COLOR_COMMAND="1;37"
SBSH_COLOR_KEYWORD="1;37"
SBSH_COLOR_PARAM="37"
SBSH_COLOR_QUOTE="37"
SBSH_COLOR_OPERATOR="37"
SBSH_COLOR_VAR="1;37"
SBSH_COLOR_ERROR="37"
SBSH_COLOR_COMMENT="38;2;136;136;144"
SBSH_COLOR_AUTOSUGGEST="38;2;136;136;144"
```

### License

BSD 2-Clause License. See the `LICENSE` file in the repository for details.
Based on MirBSD Korn Shell (mksh).
