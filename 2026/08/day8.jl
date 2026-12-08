lines = readlines("08/input.txt")

seed = split(lines[1])[2]
start = parse(Int, split(lines[2])[3])
password_length = parse(Int, split(lines[3])[3])

function next(curr, N)
    curr * curr[(N+N-1):-1:N]
end

curr = seed
i = 1
while length(curr) < (start+password_length+1)
    print("Step $i: $curr -> ")
    curr = next(curr, i)
    print("$curr \n")
    i += 1
end

pass = curr[start:(start+password_length-1)]
println(pass)