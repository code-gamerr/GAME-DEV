# THIRD-SpacE Focus Thread

A 3D single-player action-adventure game featuring a precision-based "Focus Thread" combat system. This vertical slice demonstrates the core mechanics in a training arena environment.

## 🎮 Live Demo

**Play now:** [https://code-gamerr.github.io/THIRD-SpacE/](https://code-gamerr.github.io/THIRD-SpacE/)

> **Note:** After merging, enable GitHub Pages in repository Settings → Pages → Source: GitHub Actions

## 🎯 Features

- **Focus Thread Combat System**: Precision-based targeting and timing mechanics
- **Training Arena**: Practice against training dummies
- **Progression System**: Unlock upgrades and abilities
- **Accessibility Options**: Configurable timing windows and targeting assistance
- **Full UI**: Main menu, pause system, win/lose states

## 🕹️ Controls

| Action | Key/Button |
|--------|-----------|
| **Movement** | WASD |
| **Look Around** | Mouse |
| **Activate Focus Thread** | Q |
| **Charge Attack** | Left Mouse Button (hold) |
| **Cancel Attack** | Right Mouse Button |
| **Pause Menu** | ESC |
| **Debug Overlay** | F3 |

### Combat System

1. Press **Q** to enter Focus Thread mode
2. Aim at a target and **hold LMB** to charge
3. Release at the right moment for maximum damage:
   - **Perfect** timing: Full damage + focus refund
   - **Good** timing: Moderate damage
   - **Poor** timing: Failed attack, costs focus
4. Use **RMB** to cancel and refund focus cost

## 🛠️ Tech Stack

- **Engine**: Godot 4.4
- **Language**: GDScript
- **Testing**: Python (logic tests)
- **CI/CD**: GitHub Actions
- **Deployment**: GitHub Pages

## 📦 Development Setup

### Prerequisites

- Godot 4.4+ ([Download](https://godotengine.org/download))
- Python 3.10+ (for logic tests)
- Git

### Running Locally

1. Clone the repository:
   ```bash
   git clone https://github.com/code-gamerr/THIRD-SpacE.git
   cd THIRD-SpacE
   ```

2. Open the project in Godot:
   ```bash
   godot4 --path game
   ```

3. Press F5 to run the game

### Running Tests

**Python Logic Tests:**
```bash
cd scripts
python3 test_focus_thread.py -v
```

**GDScript Tests** (if GUT is installed):
```bash
godot4 --path game -s addons/gut/gut_cmdln.gd
```

## 🏗️ Project Structure

```
THIRD-SpacE/
├── game/                   # Godot project files
│   ├── actors/            # Player and NPC controllers
│   ├── autoload/          # Global services and managers
│   ├── focus_thread/      # Focus Thread system implementation
│   │   ├── core/         # Core ability logic
│   │   └── data/         # Data definitions and profiles
│   ├── scenes/           # Game scenes
│   ├── ui/               # User interface scenes
│   └── test/             # GDScript unit tests
├── scripts/               # Python reference implementation & tests
├── docs/                  # Documentation
├── research/              # Design research and references
└── .github/workflows/     # CI/CD configuration
```

## 🧪 Testing & CI

The project uses GitHub Actions for continuous integration:

- ✅ Python logic tests
- 🔒 Gitleaks secret scanning
- 🛡️ Semgrep security analysis
- 📦 Automated Godot web export
- 🚀 GitHub Pages deployment (main branch only)

All tests must pass before merging to main.

## 📚 Documentation

- **[AAA Game Development Skill](docs/AAA_GAME_SKILL_README.md)** - Architecture guidance
- **[Focus Thread Design](docs/FOCUS_THREAD_DESIGN.md)** - System design overview
- **[Focus Thread Technical](docs/FOCUS_THREAD_TECHNICAL.md)** - Implementation details
- **[Focus Thread Testing](docs/FOCUS_THREAD_TESTING.md)** - Test coverage

## 🎨 Design Philosophy

THIRD-SpacE is designed around:

1. **Precision over button-mashing**: Timing and accuracy matter
2. **Risk/reward trade-offs**: Perfect execution grants resource refunds
3. **Accessibility**: Configurable assists without compromising challenge
4. **Vertical slice quality**: Core systems polished before expansion

## 🤝 Contributing

This is a demonstration project. For questions or feedback, please open an issue.

## 📄 License

See repository license for details.

## 👨‍💻 Author

**Arnav Singh** ([@code-gamerr](https://github.com/code-gamerr))

---

**Status**: Vertical Slice (Q4 2026)
