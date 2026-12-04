lines = readlines("03/input.txt")
grid = [[c for c in line] for line in lines]

isSquare(grid, i, j, s) = grid[i][j] == '#' && grid[i+s][j] == '#' && grid[i][j+s] == '#' && grid[i+s][j+s] == '#'

N = length(grid)
count = 0
for i = 1:N-1, j = 1:N-1
    maxS = min(N - i, N - j)
    for s = 1:maxS
        if isSquare(grid, i ,j, s)
            count += 1
        end
    end
end
println(count)

#%%
using LinearAlgebra
function get_points(grid)
    N = length(grid)
    points = Vector{Vector{Int}}()
    for i = 1:N, j=1:N
        if grid[i][j] == '#'
            push!(points, [i,j])
        end
    end
    points
end
pairwiseDist(p1, p2) = sum((p1 - p2).^2)
function get_all_dists(points)
    N = length(points);
    M = Matrix{Int}(undef, N,N)
    for i = 1:N, j = i+1:N
        M[i,j] = pairwiseDist(points[i], points[j])
    end
    M
end


points = get_points(grid)
pointSet = Set(points)
Np = length(points)

#%%

function otherCorners(p1, p2)
    di, dj = p2 - p1
    return [
        p1 + [dj, -di],
        p2 + [dj, -di],
    ]
end

validPoint(p) = all(p .>= 1) && all(p .<= N)

function countSquares(grid)
    points = get_points(grid)
    pointSet = Set(points)
    Np = length(points)
    numSq = 0
    for i = 1:Np, j = i+1:Np
        p1, p2 = points[i], points[j]
        p3, p4 = otherCorners(p1, p2)
        if ~validPoint(p3) || ~validPoint(p4)
            continue
        end
        if p3 in pointSet && p4 in pointSet
            println("$p1 $p2 $p3 $p4")
            numSq += 1
        end
    end
    return numSq
end

testGrid(gridstr) = [[c for c in line] for line in split(gridstr)]
println(countSquares(grid) / 2)
#%%
