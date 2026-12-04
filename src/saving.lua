local __export__ = {}
local _arquivo_ = io.open("Notas.txt", "a+")

---@param nota string Sua nota
---@param separador string Sua nota
function __export__.escrever(nota, separador)
    separador = separador or "\n"
    local ok, err = _arquivo_:write(nota .. separador)
    
    if ok and not err then return ok end

end

return __export__