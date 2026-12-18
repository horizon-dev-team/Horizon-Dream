# Horizon Dev-Assist Kit

## Установка и обновление

Требуются Git и Python 3.11+. В локальном checkout Horizon-Core (Horizon-Dream):

- Windows: запустите `_horizon/tools/dev-assist-kit/INSTALL_DEV_ASSIST_KIT.cmd` двойным кликом.
- Windows/Linux/macOS: из корня проекта выполните `python _horizon/tools/dev-assist-kit/install-dev-assist-kit.py` (в Linux при необходимости `python3`).

Повторите ту же команду для обновления. Проверка локальной установки без загрузки:

```bash
python _horizon/tools/dev-assist-kit/install-dev-assist-kit.py --check
```

Скрипт загружает [Horizon-Dev-Assist-Kit](https://github.com/horizon-dev-team/Horizon-Dev-Assist-Kit) в локальный игнорируемый каталог `.horizon-dev-assist-kit/` в корне игры. Устанавливает `AGENTS.md`, `.agents/skills/`, манифест `.horizon-dev-assist-kit.json`. Эти файлы игнорируются Git. Изменённые пользователем файлы не перезаписываются. Скрипт не запускает сборку, не меняет Git-идентичность разработчика, не создаёт PR и не делает push.

При переходе со старого Horizon Dev Assist Kit установщик учитывает прежний манифест, чтобы сохранить локальные правки; старый каталог загрузки и манифест автоматически не удаляются.
