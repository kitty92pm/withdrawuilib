local UILib = {}
UILib.__index = UILib

local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- THEME
local Theme = {
    Accent = Color3.fromRGB(170,120,255),
    Background = Color3.fromRGB(20,20,20),
    Secondary = Color3.fromRGB(30,30,30),
    Text = Color3.fromRGB(255,255,255)
}

-- CREATE WINDOW
function UILib:CreateWindow(title)
    local gui = Instance.new("ScreenGui", game.CoreGui)
    gui.Name = "KittenUI"
    gui.ResetOnSpawn = false

    local main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, 520, 0, 420)
    main.Position = UDim2.new(0.5, -260, 0.5, -210)
    main.BackgroundColor3 = Theme.Background
    main.BorderSizePixel = 0
    main.Active = true
    main.Draggable = true

    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

    -- TITLE BAR
    local top = Instance.new("Frame", main)
    top.Size = UDim2.new(1, 0, 0, 40)
    top.BackgroundColor3 = Theme.Secondary
    Instance.new("UICorner", top).CornerRadius = UDim.new(0, 10)

    local titleLabel = Instance.new("TextLabel", top)
    titleLabel.Size = UDim2.new(1, 0, 1, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 16
    titleLabel.TextColor3 = Theme.Text

    -- TAB HOLDER
    local tabs = Instance.new("Frame", main)
    tabs.Size = UDim2.new(0, 120, 1, -40)
    tabs.Position = UDim2.new(0, 0, 0, 40)
    tabs.BackgroundColor3 = Theme.Secondary

    local tabLayout = Instance.new("UIListLayout", tabs)
    tabLayout.Padding = UDim.new(0, 5)

    -- CONTENT
    local container = Instance.new("Frame", main)
    container.Size = UDim2.new(1, -120, 1, -40)
    container.Position = UDim2.new(0, 120, 0, 40)
    container.BackgroundTransparency = 1

    local window = {}

    function window:CreateTab(name)
        local tabButton = Instance.new("TextButton", tabs)
        tabButton.Size = UDim2.new(1, -10, 0, 35)
        tabButton.Text = name
        tabButton.Font = Enum.Font.Gotham
        tabButton.TextSize = 14
        tabButton.BackgroundColor3 = Theme.Background
        tabButton.TextColor3 = Theme.Text

        Instance.new("UICorner", tabButton).CornerRadius = UDim.new(0, 8)

        local tabFrame = Instance.new("ScrollingFrame", container)
        tabFrame.Size = UDim2.new(1, 0, 1, 0)
        tabFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        tabFrame.Visible = false
        tabFrame.BackgroundTransparency = 1
        tabFrame.ScrollBarThickness = 3

        local layout = Instance.new("UIListLayout", tabFrame)
        layout.Padding = UDim.new(0, 6)

        tabButton.MouseButton1Click:Connect(function()
            for _, v in pairs(container:GetChildren()) do
                v.Visible = false
            end
            tabFrame.Visible = true
        end)

        local tab = {}

        function tab:Button(text, callback)
            local btn = Instance.new("TextButton", tabFrame)
            btn.Size = UDim2.new(1, -10, 0, 35)
            btn.Text = text
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 14
            btn.BackgroundColor3 = Theme.Secondary
            btn.TextColor3 = Theme.Text

            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

            btn.MouseButton1Click:Connect(callback)
        end

        function tab:Toggle(text, callback)
            local state = false

            local btn = Instance.new("TextButton", tabFrame)
            btn.Size = UDim2.new(1, -10, 0, 35)
            btn.Text = text .. " : OFF"
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 14
            btn.BackgroundColor3 = Theme.Secondary
            btn.TextColor3 = Theme.Text

            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

            btn.MouseButton1Click:Connect(function()
                state = not state
                btn.Text = text .. " : " .. (state and "ON" or "OFF")
                callback(state)
            end)
        end

        function tab:Slider(text, min, max, callback)
            local value = min

            local frame = Instance.new("Frame", tabFrame)
            frame.Size = UDim2.new(1, -10, 0, 50)
            frame.BackgroundColor3 = Theme.Secondary
            Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

            local label = Instance.new("TextLabel", frame)
            label.Size = UDim2.new(1, 0, 0.5, 0)
            label.BackgroundTransparency = 1
            label.Text = text .. ": " .. value
            label.TextColor3 = Theme.Text
            label.Font = Enum.Font.Gotham

            local slider = Instance.new("Frame", frame)
            slider.Size = UDim2.new(1, -20, 0, 6)
            slider.Position = UDim2.new(0, 10, 0.7, 0)
            slider.BackgroundColor3 = Color3.fromRGB(60,60,60)

            local fill = Instance.new("Frame", slider)
            fill.Size = UDim2.new(0, 0, 1, 0)
            fill.BackgroundColor3 = Theme.Accent

            local dragging = false

            slider.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = true
                end
            end)

            UIS.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)

            UIS.InputChanged:Connect(function(input)
                if dragging then
                    local pos = math.clamp(
                        (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X,
                        0, 1
                    )

                    fill.Size = UDim2.new(pos, 0, 1, 0)
                    value = math.floor(min + (max - min) * pos)

                    label.Text = text .. ": " .. value
                    callback(value)
                end
            end)
        end

        return tab
    end

    return window
end

return UILib
