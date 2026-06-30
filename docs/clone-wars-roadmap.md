# Clone Wars — структура мода и дорожная карта

Этот документ описывает рекомендуемую структуру файлов и план разработки отдельного мода по мотивам I–III эпизодов Star Wars с двумя основными фракциями:

- **Galactic Republic** / Галактическая Республика
- **Confederacy of Independent Systems** / Конфедерация независимых систем

Базовая идея: использовать текущий `Return of the Clones` как учебную и техническую основу, но постепенно отделять новый мод `Clone Wars` в более чистую, понятную и поддерживаемую структуру.

---

## 1. Цели проекта

### Игровая цель

Создать Galactic Conquest / sandbox-мод, где игрок может пройти войну клонов с обеих сторон:

- Республика: клоны, Jedi generals, Venator/Acclamator, Kamino, Coruscant, постепенная милитаризация.
- КНС: battle droids, Separatist Council, Lucrehulk, Munificent, Recusant, Geonosis, Outer Rim, массовое производство.

### Лорная цель

Основной источник — фильмы I–III:

1. **Episode I**: политический кризис, Naboo, Trade Federation.
2. **Episode II**: Kamino, Geonosis, начало Clone Wars.
3. **Episode III**: Outer Rim Sieges, Coruscant, Order 66 / fall of the Republic.

Расширенный контент из The Clone Wars, Legends и игр можно добавлять как вторичный слой, но не раньше, чем будет готов базовый movie-core.

### Техническая цель

Не просто заменить названия и юниты, а построить понятный модульный проект:

- отдельные XML-файлы для Республики;
- отдельные XML-файлы для КНС;
- отдельные кампании Clone Wars;
- отдельные AI-планы;
- отдельная документация по roster, tech tree, planets и balance.

---

## 2. Рекомендуемая структура репозитория

Ниже — целевая структура. Не обязательно сразу физически переносить все старые файлы: для EaW/FoC безопаснее сначала сделать новые файлы и подключать их постепенно.

```text
Data/
  Xml/
    CloneWars/
      CloneWars_GameObjectFiles.xml
      CloneWars_FactionFiles.xml
      CloneWars_CampaignFiles.xml
      CloneWars_HardpointFiles.xml
      CloneWars_SFXFiles.xml

      Factions/
        CW_Faction_Republic.xml
        CW_Faction_CIS.xml
        CW_Faction_Neutral.xml
        CW_Faction_Pirates.xml

      Campaigns/
        CW_Campaigns_GC.xml
        CW_Campaigns_Story.xml
        CW_Campaigns_Skirmish.xml

      Story/
        CW_Story_Republic_Episode_II.xml
        CW_Story_Republic_Episode_III.xml
        CW_Story_CIS_Episode_II.xml
        CW_Story_CIS_Episode_III.xml
        CW_Story_Shared_Events.xml

      Planets/
        CW_Planets_Core.xml
        CW_Planets_CloneWars.xml
        CW_TradeRoutes.xml
        CW_Planet_Bonuses.xml

      Republic/
        CW_Republic_SpaceUnits.xml
        CW_Republic_GroundUnits.xml
        CW_Republic_Companies.xml
        CW_Republic_Heroes.xml
        CW_Republic_Starbases.xml
        CW_Republic_Structures.xml
        CW_Republic_Buildables.xml
        CW_Republic_Tech.xml
        CW_Republic_Hardpoints.xml
        CW_Republic_Projectiles.xml

      CIS/
        CW_CIS_SpaceUnits.xml
        CW_CIS_GroundUnits.xml
        CW_CIS_Companies.xml
        CW_CIS_Heroes.xml
        CW_CIS_Starbases.xml
        CW_CIS_Structures.xml
        CW_CIS_Buildables.xml
        CW_CIS_Tech.xml
        CW_CIS_Hardpoints.xml
        CW_CIS_Projectiles.xml

      Neutral/
        CW_Neutral_Units.xml
        CW_Neutral_Structures.xml
        CW_Pirates.xml
        CW_Local_Forces.xml

      Balance/
        CW_DifficultyAdjustments.xml
        CW_TargetingPriorities.xml
        CW_MovementClasses.xml

      Audio/
        CW_SFXEvents_Republic.xml
        CW_SFXEvents_CIS.xml
        CW_MusicEvents.xml
        CW_SpeechEvents.xml

      UI/
        CW_CommandBarComponents.xml
        CW_Icons.xml
        CW_GuiDialogs.xml

  Scripts/
    AI/
      CloneWars/
        Republic/
          CW_Republic_BuildGroundForces.lua
          CW_Republic_BuildSpaceForces.lua
          CW_Republic_AdvanceTech.lua
          CW_Republic_UpgradeStarbase.lua
          CW_Republic_DefendCore.lua
        CIS/
          CW_CIS_BuildGroundForces.lua
          CW_CIS_BuildSpaceForces.lua
          CW_CIS_AdvanceTech.lua
          CW_CIS_UpgradeStarbase.lua
          CW_CIS_OuterRimExpansion.lua
    GameObject/
      CloneWars/
        CW_Order66_Controller.lua
        CW_Geonosis_Arena_Controller.lua
        CW_Coruscant_Space_Battle_Controller.lua
    FreeStore/
      CloneWars/
        CW_HeroFreeStore.lua

  Art/
    Models/
      Republic/
      CIS/
    Textures/
      Republic/
      CIS/
    Icons/
      Republic/
      CIS/
    Maps/
      CloneWars/

  Audio/
    SFX/
      Republic/
      CIS/
    Speech/
      Republic/
      CIS/

  Text/
    MasterTextFile_ENGLISH.DAT

docs/
  clone-wars-roadmap.md
  clone-wars-roster.md
  clone-wars-tech-tree.md
  clone-wars-campaign-design.md
  clone-wars-balance-notes.md
  clone-wars-file-index.md
```

