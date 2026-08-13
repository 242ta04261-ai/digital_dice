# 🎲 Digital Dice using Verilog

A simple FPGA-based digital dice implemented in Verilog HDL.

The project uses a push button to roll a virtual dice and displays a random value from **1 to 6** on a 7-segment display.

## ✨ Features

- 🎲 Dice values from 1 to 6
- 🔘 Push-button controlled dice roll
- ⏱️ Uses FPGA clock as the timing source
- 🔢 Displays the dice value on a 7-segment display
- 🧪 Includes a Verilog testbench for simulation
- 💻 Compatible with VS Code
- 📦 Easy to upload to GitHub

## 📁 Project Structure

```text
digital-dice/
│
├── src/
│   └── digital_dice.v
│
├── sim/
│   └── digital_dice_tb.v
│
├── README.md
│
└── .gitignore
