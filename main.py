
import os
import subprocess

PROGRAMS = {
    1: "01_program.py",
    2: "02_program.py",
    3: "03_program.py",
    4: "04_program.py",
    5: "05_program.py",
    6: "06_program.py",
    7: "07_program.py",
    8: "08_program.py",
    9: "09_program.py",
    10: "10_program.py",
}

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PROGRAM_DIR = os.path.join(BASE_DIR, "programs")

def banner():
    os.system("clear")
    print("""
╔══════════════════════════════════╗
║          DROGO TOOLKIT           ║
╚══════════════════════════════════╝
""")

def menu():
    banner()

    for number, filename in PROGRAMS.items():
        print(f"[{number:02}] {filename}")

    print("\n[00] Exit")

    choice = input("\nSelect an option: ")

    if choice == "0":
        print("Exiting...")
        return False

    try:
        number = int(choice)
        filename = PROGRAMS[number]
    except (ValueError, KeyError):
        input("Invalid option. Press Enter...")
        return True

    filepath = os.path.join(PROGRAM_DIR, filename)

    if not os.path.isfile(filepath):
        input("Program file not found. Press Enter...")
        return True

    with open(filepath, "r", encoding="utf-8") as file:
        code = file.read()

    subprocess.run(
        ["xclip", "-selection", "clipboard"],
        input=code,
        text=True,
        check=True
    )

    print(f"\n[+] {filename}")
    print("[✓] Source code copied to clipboard!")

    input("\nPress Enter to continue...")
    return True

while menu():
    pass

