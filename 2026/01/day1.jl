lines = readlines("input.txt")
counts = Dict{String, Int}()
for line in lines
    if line in keys(counts)
        counts[line] += 1
    else
        counts[line] = 1
    end
end

prs = [p for p in pairs(counts)]
sort!(prs; by = x->x[2], order=Base.Reverse)
println(prod([parse(Int,p[1]) for p in prs[1:3]]))
println(prod([parse(Int,p[1]) for p in prs[end-2:end]]))
