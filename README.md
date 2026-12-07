![PvZ Fusion 4.1 Co-op Cover](cover.png)

# PvZ Fusion Co-op 0.13.4 — Мультиплеер / Кооператив мод для Plants vs. Zombies Fusion 4.1 (Windows)

Готовая сборка **PvZ Fusion 4.1 + PvZ Fusion Co-op v0.13.4** для совместной игры на **2–4 игроков** по сети (Radmin VPN / Hamachi / LAN / прямому IP).

> **Ищете PvZ Fusion 4.1 Co-op (кооп / мультиплеер мод на русском / английском)?** Скачайте архив PvZ-Fusion-Coop-0.13.4-Windows.zip из раздела **[Releases](https://github.com/nikitosvibecod410/PvZ-Fusion-Coop-0.12.13-Windows/releases/latest)** — всё уже настроено!

---

## Что исправлено и добавлено в v0.13.4

- **Раз и навсегда исправлен баг с наложением и рассинхронизацией растений**:
  - Восстановлена проверка занятости клетки (isFreeSet не отключает CheckBox при обычной посадке), чтобы второе растение больше никогда не ставилось «внутрь» уже прокачанного (Sunflower внутрь Twin Sunflower).
  - В PlantStateSync + PlantRosterPlanner добавлена постоянная автосинхронизация состава лужайки с хостом (plant_roster): автоматическая перепривязка ID при одновременном скрещивании растений, удаление любых лишних дубликатов/фантомов и доспавн недостающих растений в порядке Host ID.
  - При редком отказе клетки в гонке (plant_reject) солнце автоматически возвращается игроку.
- **Исправлены бесконечные подарки и ошибки туториала (Present / TutorManager)** + правильная синхронизация направления растений (Towards).
- **Работает бар прогресса волны у всех гостей** (InGameUI.LevProgress + LevelProgress.Update).
- **Исправлены вылеты DollZombie.SummonZombie/FirstArmorFall и JalaStar.DieEvent**.
- **Убрана 10-секундная заставка и музыка при запуске**: игра открывается сразу через [Start Co-op.cmd](Start%20Co-op.cmd) или PlantsVsZombiesRH.exe.
- **Ноль искусственной задержки**: MotionBuffer.Delay = 0s, 50 Hz снимки зомби и волн, мгновенная посадка, отдельные инвентари и отдельный баланс солнца у каждого игрока при общих растениях и слияниях на лужайке.

---

## Как скачать и играть (2–4 игрока)

1. Перейдите в **[Releases (последняя версия v0.13.4)](https://github.com/nikitosvibecod410/PvZ-Fusion-Coop-0.12.13-Windows/releases/latest)** и скачайте **PvZ-Fusion-Coop-0.13.4-Windows.zip** (полная игра с модом) или только **PvZCoop.dll** для обновления (BepInEx/plugins/PvZCoop/PvZCoop.dll).
2. Распакуйте в любую папку (версия мода у всех игроков должна совпадать).
3. Подключитесь с друзьями в одну сеть (**Radmin VPN**, **ZeroTier**, **Hamachi** или локальная сеть) и откройте Start Co-op.cmd (или PlantsVsZombiesRH.exe).
4. Хост создаёт комнату (порт 27650 TCP), игроки подключаются по IP:порту хоста и запускают уровень.

---

**Теги для поиска**: PvZ Fusion Coop, PvZ Fusion 4.1 Multiplayer, Plants vs Zombies Fusion Co-op, PvZ Fusion кооператив, PvZ Fusion по сети, PvZCoop Windows.
