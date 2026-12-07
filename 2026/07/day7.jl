lines = readlines("07/input.txt")

struct Between
    n1::String
    n2::String
end

struct DistFrom
    node::String
    offset::Tuple{Int, Int}
end

struct Coords
    coords::Tuple{Int, Int}
end

struct LineInfo
    node::String
    info::Union{Between, DistFrom, Coords}
end

function parse_coords(c)
    cs = split(c, ",")
    @assert length(cs) == 2
    return (parse(Int, cs[1]), parse(Int, cs[2]))
end

function parse_line(line)
    words = split(line)
    node = words[1]
    @assert words[2] == "is"

    info = nothing
    if words[3] == "at"
        info = Coords(parse_coords(words[4]))
    elseif words[3] == "between"
        @assert words[5] == "and"
        info = Between(words[4], words[6])
    else
        @assert words[4] == "from"
        info = DistFrom(words[5], parse_coords(words[3]))
    end
    return node=>info
end

infos = Dict([parse_line(line) for line in lines])

function midpoint(p1, p2)
    x = (p1[1] + p2[1]) ÷ 2
    y = (p1[2] + p2[2]) ÷ 2
    return (x, y)
end

function add_offset(p, offset)
    return (p[1] + offset[1], p[2] + offset[2])
end

function resolve!(coords, infos, node)
    if node in keys(coords)
        return
    end
    info = infos[node]
    if info isa Coords
        coords[node] = info.coords
    elseif info isa Between
        resolve!(coords, infos, info.n1)
        resolve!(coords, infos, info.n2)
        coords[node] = midpoint(
            coords[info.n1], coords[info.n2]
        )
    elseif info isa DistFrom
        resolve!(coords, infos, info.node)
        coords[node] = add_offset(coords[info.node], info.offset)
    end
end

coords = Dict{String, Tuple{Int, Int}}()
resolve!(coords, infos, "SHOVEL")
coords["SHOVEL"]
