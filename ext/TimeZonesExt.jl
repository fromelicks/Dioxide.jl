module TimeZonesExt

import HTTP
import TimeZones: ZonedDateTime, ISOZonedDateTimeFormat
import Dioxide.Core.Types: Nullable
import Dioxide.Core.Util: parseparam
import Dioxide.Core.AutoDoc: is_custom_struct, gettype, getformat

export parseparam, is_custom_struct, gettype, getformat

####################################
# Util parsing overloads           #
####################################

function parseparam(::Type{T}, str::String; escape=true) where {T <: ZonedDateTime}
    return parse(T, escape ? HTTP.unescapeuri(str) : str)
end

####################################
# AutoDoc Overloads                #
####################################

is_custom_struct(::Type{ZonedDateTime}) :: Bool = false
gettype(::Type{ZonedDateTime}) :: String = "string"
getformat(::Type{ZonedDateTime}) :: Nullable{String} = "date-time"

end
