local veces = tonumber(getgenv().Timer) or 0

if veces > 0 then
    for i = 1, veces do
        local args = {
            [1] = "Break"
        }

        game:GetService("ReplicatedStorage").ActivateGear:FireServer(unpack(args))
        task.wait() -- pequeño delay para evitar spam excesivo
    end

    -- Resetear modo después de ejecutar
    getgenv().Modo = 0
else
    warn("Timer inválido")
end
