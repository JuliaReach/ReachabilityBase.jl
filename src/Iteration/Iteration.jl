"""
    Iteration

This module provides convenience functionality for iteration.
"""
module Iteration

export EmptyIterator, SingletonIterator,
       StrictlyIncreasingIndices, NondecreasingIndices, BitvectorIterator,
       CartesianIterator, IndexIterator

include("EmptyIterator.jl")
include("SingletonIterator.jl")
include("StrictlyIncreasingIndices.jl")
include("NondecreasingIndices.jl")
include("BitvectorIterator.jl")
include("CartesianIterator.jl")
include("IndexIterator.jl")

end  # module
