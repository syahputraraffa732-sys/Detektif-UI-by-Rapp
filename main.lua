-- SCRIPT DETEKTIF AUDIO ADOPT ME BY RAPP
print("--- MEMULAI PEMINDAIAN AUDIO ---")

-- Fungsi untuk memantau suara yang berbunyi
local function pantauSuara(lokasi, namaLokasi)
    for _, sound in pairs(lokasi:GetDescendants()) do
        if sound:IsA("Sound") then
            sound:GetPropertyChangedSignal("IsPlaying"):Connect(function()
                if sound.IsPlaying then
                    print("🎵 SUARA TERDETEKSI BERMAIN!")
                    print("Nama Audio: " .. sound.Name)
                    print("ID Sound (AssetID): " .. sound.SoundId)
                    print("Jalur (Path): game." .. namaLokasi .. " -> " .. sound:GetFullName())
                    print("-----------------------------------")
                end
            end)
        end
    end
end

-- Pindai di tempat-tempat potensial
pcall(function() pantauSuara(game:GetService("SoundService"), "SoundService") end)
pcall(function() pantauSuara(game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"), "Players.LocalPlayer.PlayerGui") end)
pcall(function() pantauSuara(workspace, "workspace") end)

print("--- PEMINDAIAN AKTIF! SILAKAN KIRIM TRADE ---")
