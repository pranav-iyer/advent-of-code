inp = strip(read("02/input.txt", String))
order = "roygbv"
color_indices = Dict([order[i]=>i for i in eachindex(order)])
distance(c1, c2) = begin
    if c1 == c2
        return 6
    else
        return mod(color_indices[c2] - color_indices[c1], 6)
    end
end
total_distance(inp) = begin
    curr = 'r'
    dist = 0
    for i = eachindex(inp)
        dist += distance(curr, inp[i])
        curr = inp[i]
    end
    return dist
end
println(total_distance(inp))


#%% part 2
get_counts(s) = begin
    d = Dict{Char, Int}();
    for i = eachindex(s)
        c = s[i]
        if c in keys(d)
            d[c] += 1
        else
            d[c] = 1
        end
    end
    return d
end
construct_input(d) = begin
    res = ""
    for c in "rvbgyo"
        if c in keys(d)
            res *= repeat(c, d[c])
        end
    end
    return res
end
maxDist(s) = begin
    d = get_counts(s)
    i = construct_input(d)
    total_distance(i)
end

maxDist(inp)
