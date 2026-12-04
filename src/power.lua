local __export__ = {}


function __export__.amarrar_nota(note, limit)
    limit = limit or 20

    if #note > limit then
        return string.sub(note, 0, limit) .. "..."
    end

    return note

end


return __export__