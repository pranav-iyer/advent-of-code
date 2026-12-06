lines = readlines("06/input.txt")

struct LineInfo
    left::Int
    right::Vector{Int}
end

function parseline(line)
    left, right = split(line, "-")
    right = [parse(Int, n) for n in split(right, ",")]
    left = parse(Int, left)
    return LineInfo(left, right)
end

function pushDef!(L, k, v)
    if k in keys(L)
        push!(L[k], v)
    else
        L[k] = [v]
    end
end
function construct_adjl(lines)
    maxN = 0
    lineInfos = Vector{LineInfo}()
    for line in lines
        info = parseline(line)
        if info.left > maxN
            maxN = info.left
        end
        if maximum(info.right) > maxN
            maxN = maximum(info.right)
        end
        push!(lineInfos, info)
    end
    
    L = Dict{Int, Vector{Int}}()
    for info in lineInfos
        for r in info.right
            pushDef!(L, info.left, r)
            pushDef!(L, r, info.left)
        end
    end
    return L
end

function bfs(L, start)
    D = Dict{Int, Int}()
    to_visit = [(start, 0)]
    while ~isempty(to_visit)
        curr = popfirst!(to_visit)
        if curr[1] ∈ keys(D)
            continue
        end
        D[curr[1]] = curr[2]
        for neighbor ∈ L[curr[1]]
            if neighbor ∉ keys(D)
                push!(to_visit, (neighbor, curr[2] + 1))
            end
        end
    end
    return D
end


L = construct_adjl(lines)
corners = [k for k in keys(L) if length(L[k])==2]
distmaps = [bfs(L, corner) for corner in corners]
mids = [
    Set(k for k in keys(D) if D[k] == 40) for D in distmaps
]
println(intersect(mids...))

#%% part 2
function shortest_path(L, startn, endn)
    previous = Dict{Int, Int}()
    to_visit = [(startn, -1)]
    while ~isempty(to_visit)
        curr = popfirst!(to_visit)
        if curr[1] ∈ keys(previous)
            continue
        end
        previous[curr[1]] = curr[2]
        if curr[1] == endn
            break
        end
        for neighbor ∈ L[curr[1]]
            if neighbor ∉ keys(previous)
                push!(to_visit, (neighbor, curr[1]))
            end
        end
    end
    
    # construct path
    path = []
    curr = endn
    while curr != startn
        pushfirst!(path, curr)
        curr = previous[curr]
    end
    pushfirst!(path, startn)
    return path
end

bfs1 = bfs(L, 1)
bfs2 = bfs(L, 2)
bfs3 = bfs(L, 3)

cdist1 = [bfs1[c] for c in corners]
cdist2 = [bfs2[c] for c in corners]
cdist3 = [bfs3[c] for c in corners]

function taxicab_unit_circle(d)
    ps = Vector{Vector{Int}}()
    for x = -d:d
        if abs(x) == d
            push!(ps, [x;d-abs(x)])
        else
            push!(ps, [x;d-abs(x)])
            push!(ps, [x;abs(x)-d])
        end
    end
    return ps
end
function taxicab_circle(center, d)
    ps = taxicab_unit_circle(d)
    for i in eachindex(ps)
        ps[i] += center
    end
    return Set(ps)
end

function triangulate(p1, p2, p3, d1, d2, d3)
    c1 = taxicab_circle(p1, d1)
    c2 = taxicab_circle(p2, d2)
    c3 = taxicab_circle(p3, d3)
    res = intersect([c1, c2, c3]...)
    return transpose(stack(res))
end


p1 = [47,30]
p2 = [29,59]
p3 = [56,35]
possible(node) = triangulate(p1, p2, p3, bfs1[node], bfs2[node], bfs3[node])


using Plots;
pos_center = possible(1249)
scatter(pos_center[:,1], pos_center[:,2])
pos_cor = Vector{Matrix{Int}}(undef, 4)
for i = 1:4
    pos_cor[i] = possible(corners[i])
    scatter!(pos_cor[i][:,1], pos_cor[i][:,2])
end
pos_trg = possible(2026)
scatter!(pos_trg[:,1], pos_trg[:,2])
xlabel!("x")

offset_center = (pos_center[:,1] - pos_center[:,2])[1]
# check corners where only one point lies along the line
matching_offset(pts, offset) = pts[ (pts[:,1] - pts[:,2] .== offset) , :]
# nailed down corner 1 location
cor1_loc = matching_offset(pos_cor[1], offset_center)[1,:]
bfs_cor1 = bfs(L, corners[1])

function intersection(ps, ds)
    res = taxicab_circle(ps[1], ds[1])
    for j = 2:length(ps)
        circ = taxicab_circle(ps[j], ds[j])
        intersect!(res, circ)
    end
    return transpose(stack(res))
end

trg = 2026
# now we have enough data to find 2026's position exactly
pos_trg = intersection([p1, p2, p3, cor1_loc], [bfs1[trg] bfs2[trg] bfs3[trg] bfs_cor1[trg]])
println(pos_trg)