---

## 3. Практичный переход от текущего мода к Clone Wars

### Не делать сразу

Не стоит сразу удалять старые Rebel/Empire/Underworld XML-файлы. Лучше:

1. оставить текущий мод рабочим;
2. добавить новые `CW_*` файлы;
3. постепенно подключать их в include-файлы;
4. тестировать после каждого крупного подключения.

### Делать постепенно

Рекомендуемый порядок:

```text
1. Создать документацию.
2. Зафиксировать активные файлы текущего мода.
3. Создать пустые или минимальные CW_* XML-файлы.
4. Сделать две фракции: Republic и CIS.
5. Подключить минимальную GC.
6. Добавить стартовые планеты.
7. Добавить минимальные roster-ы.
8. Добавить AI production.
9. Расширять сюжет и баланс.
```

---

## 4. Фракции

## 4.1. Galactic Republic

### Фэнтези фракции

Республика — сильная, технологичная, но дорогая и политически инертная военная машина.

### Сильные стороны

- качественная пехота клонов;
- сильные герои-Jedi;
- хорошие истребители;
- мощные carrier/line ships;
- хорошие defensive options на ключевых мирах.

### Слабые стороны

- дорогие capital ships;
- зависимость от Kamino и Core Worlds;
- меньше дешёвого спама, чем у КНС;
- часть силы завязана на героях и tech level.

### Базовый roster

#### Space

```text
Tech 1:
  - Republic Consular / Charger c70
  - V-19 Torrent Squadron
  - Early ARC-170 Squadron

Tech 2:
  - Acclamator Assault Ship
  - Republic Light Cruiser
  - Y-Wing Bomber Squadron

Tech 3:
  - Venator-class Star Destroyer
  - ARC-170 improved squadron
  - Pelta support frigate

Tech 4:
  - Victory-class prototype / late Republic heavy cruiser
  - Jedi flagship variants

Tech 5:
  - Special command Venator
  - Coruscant defense fleet assets
```

#### Ground

```text
Tech 1:
  - Clone Trooper Squad
  - Clone Sergeant / officer support
  - BARC Speeder

Tech 2:
  - AT-TE Walker
  - LAAT/i Gunship
  - Clone Engineer

Tech 3:
  - ARC Troopers
  - AT-AP
  - SPHA-T artillery

Tech 4:
  - Clone Commandos
  - Juggernaut / HAVw A6

Tech 5:
  - Jedi Temple Guard / elite clone detachments
  - emergency wartime units
```

#### Heroes

```text
Episode II core:
  - Obi-Wan Kenobi
  - Anakin Skywalker
  - Padme Amidala
  - Yoda
  - Mace Windu

Clone Wars military:
  - Commander Cody
  - Captain Rex
  - Admiral Yularen
  - Plo Koon
  - Ki-Adi-Mundi

Episode III late-game:
  - Chancellor Palpatine political event chain
  - Darth Vader / Order 66 branch, if alternate-history is allowed
```

---

## 4.2. Confederacy of Independent Systems

### Фэнтези фракции

