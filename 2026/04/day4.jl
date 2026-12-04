lines = readlines("04/input.txt")
N = length(lines)

function has_conflict(constraints, k)
    d = Dict([j => '?' for j = 1:k])
    for c in constraints
        if d[c[1]+1] == '?'
            d[c[1]+1] = c[2]
        elseif d[c[1]+1] != c[2]
            return true
        end
    end
    return false
end

function possible_in(barcode, k)
    if k >= length(barcode)
        return true
    end
    constraints = [(mod(i, k), barcode[i]) for i in eachindex(barcode) if barcode[i] != '?']
    if k == 1
        return length(unique(c[2] for c in constraints)) == 1
    end
    return ~has_conflict(constraints, k)
end

function count_instructions(barcode)
    fixed_count = sum(c != '?' for c in barcode)
    if fixed_count ∈ [0, 1]
        return 1
    else
        for k = 1:length(barcode)
            if possible_in(barcode, k)
                return k
            end
        end
    end
end

test_lines = split("rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???")

total_instructions = sum(count_instructions.(lines))
println("Total instructions: $total_instructions")

#%%
test_lines = split("rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r")
full_barcode = prod(test_lines)
full_instructions = count_instructions(full_barcode)
println("Total instructions (full): $full_instructions")
