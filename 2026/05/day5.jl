
oct(n) = parse(Int, string(n, base=8))
repl(n, a, b) = parse(Int, replace(string(n), a => b))
appd(n, a) = parse(Int, string(n) * a)
bksp(n) = n > 9 ? parse(Int, string(n)[1:end-1]) : 0

function apply(button, state)
    button = button[2:end-1]
    if button == "oct"
        return oct(state)
    elseif button == "bksp"
        return bksp(state)
    elseif button[1] == '*'
        return state * parse(Int, button[2])
    elseif button[1] == '/'
        return state ÷ parse(Int, button[2])
    elseif length(button) == 1 && isdigit(button[1])
        return appd(state, button)
    elseif button[2:3] == "->"
        return repl(state, button[1], button[4])
    else
        throw(error("invalid button: $button"))
    end
end

buttons = split(readline("05/input.txt"))
test_buttons = split("[9] [*9] [/2] [1->9] [oct] [bksp]")

function count_three_presses(buttons)
    end_vals = Set(0)
    for i = eachindex(buttons)
        first = apply(buttons[i], 0)
        push!(end_vals, first)
        for j = eachindex(buttons)
            second = apply(buttons[j], first)
            push!(end_vals, second)
            for k = eachindex(buttons)
                third = apply(buttons[k], second)
                push!(end_vals, third)
            end
        end
    end
    return sum(end_vals)
end
println(count_three_presses(buttons))

#%%
function count_all_ops!(found, n, ops)
    if n > 9999 || n in found
        return
    end
    push!(found, n)
    for op in ops
        count_all_ops!(found, apply(op, n), ops)
    end
end
s = Set{Int64}()
count_all_ops!(s, 0, buttons)
println(sum(s))
