"""
    IndexIterator{T}(f, x, n::Int)

Iterator over the elements `f(x, i)` for `i = 1, …, n`.

### Fields

- `f` -- function taking `x` and an index `i::Int`
- `x` -- first argument passed to `f`
- `n` -- number of elements

### Notes

This iterator is useful to iterate over elements that can be computed cheaply
from an index, without allocating a vector of all elements.

The element type `T` must be passed explicitly; it is not inferred from `f`.
It is only used for `eltype`; the elements are not converted or checked, so `T`
should be the return type of `f`.

### Examples

```jldoctest; setup = :(using ReachabilityBase.Iteration)
julia> it = IndexIterator{Int}((x, i) -> x * i, 10, 3);

julia> collect(it)
3-element Vector{Int64}:
 10
 20
 30
```
"""
struct IndexIterator{T,F,S}
    f::F
    x::S
    n::Int

    function IndexIterator{T}(f::F, x::S, n::Int) where {T,F,S}
        @assert n >= 0 "the number of elements must be nonnegative, but it is $n"
        return new{T,F,S}(f, x, n)
    end
end

Base.eltype(::Type{<:IndexIterator{T}}) where {T} = T
Base.length(it::IndexIterator) = it.n

@inline function Base.iterate(it::IndexIterator, i::Int=1)
    if i > it.n
        return nothing
    end
    return (it.f(it.x, i), i + 1)
end
