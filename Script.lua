local Key = "Lm Admin Ofc"

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Lm Hub Admin",
    LoadingTitle = "Lm Hub Admin",
    LoadingSubtitle = "by LM",
    ConfigurationSaving = {
        Enabled = false
    },
    KeySystem = true,
    KeySettings = {
        Title = "Lm Hub Admin",
        Subtitle = "Digite a Key",
        Note = "",
        FileName = "LMADMINKEY",
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {Key}
    }
})

local Tab = Window:CreateTab("Comandos", 4483362458)

Tab:CreateInput({
    Name = "Nome do Jogador",
    PlaceholderText = "Digite o nome ex: lm_07",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        _G.TargetPlayer = Text
    end
})

Tab:CreateButton({
    Name = "Kick",
    Callback = function()
        local plr = game.Players:FindFirstChild(_G.TargetPlayer)
        if plr and plr.Character then
            plr.Character.Parent = nil
        end
    end
})

Tab:CreateButton({
    Name = "Ice",
    Callback = function()
        local plr = game.Players:FindFirstChild(_G.TargetPlayer)
        if plr and plr.Character then
            for _,v in pairs(plr.Character:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.Anchored = true
                end
            end
        end
    end
})

Tab:CreateButton({
    Name = "Jail",
    Callback = function()
        print("Função visual local.")
    end
})

Tab:CreateButton({
    Name = "Restaurar vítima",
    Callback = function()
        print("Restaurar visual.")
    end
})

Tab:CreateButton({
    Name = "Fechar admin",
    Callback = function()
        game.Players.LocalPlayer:Kick("Você foi suspenso do script por 7 dias\nMotivo: Função proibida")
    end
})
