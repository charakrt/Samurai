# ⚔️ The Samurai Chronicles — a turn-based battle simulation in Dart

A console battle simulation set in feudal Japan, written in **Dart** as an exercise in object-oriented programming.
Two teams of samurai — loyal **Military Samurai** and wandering **Ronin** — clash in a narrated battle where weapons, armor, horses and a touch of randomness decide who is left standing.

The project was built as an intermediate-level assignment (Level 15) at the **Computer Science Center (CSC)**, Athens, and is split into two separate programs:

| Program | What it does |
|---|---|
| **Part A — The scripted battle** | Five named warriors (3 Military Samurai against 2 Ronin brothers), the story steps of the brief, then an open battle until one team falls. |
| **Part B — The automated battle** | Six warriors of the story (3 against 3), plus 1–3 new warriors per team recruited from the keyboard. The battle then runs round by round until one team is wiped out, with critical hits and agility in play. |

---

## ✨ Features

**Part A**
- An abstract `Samurai` class with two subclasses, `MilitarySamurai` and `Ronin`, each with its own attack formula and battle cry
- Four weapon types (`katana`, `yumi`, `naginata`, `wakizashi`) modelled with an `enum`, each with its own power, multiplied ×1.8 when dual-wielding
- Defense that depends on equipment: armor absorbs 10, a horse 5, both together 15, and damage never drops below 0
- Life that is clamped between 0 and 100, and warriors who are announced dead when it runs out
- Randomness kept inside clear limits: hit power 10–20, life 35–100, a full attack ×0.90–1.10, a weak attack ×0.50–0.80
- A warrior with less than 30 life can only make weak attacks

**Part B** (adds to Part A)
- **Recruiting from the keyboard**: how many new warriors join each team (1–3), then name, team and weapon for each one. Every input is checked and asked again when it is invalid (empty name, name already taken, number out of range)
- **Critical hit**: 5% chance for any attack; a Military Samurai multiplies the damage ×1.5–2.0, a Ronin ×1.5–2.5
- **Agility**: Ronin have a 15% chance to dodge an attack completely, Military Samurai 5%
- **Automated battle loop**: the teams take turns, and each round a random living warrior from one team strikes a random living warrior from the other. The battle ends when one team has no one left (safety limit: 200 rounds)
- **Storytelling in its own class**: `Message` picks a random line for every entrance, attack, defense, dodge, critical hit, defeat and victory. It only produces text and never calculates damage
- **Paced storytelling**: press `ENTER` after every round to continue
- **Replayable battles**: an optional seed (`dart run main.dart 42`) replays exactly the same battle
- A Dart 3 **record** `(List<Samurai>, List<Samurai>)` returns both teams at once

---

## 🧱 Class design

```
Samurai (abstract)
├── name, weaponType, doubleWeapon, hasHorse, hasArmor, hitPower, life   (private, with getters/setters)
├── Samurai.recruit(name)        named constructor with random starting values
├── getProtection()              15 for armor + horse, 10 for armor, 5 for horse
├── defend(incomingDamage)       subtracts the protection, never below 0
├── getWeaponPower()             weapon base power, ×1.8 for double weapon
├── checkState()                 clamps life at 0 and reports dead/alive
├── printState()                 prints the warrior's stats
└── getType(), attack()          abstract, each subclass defines its own
    (Part B adds criticalHit() and agility())
    │
    ├── MilitarySamurai          attack = hitPower + 10              "For the Shogun!"
    │                            critical ×1.5–2.0, dodge 5%
    └── Ronin                    attack = hitPower + 5 + hitPower/4   "My blade speaks for me!"
                                 critical ×1.5–2.5, dodge 15%

Tool                             battle logic: attack(striker, defender, round), pickRandom(),
                                 isTeamDefeated(), keyboard input and recruitNewSamurai()
Message                          all the story text of Part B
```

---

## 📁 Project structure

```
Samurai/
├── part_a/
│   ├── main.dart              the scripted story and the open battle
│   ├── Samurai.dart
│   ├── MilitarySamurai.dart
│   ├── Ronin.dart
│   ├── Tool.dart
│   └── rules_test.dart        checks for the Part A rules
├── part_b/
│   ├── main.dart              the story teams and the automated battle loop
│   ├── Samurai.dart
│   ├── MilitarySamurai.dart
│   ├── Ronin.dart
│   ├── Tool.dart
│   ├── Message.dart
│   └── rules_test.dart        checks for critical hit, agility and the end of the battle
├── LICENSE
└── README.md
```

---

## 🚀 How to run

You need the [Dart SDK](https://dart.dev/get-dart) (version 3.0 or later, because the code uses records).

```bash
git clone https://github.com/charakrt/Samurai.git
cd Samurai

# Part A — the scripted battle
dart run part_a/main.dart

# Part B — the automated battle (interactive)
dart run part_b/main.dart

# Part B with a fixed seed, to replay the same battle
dart run part_b/main.dart 42

# Rule checks
dart run part_a/rules_test.dart
dart run part_b/rules_test.dart
```

Part B starts with the six warriors of the story, asks how many new warriors join each team (1–3), and then asks for the name, team and weapon of each one. After that, press `ENTER` to move the battle forward one round at a time.

---

## 🖥️ Sample output (Part B)

```
Round 9: Hattori Hanzō → Oda Nobunaga
Hattori Hanzō shouts: For the Shogun! Haaaaiiii!
«The naginata sings a deadly song!»
«Part of the blow is absorbed by his armor and horse.»
Critical hit: NO | Dodge: NO
Damage: 33.02 | Oda Nobunaga life: 71.90 → 38.88

Oda Nobunaga's current life is 38.88
Oda Nobunaga
Type: ronin
Weapon: wakizashi ×2
Horse: YES | Armor: YES
Hit Power: 17.00
Life: 38.88

Press ENTER for the next round.
```

*(Numbers change on every run because of the randomness.)*

---

## 🧠 What I practised

- Modelling attributes and behaviour in classes, with **encapsulation** (private fields, getters and setters)
- **Inheritance**, **abstract classes and methods**, and **method overriding**
- Named constructors and the `super` parameters of Dart 3
- `enum`s, `Random` inside controlled ranges, and null safety
- Static methods and Dart 3 **records**
- Reading and validating keyboard input with `stdin`
- Keeping the battle rules inside the classes, the story text in its own class and the order of events in `main`

---

## 🛠️ Next steps

- [ ] A graphical version in **Flutter**, based on the interface I designed for this game (KAZE)

---

## 👩‍💻 Author

**Charikleia (Chara) Karteri**

Built as a course assignment at Computer Science Center (CSC), Athens. The assignment brief belongs to the course; the code in this repository is my own.

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
