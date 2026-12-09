lines = readlines("09/input.txt")
grid = [collect(line) for line in lines]
N = length(grid)

DIRS = ["up", "right", "down", "left"]
OPPOSITES = Dict([
    "up" => "down",
    "right" => "left",
    "down" => "up",
    "left" => "right",
])
opp(dir) = OPPOSITES[dir]
INPUT_DIRS = Dict([
    'F' => ("right", "down"),
    'L' => ("up", "right"),
    'J' => ("up", "left"),
    '7' => ("down", "left"),
    '|' => ("up", "down"),
    '-' => ("right", "left"),
])

getchar(dirs) = begin
    dirSet = Set(dirs)
    if dirSet == Set(["down" "right"])
        return 'F'
    elseif dirSet == Set(["up" "right"])
        return 'L'
    elseif dirSet == Set(["down" "left"])
        return '7'
    elseif dirSet == Set(["up" "left"])
        return 'J'
    elseif dirSet == Set(["up" "down"])
        return '|'
    elseif dirSet == Set(["right" "left"])
        return '-'
    else
        throw(error("Invalid set of directions"))
    end
end

"return the neighbords of (i,j) on the grid, clockwise starting from top
i.e. [above, right, below, left]
"
function neighbors(grid, i, j)
    N = length(grid)
    neighbors = Char[
        # top
        i == 1 ? '#' : grid[i-1][j],
        # right
        j == N ? '#' : grid[i][j+1],
        # bottom
        i == N ? '#' : grid[i+1][j],
        # left
        j == 1 ? '#' : grid[i][j-1],
    ]
end

@enum ResolveStatus possible impossible mandatory

function get_information(grid, i, j)
    neigh = neighbors(grid, i, j)
    statuses = [possible, possible, possible, possible]
    for i = 1:4
        if neigh[i] == '#'
            statuses[i] = impossible
        elseif neigh[i] ∈ keys(INPUT_DIRS)
            if opp(DIRS[i]) ∈ INPUT_DIRS[neigh[i]]
                statuses[i] = mandatory
            else
                statuses[i] = impossible
            end
        end
    end
    return statuses
end

function resolve(grid, i, j)
    statuses = get_information(grid, i,j)
    # if two directions are mandatory, done
    mandDirs = DIRS[findall(statuses .|> (s -> s == mandatory))]
    if length(mandDirs) > 2
        throw(error("Impossible state: three directions are mandatory"))
    end
    if length(mandDirs) == 2
        return getchar(mandDirs)
    end

    # if only two directions are possible, done
    impDirs = DIRS[findall(statuses .|> (s -> s == impossible))]
    if length(impDirs) > 2
        throw(error("Impossible state: more than three directions are impossible"))
    end
    if length(impDirs) == 2
        return getchar(DIRS[findall(statuses .|> (s -> s != impossible))])
    end

    return '.'
end

function oneResolvePass!(grid)
    N = length(grid)
    for i = 1:N, j = 1:N
        if grid[i][j] != '.'
            continue
        end
        grid[i][j] = resolve(grid, i, j)
    end
end

PRINTING_TIME = Dict([ '|'=>2, '-'=>3, 'F'=>5, '7'=>7, 'L'=>11,'J'=>13 ])

position_factor(i,j) = 1 + (i-1) + (j-1)*1000
score(grid) = begin
    N = length(grid)
    scr = 0
    for i = 1:N, j=1:N
        if grid[i][j] ∉ ['.', '#']
            scr += position_factor(i,j) * PRINTING_TIME[grid[i][j]]
        end
    end
    scr
end

scr = score(grid)
for i = 1:100
    oneResolvePass!(grid)
    newScore = score(grid)
    if newScore == score
        break
    end
    global scr = newScore
end
println(scr)

#%%
i, j = 2,2
info = get_information(grid, i, j)
possible_dirs(grid, i, j) = DIRS[findall(get_information(grid, i, j) .|> (s -> s == possible))]
mandatory_dirs(grid, i, j) = DIRS[findall(get_information(grid, i, j) .|> (s -> s == mandatory))]
impossible_dirs(grid, i, j) = DIRS[findall(get_information(grid, i, j) .|> (s -> s == impossible))]
