
using HTTP

export text, binary, json, formdata

### Helper functions used to parse the body of a HTTP.Request object

"""
    text(request::HTTP.Request)

Read the body of a HTTP.Request as a String
"""
function text(req::HTTP.Request) :: String
    body = IOBuffer(HTTP.payload(req))
    return eof(body) ? nothing : read(seekstart(body), String)
end


"""
    formdata(request::HTTP.Request)

Read the html form data from the body of a HTTP.Request
"""
function formdata(req::HTTP.Request) :: Dict
    return HTTP.queryparams(text(req))
end


"""
    binary(request::HTTP.Request)

Read the body of a HTTP.Request as a Vector{UInt8}
"""
function binary(req::HTTP.Request) :: Vector{UInt8}
    body = IOBuffer(HTTP.payload(req))
    return eof(body) ? nothing : readavailable(body)
end


"""
    json(request::HTTP.Request)

Read the body of a HTTP.Request as a generic JSON object.
"""
function json(req::HTTP.Request)
    body = IOBuffer(HTTP.payload(req))
    return eof(body) ? nothing : deserialize(body)
end

"""
    json(request::HTTP.Request, class_type)

Read the body of a HTTP.Request as JSON and deserialize it into a custom struct.
"""
function json(req::HTTP.Request, class_type::Type{T}) :: T where {T}
    body = IOBuffer(HTTP.payload(req))
    return eof(body) ? nothing : deserialize(body, class_type)
end


### Helper functions used to parse the body of an HTTP.Response object


"""
    text(response::HTTP.Response)

Read the body of a HTTP.Response as a String
"""
function text(response::HTTP.Response) :: String
    return String(response.body)
end

"""
    formdata(request::HTTP.Response)

Read the html form data from the body of a HTTP.Response
"""
function formdata(response::HTTP.Response) :: Dict
    return HTTP.queryparams(text(response))
end


"""
    json(response::HTTP.Response)

Read the body of a HTTP.Response as a generic JSON object.
"""
function json(response::HTTP.Response) :: JSONObject
    return deserialize(response.body)
end


"""
    json(response::HTTP.Response, class_type)

Read the body of a HTTP.Response as JSON and deserialize it into a custom struct.
"""
function json(response::HTTP.Response, class_type::Type{T}) :: T where {T}
    return deserialize(response.body, class_type)
end


