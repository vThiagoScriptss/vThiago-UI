
local vThiago = {}

vThiago.Version = "1.0.0"
vThiago.Name = "vThiago UI"

vThiago.Themes = {
    Dark = {
        Background = Color3.fromRGB(20, 20, 25),
        Secondary = Color3.fromRGB(30, 30, 38),
        Accent = Color3.fromRGB(145, 90, 255),
        Text = Color3.fromRGB(255, 255, 255)
    },

    Purple = {
        Background = Color3.fromRGB(22, 15, 35),
        Secondary = Color3.fromRGB(38, 25, 55),
        Accent = Color3.fromRGB(170, 90, 255),
        Text = Color3.fromRGB(255, 255, 255)
    }
}

function vThiago:CreateWindow(options)
    options = options or {}

    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")

    local Player = Players.LocalPlayer
    local Theme = self.Themes[options.Theme or "Dark"]

    assert(Theme, "Theme not found")

    local Screen = Instance.new("ScreenGui")
    Screen.Name = "vThiagoUI"
    Screen.ResetOnSpawn = false
    Screen.Parent = Player:WaitForChild("PlayerGui")

    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Size = UDim2.fromOffset(0, 0)
    Main.Position = UDim2.new(0.5, -250, 0.5, -175)
    Main.BackgroundColor3 = Theme.Background
    Main.BorderSizePixel = 0
    Main.Parent = Screen

    Instance.new("UICorner", Main).CornerRadius =
        UDim.new(0, 12)

    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1, 0, 0, 45)
    Header.BackgroundTransparency = 1
    Header.Text = options.Title or "vThiago UI"
    Header.TextColor3 = Theme.Text
    Header.TextSize = 18
    Header.Font = Enum.Font.GothamBold
    Header.Parent = Main

    local Sidebar = Instance.new("Frame")
    Sidebar.Position = UDim2.fromOffset(10, 55)
    Sidebar.Size = UDim2.new(0, 145, 1, -65)
    Sidebar.BackgroundColor3 = Theme.Secondary
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = Main

    Instance.new("UICorner", Sidebar).CornerRadius =
        UDim.new(0, 8)

    local List = Instance.new("UIListLayout")
    List.Padding = UDim.new(0, 5)
    List.Parent = Sidebar

    local Content = Instance.new("Frame")
    Content.Position = UDim2.fromOffset(165, 55)
    Content.Size = UDim2.new(1, -175, 1, -65)
    Content.BackgroundTransparency = 1
    Content.Parent = Main

    local Window = {
        Main = Main,
        Screen = Screen,
        Theme = Theme
    }

    function Window:CreateTab(name)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, -8, 0, 35)
        Button.BackgroundColor3 = Theme.Background
        Button.Text = "›  " .. name
        Button.TextColor3 = Theme.Text
        Button.TextSize = 13
        Button.Font = Enum.Font.Gotham
        Button.Parent = Sidebar

        Instance.new("UICorner", Button).CornerRadius =
            UDim.new(0, 6)

        local Page = Instance.new("ScrollingFrame")
        Page.Size = UDim2.fromScale(1, 1)
        Page.BackgroundTransparency = 1
        Page.BorderSizePixel = 0
        Page.ScrollBarThickness = 3
        Page.CanvasSize = UDim2.new()
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Page.Visible = false
        Page.Parent = Content

        local Items = Instance.new("UIListLayout")
        Items.Padding = UDim.new(0, 7)
        Items.Parent = Page

        Button.MouseButton1Click:Connect(function()
            for _, v in ipairs(Content:GetChildren()) do
                if v:IsA("ScrollingFrame") then
                    v.Visible = false
                end
            end

            Page.Visible = true
        end)

        local Tab = {}

        function Tab:CreateButton(data)
            data = data or {}

            local B = Instance.new("TextButton")
            B.Size = UDim2.new(1, -8, 0, 38)
            B.BackgroundColor3 = Theme.Secondary
            B.Text = data.Name or "Button"
            B.TextColor3 = Theme.Text
            B.Font = Enum.Font.Gotham
            B.TextSize = 13
            B.Parent = Page

            Instance.new("UICorner", B).CornerRadius =
                UDim.new(0, 7)

            B.MouseButton1Click:Connect(function()
                if data.Callback then
                    data.Callback()
                end
            end)

            return B
        end

        function Tab:CreateToggle(data)
            data = data or {}

            local State = data.Default or false

            local T = Instance.new("TextButton")
            T.Size = UDim2.new(1, -8, 0, 38)
            T.BackgroundColor3 = Theme.Secondary
            T.TextColor3 = Theme.Text
            T.Font = Enum.Font.Gotham
            T.TextSize = 13
            T.Parent = Page

            local function Update()
                T.Text = (State and "● " or "○ ")
                    .. (data.Name or "Toggle")
            end

            Update()

            T.MouseButton1Click:Connect(function()
                State = not State
                Update()

                if data.Callback then
                    data.Callback(State)
                end
            end)

            return T
        end

