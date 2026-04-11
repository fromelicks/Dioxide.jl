module Serializer

using JSON3
using StructTypes

export serialize, deserialize, JSONObject

"""Generic parsed-JSON type. Change this alias when swapping backends."""
const JSONObject = JSON3.Object

"""Serialize any Julia value to a JSON string."""
serialize(obj)::String = JSON3.write(obj)

"""Deserialize a JSON string, byte vector, or IO stream to a generic JSON object."""
deserialize(input)::JSONObject = JSON3.read(input)

"""
Deserialize a JSON string, byte vector, or IO stream into a concrete struct of type `T`.

`T` must have a `StructTypes.StructType` annotation, e.g.:
    StructTypes.StructType(::Type{MyStruct}) = StructTypes.Struct()
"""
deserialize(input, ::Type{T}) where {T} = JSON3.read(input, T)

end