КНС — массовая промышленная сила: дешевле, шире, больше дроидов, больше заводов, сильная экономика Outer Rim, но слабее individual quality.

### Сильные стороны

- дешёвая массовая пехота;
- сильное производство;
- много дешёвых кораблей;
- мощные siege units;
- сильные villains/heroes.

### Слабые стороны

- базовая пехота слабее клонов;
- корабли часто зависят от численного превосходства;
- командная структура уязвима к потере героев/лидеров;
- хуже morale/hero support, чем у Республики.

### Базовый roster

#### Space

```text
Tech 1:
  - Vulture Droid Squadron
  - C-9979 Landing Craft / transport
  - Commerce Guild support craft

Tech 2:
  - Munificent-class Frigate
  - Hyena Bomber Squadron
  - Droid Tri-Fighter Squadron

Tech 3:
  - Recusant-class Destroyer
  - Providence-class Carrier/Destroyer

Tech 4:
  - Lucrehulk Battleship
  - Subjugator-class / Malevolence-type special unit

Tech 5:
  - Invisible Hand
  - Separatist Council command fleet
```

#### Ground

```text
Tech 1:
  - B1 Battle Droid Company
  - Droideka Squad
  - STAP Team

Tech 2:
  - B2 Super Battle Droid Company
  - AAT Tank
  - Hailfire Droid

Tech 3:
  - Spider Droid
  - Homing Spider Droid
  - Dwarf Spider Droid

Tech 4:
  - Corporate Alliance Tank Droid
  - MagnaGuard Squad

Tech 5:
  - advanced experimental droids
  - Grievous elite formations
```

#### Heroes

```text
Political / command:
  - Count Dooku
  - Nute Gunray
  - San Hill
  - Wat Tambor
  - Poggle the Lesser

Military:
  - General Grievous
  - Asajj Ventress
  - Durge, if Legends/TCW content is allowed

Space:
  - Invisible Hand
  - Malevolence, if TCW content is allowed
```

---

## 5. Кампании Clone Wars

## 5.1. Minimum viable campaign

Первая рабочая GC должна быть маленькой. Не надо начинать с 50+ планет.

### `CW_GC_Geonosis_Opening`

```text
Фракции:
  - Republic
  - CIS
  - Neutral/Pirates

Планеты:
  - Coruscant
  - Kamino
  - Naboo
  - Geonosis
  - Tatooine
  - Ryloth
  - Kuat
  - Corellia
  - Muunilinst
  - Hypori

Republic home:
  - Coruscant или Kamino

CIS home:
  - Geonosis

Starting tech:
  - Republic: 1
  - CIS: 1

Win condition:
  - control all planets
```

### Почему это лучше

- легко тестировать;
- быстро загружается;
- меньше стартовых сил;
- проще балансировать;
- сразу видна разница Republic vs CIS.

---

## 5.2. Movie campaign arc

### Act I — Crisis before the war

```text
Основные события:
  - Naboo crisis aftermath
  - Trade Federation influence
  - Senate instability
  - Separatist movement grows
```

Эта часть может быть intro/tutorial, а не полноценной GC.

### Act II — First Battle of Geonosis

```text
Основные события:
  - Kamino discovery
  - Jedi rescue
  - first clone deployment
  - Geonosis ground battle
  - start of the war
```

### Act III — Clone Wars escalation

```text
Основные события:
  - Outer Rim campaigns
  - shipyard control
  - hero unlocks
  - CIS counteroffensives
```

### Act IV — Revenge of the Sith

```text
Основные события:
  - Battle over Coruscant
  - rescue Palpatine
  - hunt Grievous
  - Order 66 event
  - Republic ending / Empire transition
```

---

## 6. Tech trees

## 6.1. Republic tech identity

```text
Tech 1: emergency mobilization
  - basic clones
  - light ships
  - basic ground factories

Tech 2: army of the Republic
  - Acclamator
  - AT-TE
  - LAAT
  - clone officers

Tech 3: full Clone Wars military
  - Venator
  - ARC Troopers
  - better fighters
  - stronger Jedi heroes

Tech 4: late-war escalation
  - advanced armor
  - stronger fleet commanders
  - better planetary defenses

Tech 5: fall of the Republic
  - elite formations
  - major story events
  - Order 66 / alternate endings
```

## 6.2. CIS tech identity

