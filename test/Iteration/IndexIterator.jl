using ReachabilityBase.Iteration

@test_throws AssertionError IndexIterator{Int}((x, i) -> i, nothing, -1)

# basic iteration
it = IndexIterator{Int}((x, i) -> x * i, 10, 3)
@test length(it) == 3
@test eltype(it) == eltype(typeof(it)) == Int
@test collect(it) == [10, 20, 30]
@test (@inferred collect(it)) isa Vector{Int}
@test [v for v in it] == [10, 20, 30]

# no elements
it = IndexIterator{Float64}((x, i) -> error("must not be called"), nothing, 0)
@test length(it) == 0 && isempty(collect(it)) && collect(it) isa Vector{Float64}

# iteration is type-stable
function sum_first(it)
    s = 0
    for v in it
        s += v[1]
    end
    return s
end
it = IndexIterator{Vector{Int}}((x, i) -> [x * i], 2, 3)
@test (@inferred sum_first(it)) == 12

# index-dependent branches (typical use case)
f(x, i) = i == 1 ? [x] : [-x]
it = IndexIterator{Vector{Int}}(f, 3, 2)
@test collect(it) == [[3], [-3]]
