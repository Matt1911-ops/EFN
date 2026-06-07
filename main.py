import os
import sys
import core

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: efn <filename.efn>")
    else:
        file_path = sys.argv[1]
        if not os.path.exists(file_path):
            print(f"Error: {file_path} not found")
        else:
            with open(file_path, "r", encoding="utf-8") as file:
                code_lines = file.readlines()
            core.run_code(code_lines)
