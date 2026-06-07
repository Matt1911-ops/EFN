import config

def evaluate_expression(expression):
    expression = expression.strip()
    
    if (expression.startswith('"') and expression.endswith('"')) or (expression.startswith("'") and expression.endswith("'")):
        return expression[1:-1]
        
    try:
        return eval(expression, {}, config.variables)
    except:
        return expression

def run_code(lines):
    line_index = 0
    while line_index < len(lines):
        line = lines[line_index].strip()
        
        if not line or line.startswith("#"):
            line_index += 1
            continue

        if line.startswith("out "):
            expression = line[4:].strip()
            print(evaluate_expression(expression))
            line_index += 1

        elif line.startswith("set "):
            parts = line[4:].split("=", 1)
            if len(parts) == 2:
                variable_name = parts[0].strip()
                variable_value = evaluate_expression(parts[1].strip())
                config.variables[variable_name] = variable_value
            line_index += 1

        elif line.startswith("while "):
            condition = line[6:].rstrip(":").strip()
            
            loop_body = []
            loop_index = line_index + 1
            while loop_index < len(lines):
                next_line = lines[loop_index]
                if next_line.startswith("    ") or next_line.startswith("\t") or next_line.strip() == "":
                    if next_line.strip() != "":
                        loop_body.append(next_line[4:])
                    else:
                        loop_body.append(next_line)
                    loop_index += 1
                else:
                    break
            
            while evaluate_expression(condition) == True:
                run_code(loop_body)
            
            line_index = loop_index

        elif line.startswith("for "):
            times_expression = line[4:].rstrip(":").strip()
            times = int(evaluate_expression(times_expression))
            
            loop_body = []
            loop_index = line_index + 1
            while loop_index < len(lines):
                next_line = lines[loop_index]
                if next_line.startswith("    ") or next_line.startswith("\t") or next_line.strip() == "":
                    if next_line.strip() != "":
                        loop_body.append(next_line[4:])
                    else:
                        loop_body.append(next_line)
                    loop_index += 1
                else:
                    break
            
            for _ in range(times):
                run_code(loop_body)
            
            line_index = loop_index

        else:
            print(f"Error: Unknown command -> {line}")
            line_index += 1
