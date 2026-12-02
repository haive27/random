# DROGO TOOLKIT

A Simple Python Code Clipboard Toolkit for Kali Linux

DROGO TOOLKIT is a lightweight, menu-driven Python application designed to make accessing and copying source code easier.

Choose a program from the terminal menu (1–10), and its complete source code will automatically be copied to your clipboard.

**No need to open individual files or manually copy code.**

## Features

- Interactive terminal-based menu
- 10 numbered program options
- Automatic source-code copying
- Kali Linux clipboard integration using xclip
- Simple keyboard navigation
- Lightweight Python implementation
- Easy-to-expand program library

## Project Structure

```text
random/
│
├── main.py
├── README.md
│
└── programs/
    ├── 01_program.py
    ├── 02_program.py
    ├── 03_program.py
    ├── 04_program.py
    ├── 05_program.py
    ├── 06_program.py
    ├── 07_program.py
    ├── 08_program.py
    ├── 09_program.py
    └── 10_program.py
```

## Requirements

- Kali Linux or compatible Linux distribution
- Python 3
- xclip
- A graphical clipboard session

## Installation

**1. Clone the repository**

```bash
git clone https://github.com/haive27/random.git
```

**2. Enter the repository**

```bash
cd random
```

**3. Install dependencies**

```bash
sudo apt update
sudo apt install python3 xclip -y
```

## Launch

```bash
python3 main.py
```

## How It Works

1. Launch DROGO TOOLKIT.
2. Select a program using its number.
3. The toolkit reads the selected Python file.
4. The complete source code is copied to your clipboard.
5. Paste the code using `CTRL + V`.

## Menu Preview

```text
╔══════════════════════════════════╗
║          DROGO TOOLKIT           ║
╚══════════════════════════════════╝

[01] 01_program.py
[02] 02_program.py
[03] 03_program.py
[04] 04_program.py
[05] 05_program.py
[06] 06_program.py
[07] 07_program.py
[08] 08_program.py
[09] 09_program.py
[10] 10_program.py

[00] Exit

Select an option:
```

## Adding Programs

1. Place your Python source file inside the `programs/` directory.
2. Use the expected filename.
3. Add or update its entry in the `PROGRAMS` dictionary in `main.py`.
4. Launch the toolkit again.

## Author

**DROGO**

GitHub: [https://github.com/haive27](https://github.com/haive27)

Repository: [https://github.com/haive27/random](https://github.com/haive27/random)

## Disclaimer

This project is intended for educational purposes, programming practice, and authorized cybersecurity learning.

Use cybersecurity programs only on systems you own or have explicit permission to test.

---

**DROGO TOOLKIT — Select. Copy. Code.**
