local power = require("src.power")
local saving = require("src.saving")
local PROMPT = "O que gostaria de adicionar? (%d/%d)"
local QUANTIDADE_DE_NOTAS = 3
local notas = {}

--[[
adicionar notas --> dentro de um bloco do...end pois
pode se tornar encapsulamento mais tarde se o projeto crescer ]]
do
    local imprimir_no_final = {}
    local notas_escritas = 0

    for i = 1, QUANTIDADE_DE_NOTAS do
        print(string.format(PROMPT, i, QUANTIDADE_DE_NOTAS))

        local usr = io.read()

        if usr ~= "" then
            table.insert(notas, usr)
            saving.escrever(usr, "\n")
            notas_escritas = notas_escritas + 1
            table.insert(
                imprimir_no_final,
                string.format("%d | %s", notas_escritas, power.amarrar_nota(usr))
            )
        end
    end

    print(table.concat(imprimir_no_final, "\n"))
end
