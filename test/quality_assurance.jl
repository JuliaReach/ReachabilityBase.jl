using ReachabilityBase, Test
import Aqua

import Pkg
@static if VERSION >= v"1.6"  # TODO make explicit test requirement
    Pkg.add("ExplicitImports")
    import ExplicitImports

    @testset "ExplicitImports tests" begin
        ignores = (:GLOBAL_RNG,)
        @test isnothing(ExplicitImports.check_all_explicit_imports_are_public(ReachabilityBase;
                                                                              ignore=ignores))
        @test isnothing(ExplicitImports.check_all_explicit_imports_via_owners(ReachabilityBase))
        ignores = (Symbol("@__doc__"), :rtoldefault, :gc_alloc_count, :time_print, :typename)
        @test isnothing(ExplicitImports.check_all_qualified_accesses_are_public(ReachabilityBase;
                                                                                ignore=ignores))
        @test isnothing(ExplicitImports.check_all_qualified_accesses_via_owners(ReachabilityBase))
        @test isnothing(ExplicitImports.check_no_implicit_imports(ReachabilityBase))
        @test isnothing(ExplicitImports.check_no_self_qualified_accesses(ReachabilityBase))
        @test isnothing(ExplicitImports.check_no_stale_explicit_imports(ReachabilityBase))
    end
end

@static if VERSION >= v"1.10"
    # JET v0.9.0 (earliest supported version) requires Julia v1.10
    Pkg.add("JET")
    import JET

    @testset "JET tests" begin
        # false positives for Base functionality
        JET.test_package(ReachabilityBase; target_modules=(ReachabilityBase,))
    end
end

@testset "Aqua tests" begin
    # Requires is only used in old versions
    @static if VERSION >= v"1.9"
        stale_deps = (ignore=[:Requires],)
    else
        stale_deps = true
    end

    Aqua.test_all(ReachabilityBase; stale_deps=stale_deps)
end

@testset "No boxed closure captures" begin
    if isdefined(Test, :detect_closure_boxes)  # Julia >= v"1.14"
        @test isempty(Test.detect_closure_boxes(ReachabilityBase))
    end
end
