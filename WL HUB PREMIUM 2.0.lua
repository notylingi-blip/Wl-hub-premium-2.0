-- [[ WL HUB V21: RADIUS SIDE-BY-SIDE ]] --
-- (Gue kasih bagian UI-nya aja biar lu gampang update-nya)

local function CreateGrabRow()
    local Frame = Instance.new("Frame", Scroll)
    Frame.Size = UDim2.new(0.95, 0, 0, 50)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

    -- Label Judul
    local Lbl = Instance.new("TextLabel", Frame)
    Lbl.Text = "  AUTO GRAB"; Lbl.Size = UDim2.new(0.4, 0, 1, 0)
    Lbl.TextColor3 = Color3.fromRGB(255, 255, 255); Lbl.Font = Enum.Font.GothamBold
    Lbl.TextXAlignment = Enum.TextXAlignment.Left; Lbl.BackgroundTransparency = 1

    -- INPUT RADIUS (DI SAMPING)
    local RadBox = Instance.new("TextBox", Frame)
    RadBox.Size = UDim2.new(0, 60, 0, 25); RadBox.Position = UDim2.new(0.5, 0, 0.5, -12.5)
    RadBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50); RadBox.Text = "50"
    RadBox.TextColor3 = Color3.fromRGB(255, 0, 127); RadBox.Font = Enum.Font.GothamBold
    Instance.new("UICorner", RadBox).CornerRadius = UDim.new(0, 5)
    
    RadBox.FocusLost:Connect(function() 
        _G.GrabRadius = tonumber(RadBox.Text) or 50 
    end)

    -- TOGGLE (DI UJUNG)
    local Toggle = Instance.new("TextButton", Frame)
    Toggle.Size = UDim2.new(0, 40, 0, 20); Toggle.Position = UDim2.new(1, -50, 0.5, -10)
    Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 60); Toggle.Text = ""
    Instance.new("UICorner", Toggle).CornerRadius = UDim.new(1, 0)
    
    local Circle = Instance.new("Frame", Toggle)
    Circle.Size = UDim2.new(0, 16, 0, 16); Circle.Position = UDim2.new(0, 2, 0.5, -8)
    Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

    Toggle.MouseButton1Click:Connect(function()
        _G.AutoGrab = not _G.AutoGrab
        Circle:TweenPosition(_G.AutoGrab and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8), "Out", "Quad", 0.2)
        Toggle.BackgroundColor3 = _G.AutoGrab and Color3.fromRGB(255, 0, 127) or Color3.fromRGB(50, 50, 60)
        RadiusPart.Transparency = _G.AutoGrab and 0.5 or 1
    end)
end

CreateGrabRow()
