# PvZ Fusion Co-op 0.13.3 (Windows)

Сборка **PvZ Fusion 4.1 + PvZ Fusion Co-op 0.13.3** для Windows (64-bit).

## Что изменено в v0.13.3

- **Исправлен баг с бесконечными подарками**: открытие `Present`, `SnowPresent`, `PresentZombie`, `TutorManager.SetMissionCard`/`ClearPlant`, `Board.SinglePresentUpdate`/`CreateRandomPresent` и `Lawnf.SetDroppedCard` на клиентах выполняется строго по состоянию хоста.
- **Исправлены ложные отказы посадки (`The host could not place that plant. Try again.`) и направление растений (`Towards`)**: удалённые реплики всегда ставятся с `isFreeSet: true`, направление посадки (`Right`/`Left`/`Up`/`Down`) синхронизируется без сброса в `Left`, а устаревшие локальные подарки/растения очищаются при повторной синхронизации.
- **Исправлен бар прогресса волны у гостей**: `InGameUI.LevProgress` активируется у гостей при получении данных волны от хоста и синхронизируется каждый кадр через `LevelProgress.Update`.
- **Исправлены вылеты `DollZombie.SummonZombie`/`FirstArmorFall` и `JalaStar.DieEvent`** у гостей.
- **Полностью убраны задержки и снижены лаги**: `MotionBuffer.Delay = 0s`, быстрая догоняющая интерполяция, 50 Hz снимки зомби и волн через `Board.zombieArray` без ежекадрового `FindObjectsOfType`, 30 Hz превью курсора, лимит чтения сети `1024`, мгновенная посадка для игроков 1–4.
- **Отдельный инвентарь, отдельный баланс солнца, общие растения/слияния и 10-секундная полноэкранная заставка со звуком при запуске** (как через `Start Co-op.cmd`, так и при прямом запуске `PlantsVsZombiesRH.exe`).

## Скачать и запустить

- **Полная сборка**: `PvZ-Fusion-Coop-0.13.3-Windows.zip` в **Releases** (`v0.13.3`).
- **Только обновление мода**: скачайте `PvZCoop.dll` из **Releases** (`v0.13.3`) и замените `BepInEx/plugins/PvZCoop/PvZCoop.dll` у **всех** игроков.
