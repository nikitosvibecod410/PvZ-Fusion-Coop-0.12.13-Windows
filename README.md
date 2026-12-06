# PvZ Fusion Co-op 0.12.13 (Windows)

Сборка **PvZ Fusion 4.1 + PvZ Fusion Co-op 0.12.13** для Windows (64-bit).

## Скачать полную сборку

Полный архив со всеми файлами игры (включая `PlantsVsZombiesRH_Data/data.unity3d` > 100 MB, который не помещается в обычный Git-коммит) загружен в раздел **Releases**:
- Release `v0.12.13`: `PvZ-Fusion-Coop-0.12.13-Windows.zip`

## Как играть (2–4 игрока)

1. Распакуйте архив `PvZ-Fusion-Coop-0.12.13-Windows.zip` и запустите `PlantsVsZombiesRH.exe` или `Start Co-op.cmd`.
2. Подключитесь к одной локальной сети / Radmin VPN / ZeroTier One.
3. Хост открывает **CO-OP** и нажимает **CREATE GAME** (порт по умолчанию `27650`).
4. Гости вводят IPv4 хоста и тот же порт и нажимают **JOIN GAME**.
5. Мод поддерживает **от 2 до 4 игроков**: как только подключились участники (достаточно 2 игроков), хост выбирает обычный уровень, все выбирают карты и нажимают **READY**.

## Состав репозитория

- Конфигурация и плагин кооператива: `BepInEx/plugins/PvZCoop/PvZCoop.dll`, `BepInEx/config/pvzfusion.coop.cfg`
- Лаунчер и конфиг Doorstop: `Start Co-op.cmd`, `doorstop_config.ini`
- Документация и контрольные суммы: `README - English and Ukrainian.txt`, `changelog.txt`, `File checksums.json`
- Исходный код мода: https://github.com/dwdwqdwq/pvz-fusion-coop