function Tab:CreateSection(data)
    data = data or {}

    local Name = data.Name or "Categoría"

    local Section = Instance.new("Frame")
    Section.Name = Name
    Section.Size = UDim2.new(1, -8, 0, 35)
    Section.AutomaticSize = Enum.AutomaticSize.Y
    Section.BackgroundTransparency = 1
    Section.Parent = Page

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 5)
    Layout.Parent = Section

    local Header = Instance.new("TextButton")
    Header.Size = UDim2.new(1, 0, 0, 35)
    Header.BackgroundColor3 = Theme.Secondary
    Header.Text = "›    " .. Name
    Header.TextColor3 = Theme.Text
    Header.TextSize = 13
    Header.Font = Enum.Font.GothamBold
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.Parent = Section

    Instance.new("UICorner", Header).CornerRadius =
        UDim.new(0, 7)

    local Body = Instance.new("Frame")
    Body.Size = UDim2.new(1, 0, 0, 0)
    Body.AutomaticSize = Enum.AutomaticSize.Y
    Body.BackgroundTransparency = 1
    Body.Visible = false
    Body.Parent = Section

    local Items = Instance.new("UIListLayout")
    Items.Padding = UDim.new(0, 5)
    Items.Parent = Body

    local Open = false

    Header.MouseButton1Click:Connect(function()
        Open = not Open
        Body.Visible = Open

        Header.Text = (Open and "⌄    " or "›    ") .. Name
    end)

    local Category = {}

    function Category:CreateButton(options)
        options = options or {}

        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, -5, 0, 35)
        Button.BackgroundColor3 = Theme.Secondary
        Button.Text = options.Name or "Button"
        Button.TextColor3 = Theme.Text
        Button.TextSize = 12
        Button.Font = Enum.Font.Gotham
        Button.Parent = Body

        Instance.new("UICorner", Button).CornerRadius =
            UDim.new(0, 6)

        Button.MouseButton1Click:Connect(function()
            if options.Callback then
                options.Callback()
            end
        end)

        return Button
    end
function Category:CreateToggle(options)
    options = options or {}

    local State = options.Default or false

    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.new(1, -5, 0, 35)
    Toggle.BackgroundColor3 = Theme.Secondary
    Toggle.TextColor3 = Theme.Text
    Toggle.TextSize = 12
    Toggle.Font = Enum.Font.Gotham
    Toggle.Parent = Body

    Instance.new("UICorner", Toggle).CornerRadius =
        UDim.new(0, 6)

    local function Update()
        Toggle.Text = (State and "●  " or "○  ")
            .. (options.Name or "Toggle")
    end

    Update()

    Toggle.MouseButton1Click:Connect(function()
        State = not State
        Update()

        if options.Callback then
            options.Callback(State)
        end
    end)

    return {
        Get = function()
            return State
        end,

        Set = function(_, value)
            State = value
            Update()
        end
    }
            end
    return Category
        end
        
        return Tab
    end

    TweenService:Create(
        Main,
        TweenInfo.new(0.4, Enum.EasingStyle.Quint),
        {Size = UDim2.fromOffset(500, 350)}
    ):Play()

    return Window
end

return vThiago
