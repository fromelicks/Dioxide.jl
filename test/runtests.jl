using Test

include("Constants.jl")
include("TestUtils.jl")

using .Constants
using .TestUtils

@testset "Dioxide tests" begin
    @testset "Extensions" begin
        include("extensions/TimeZoneTests.jl")
        include("extensions/TemplatingTests.jl")
        include("extensions/protobuf/ProtobufTests.jl")
        include("extensions/CairoMakieTests.jl")
        include("extensions/WGLMakieTests.jl")
        include("extensions/BonitoTests.jl")
    end

    @testset "Special Handlers" begin
        include("SSETests.jl")
        include("WebSocketTests.jl")
        include("StreamingTests.jl")
        include("HandlerTests.jl")
    end

    @testset "Core" begin
        include("UtilTests.jl")
        include("TestReexports.jl")
        include("PrecompilationTests.jl")
        include("AutoDocTests.jl")
        include("ExtractorTests.jl")
        include("ReflectionTests.jl")
        include("MetricsTests.jl")
        include("RoutingFunctionsTests.jl")
        include("RenderTests.jl")
        include("BodyParserTests.jl")
        include("CronTests.jl")
        include("OxidizeTest.jl")
        include("MultiInstanceTests.jl")
        include("ParallelTests.jl")
        include("TaskManagementTests.jl")
        include("CronManagementTests.jl")
        include("MiddlewareTests.jl")
        include("AppContextTests.jl")
        include("PathPrefixUrlTests.jl")
        include("OriginalTests.jl")
        include("ReviseTest.jl")
    end

    @testset "Scenarios" begin
        include("./scenarios/ThunderingHerdTest.jl")
    end

    @testset "Prebuilt Middleware" begin
        include("middleware/ExtractIPTests.jl")
        include("middleware/RateLimiterTests.jl")
        include("middleware/RateLimiterLRUTests.jl")
        include("middleware/AuthMiddlewareTests.jl")
        include("middleware/CORSMiddlewareTests.jl")
        include("middleware/LifecycleMiddlewareTests.jl")
    end
end
