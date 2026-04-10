module TestReexports
using Test
import HTTP
import Dioxide

@testset "Testing HTTP Reexports" begin
    @test Dioxide.Request        == HTTP.Request
    @test Dioxide.Response       == HTTP.Response
    @test Dioxide.Stream         == HTTP.Stream
    @test Dioxide.WebSocket      == HTTP.WebSocket
    @test Dioxide.queryparams    == HTTP.queryparams
end

end