```text
Tech 1: corporate security forces
  - B1 droids
  - Vulture droids
  - early AAT/STAP

Tech 2: open war
  - B2 droids
  - Munificent
  - Droidekas

Tech 3: industrial war machine
  - Recusant
  - Providence
  - Spider droids

Tech 4: Separatist high command
  - Lucrehulk
  - MagnaGuards
  - heavy factories

Tech 5: secret weapons
  - Invisible Hand
  - Malevolence-style unit
  - Grievous final campaign assets
```

---

## 7. Planet design

## 7.1. Core planets

```text
Coruscant:
  - Republic capital
  - high income
  - political/story events

Kamino:
  - clone production
  - clone infantry discount
  - Republic strategic vulnerability

Kuat:
  - Republic/late-war shipyard
  - capital ship production

Corellia:
  - balanced industrial world
  - medium ship production

Naboo:
  - story planet
  - Padme / Naboo guard options
```

## 7.2. Separatist planets

```text
Geonosis:
  - CIS starting world
  - droid foundries
  - Episode II story battle

Muunilinst:
  - Banking Clan
  - CIS income bonus

Hypori:
  - droid production
  - Grievous story battle

Ryloth:
  - contested Outer Rim world

Mustafar:
  - late-game story location
  - Episode III ending branch
```

---

## 8. AI roadmap

## 8.1. First AI milestone

```text
Republic AI:
  - builds clone infantry
  - builds ARC-170 / Acclamator
  - upgrades starbases
  - advances tech

CIS AI:
  - spams B1/B2 droids
  - builds Vulture/Munificent fleets
  - expands aggressively
  - advances tech
```

## 8.2. Later AI personality

```text
Republic:
  - defends Core Worlds
  - uses stronger but smaller fleets
  - prioritizes Kamino, Coruscant, Kuat

CIS:
  - expands through Outer Rim
  - uses larger cheaper fleets
  - targets Kamino and shipyards
```

---

## 9. Milestones

## Milestone 0 — Documentation and cleanup

```text
[ ] create file index
[ ] create Republic roster document
[ ] create CIS roster document
[ ] document current active XML include chain
[ ] identify unused Holding files
```

## Milestone 1 — Two playable factions

```text
[ ] Republic faction definition stable
[ ] CIS faction definition stable
[ ] both visible/selectable where needed
[ ] unique colors/icons/text IDs
[ ] no dependency on Underworld names in player-facing UI
```

## Milestone 2 — Minimal GC

```text
[ ] 8–10 planet Clone Wars GC
[ ] Republic starts on Coruscant/Kamino
[ ] CIS starts on Geonosis
[ ] basic trade routes
[ ] starting credits and tech levels
[ ] control-all-planets win condition
```

## Milestone 3 — Minimum viable rosters

```text
Republic:
  [ ] clone infantry
  [ ] ARC-170
  [ ] Acclamator
  [ ] AT-TE
  [ ] LAAT
  [ ] Obi-Wan or Anakin

CIS:
  [ ] B1 droids
  [ ] B2 droids
  [ ] Vulture droids
  [ ] Munificent
  [ ] AAT
  [ ] Dooku or Grievous
```

## Milestone 4 — AI works

```text
[ ] Republic AI builds units
[ ] CIS AI builds units
[ ] both upgrade tech
[ ] both upgrade starbases
[ ] both attack planets
[ ] no idle AI after 20 minutes
```

## Milestone 5 — Movie story layer

```text
[ ] Geonosis event
[ ] Coruscant battle event
[ ] Grievous hunt event
[ ] Order 66 branch or finale
```

## Milestone 6 — Polish

```text
[ ] icons
[ ] text
[ ] tooltips
[ ] sounds
[ ] missing model checks
[ ] balance pass
[ ] readme/changelog
```

---

## 10. Recommended first implementation path

Если начинать прямо в этом репозитории, лучший первый технический путь такой:

```text
1. Создать docs по Clone Wars design.
2. Не трогать старый RotC gameplay до появления прототипа.
3. Создать минимальный CIS faction entry на основе Underworld или Pirates.
4. Создать минимальную Clone Wars GC на 8–10 планет.
5. Использовать существующую Republic как временную Republic фракцию.
6. Использовать Underworld/Zann как временный CIS placeholder.
7. Постепенно переименовывать player-facing сущности в CIS.
8. Заменять roster placeholder-ы на реальные CIS units.
9. Вынести Republic units в CW_Republic_* файлы.
10. После стабильного прототипа удалить/архивировать ненужный RotC контент.
```

---

## 11. Правило разработки

Каждое новое изменение должно отвечать на вопрос:

> Это помогает сделать playable Clone Wars experience за Republic и CIS?

Если нет — изменение лучше отложить.

