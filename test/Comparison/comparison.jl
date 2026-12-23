using ReachabilityBase.Comparison, Test
using SparseArrays: sparsevec

# isidentical
@test isidentical(1, 1)
@test !isidentical(1, 2)
@test !isidentical(1, 1.0)

# approximate <=
@test _leq(2e-15, 1e-15) && _leq(1e-15, 2e-15)
@test _leq(1 // 100, 1 // 99) && _leq(1 // 100, 0.099)

# approximate <= with ztol
@test !_leq(2e-15, 1e-15; ztol=1e-15) && _leq(1e-15, 2e-15; ztol=1e-15)

# approximate >=
@test _geq(2e-15, 1e-15) && _geq(1e-15, 2e-15)

# approximate >= with ztol
@test _geq(2e-15, 1e-15; ztol=1e-15) && !_geq(1e-15, 2e-15; ztol=1e-15)

# default absolute zero tolerance for rational
_ztol(eltype(1 / 100)) == zero(Rational{Int})

# default absolute zero tolerance for FP
_ztol(eltype(0.01)) == sqrt(eps(Float64))

# approximately zero tests
@test isapproxzero(0 // 1)
@test isapproxzero(1e-8) && !isapproxzero(1e-8; ztol=1e-10)
@test isapproxzero([0 // 1, 0//1])
@test !isapproxzero([0 // 1, 1//1])

# approximate equality
@test !_isapprox(1 // 1, 1 // 1 + 1 // 1000000000000)
@test _isapprox(2e-15, 1e-15)
@test !_isapprox(2e-6, 1e-6)

# integer numbers are compared exactly
@test _isapprox(2, 2) && !_isapprox(2, 3) && _isapprox(Int32(2), 2)
@test !_isapprox(2, 3; atol=1)  # tolerances are ignored

# approximate equality for arrays
for N in [Float32, Float64]
    @test _isapprox(N[1, 2, 3], N[1, 2, 3])
    @test _isapprox(N[1 0; 0 1], N[1 0; 0 1])
end

# integer arrays are compared exactly
@test _isapprox([1, 2], [1, 2]) && !_isapprox([1, 2], [1, 3]) && !_isapprox([1, 2], [1, 2, 3])
@test _isapprox(sparsevec([1], [2], 3), sparsevec([1], [2], 3))
@test !_isapprox(sparsevec([1], [2], 3), sparsevec([2], [2], 3))
