# EFN Language Syntax Guide

This is the official specification for commands, data types, and formatting rules in the **EFN** programming language.

---

## 1. Comments
Lines starting with a `#` symbol are ignored by the interpreter.
```text
# This is a comment

## 2. Output (out)
The out command prints values or results to the screen.
out "Hello World!"

## 3. Mathematical Expressions
* = multiply
+ = plus
- = minus
/ = divide

## 4. Variables
set my_name = "Alex"
set x = 45
set math_equation = 5 * 5 + 5


4. Loops & Indentation

    CRITICAL RULE: Any code blocks nested inside loops MUST start with an indentation of exactly 4 spaces or 1 tab (\t).
    The for Loop
for 3:
    out "This text will repeat 3 times"
    The while Loop
set counter = 1
while counter <= 5:
    out counter
    set counter = counter + 1

    
exaple of program:


# --- Welcome message ---
set title = "=== EFN Execution Demo ==="
out title

# --- Math and Variables ---
set base_num = 50
set multiplier = 2
out base_num * multiplier

# --- Loop Demo ---
set index = 1
while index < 4:
    out index
    set index = index + 1

out "=== Program Finished ==="
