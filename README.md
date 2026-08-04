# 🧮 8086 Assembly Calculator

A console-based calculator developed using **8086 Assembly Language**.

The calculator allows users to perform basic arithmetic operations through a simple text-based interface while demonstrating fundamental Assembly programming concepts such as conditional branching, loops, arithmetic instructions, input/output handling, and error checking.

---

## 📌 Overview

This project was developed as part of an Assembly Language course to practice low-level programming using the 8086 architecture.

The application repeatedly accepts two integer inputs from the user, displays a menu of arithmetic operations, performs the selected operation, and prints the result.

It also validates division operations by preventing division by zero and allows users to perform multiple calculations without restarting the program.

---

## ✨ Features

- Console-based user interface
- Addition
- Subtraction
- Multiplication
- Division
- Division-by-zero protection
- Repeat calculations without restarting
- Simple menu-driven interaction
- User input validation for operation selection

---

## 🛠 Technologies Used

- 8086 Assembly Language
- Turbo Assembler (TASM)
- DOS Console

---

## 📂 Project Structure

```text
8086-Assembly-Calculator/
│
├── screenshots/
│     calculator_demo.png
│
├── calculator.asm
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## 🚀 Running the Project

Open the project using Turbo Assembler (TASM) or any compatible 8086 emulator.

Assemble and run the source file:

```text
calculator.asm
```

The program will launch directly inside the DOS console.

---

## 📖 Program Workflow

1. The user enters the first number.
2. The user enters the second number.
3. A menu of arithmetic operations is displayed.
4. The user selects an operation by entering a number from **1** to **4**.
5. The calculator performs the selected operation.
6. The result is displayed.
7. The user is asked whether to perform another calculation.
8. If **Y** is selected, the program starts over.
9. If **N** is selected, the program exits.

---

## 📷 Program Demo

![Calculator Demo](screenshots/calculator_demo.png)

---

## ⚠ Error Handling

The calculator checks for invalid division operations.

If the user attempts to divide by zero, the program displays:

```text
Division by zero error!
```

instead of performing the calculation.

---

## 📝 Example Session

```text
Enter first number: 5
Enter second number: 9

1. Addition
2. Subtraction
3. Multiplication
4. Division

Choose operation (1-4): 3

Result = 45

Do you want another operation? (y/n): y
```

---

## 📚 Course Information

**Course:** Computer Architecture / Assembly Language

This project was developed as part of a university Assembly Language course to practice low-level programming concepts, arithmetic operations, loops, branching instructions, and user interaction using the 8086 architecture.

---

## 🎯 Learning Outcomes

During this project, the following concepts were practiced:

- 8086 Assembly Programming
- Arithmetic Instructions
- Conditional Branching
- Loops
- Procedures
- User Input / Output
- Error Handling
- Menu-Driven Programs

---

## 📌 Notes

- The calculator is designed for **non-negative integer inputs**.
- Division by zero is handled safely.
- The application runs entirely in the console.

---

## 📜 License

This project is intended for educational purposes only.

Licensed under the MIT License.

See the **LICENSE** file for more information.