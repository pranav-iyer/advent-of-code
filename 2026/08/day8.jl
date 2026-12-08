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
    curr = next(curr, i)
    i += 1
end

pass = curr[start:(start+password_length-1)]
println(pass)

#%%
offset = 100000000000000
lines = readlines("08/input.txt")
seed = split(lines[1])[2]
start = parse(Int, split(lines[2])[3]) + offset
password_length = parse(Int, split(lines[3])[3])

number_to_find = start - length(seed)
# we need number_to_find = n*(n+1) / 2
# i.e. n^2/2 + n / 2 - number_to_find = 0
# i.e. = n = (-0.5 \pm sqrt(0.25 + 2*number_to_find))
n = -0.5 + sqrt(0.25 + 2*number_to_find)
idx = Int(ceil(n))

# then we need to compute the first 2idx sections of the string
function update!(curr, N)
    append!(curr, curr[(2*N-1):-1:N])
end

curr = collect(seed)
i = 1
while length(curr) < 2*idx + length(seed)
    update!(curr, i)
    i += 1
end
# println(curr)

#next section is curr[(2i-1):-1:i]
sect = String(curr[(2idx-1):-1:idx])
off = number_to_find - (idx*(idx - 1)) ÷ 2
println(sect[off:off+password_length - 1])
