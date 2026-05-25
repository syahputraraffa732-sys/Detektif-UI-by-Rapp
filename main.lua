-- SCRIPT DETEKTIF UI (JALANKAN DI EXECUTOR WAVE)
local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

print("--- MEMULAI PEMINDAIAN UI ADOPT ME ---")
for _, v in pairs(playerGui:GetDescendants()) do
    -- Kita cari elemen teks yang mengandung kata trade
    if v:IsA("TextLabel") and v.Visible and v.Text:lower():find("trade") then
        print("KETEMU TEKS: " .. v.Text)
        print("Nama Objek Teks: " .. v.Name)
        print("Nama Induk (Parent): " .. v.Parent.Name)
        if v.Parent.Parent then
            print("Nama Kakek Induk (Grandparent): " .. v.Parent.Parent.Name)
        end
        print("-----------------------------------")
    end
    
    -- Kita cari tombol aktif yang warnanya hijau khas Adopt Me
    if (v:IsA("TextButton") or v:IsA("ImageButton")) and v.Visible then
        local warna = v.BackgroundColor3
        if warna.G > 0.5 and warna.R < 0.5 then
            print("KETEMU TOMBOL HIJAU POCO!")
            print("Nama Tombol: " .. v.Name)
            print("Teks di Tombol (jika ada): " .. (v:SetAttribute("Text") or "Tidak ada teks"))
            print("Parent Tombol: " .. v.Parent.Name)
            print("-----------------------------------")
        end
    end
end
print("--- PEMINDAIAN SELESAI ---")
