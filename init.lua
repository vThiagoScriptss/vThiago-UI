
local vThiago = {}

vThiago.Name = "vThiago UI"
vThiago.Version = "1.0.0"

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

local function CreateCorner(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 7)
    corner.Parent = object
    return corner
end

local function CreateLayout(parent, padding)
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, padding or 5)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = parent
    return layout
end

function vThiago:CreateWindow(options)
    options = options or {}

    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")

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
    Main.ClipsDescendants = true
    Main.Parent = Screen
    CreateCorner(Main, 12)

    local Header = Instance.new("TextLabel")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 45)
    Header.BackgroundTransparency = 1
    Header.Text = options.Title or "vThiago UI"
    Header.TextColor3 = Theme.Text
    Header.TextSize = 18
    Header.Font = Enum.Font.GothamBold
    Header.Parent = Main

    local Sidebar = Instance.new("Frame")
    Sidebar.Name = "Sidebar"
    Sidebar.Position = UDim2.fromOffset(10, 55)
    Sidebar.Size = UDim2.new(0, 145, 1, -65)
    Sidebar.BackgroundColor3 = Theme.Secondary
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = Main
    CreateCorner(Sidebar, 8)

    local SidebarPadding = Instance.new("UIPadding")
    SidebarPadding.PaddingTop = UDim.new(0, 5)
    SidebarPadding.PaddingLeft = UDim.new(0, 4)
    SidebarPadding.PaddingRight = UDim.new(0, 4)
    SidebarPadding.Parent = Sidebar

    CreateLayout(Sidebar, 5)

    local Content = Instance.new("Frame")
    Content.Name = "Content"
    Content.Position = UDim2.fromOffset(165, 55)
    Content.Size = UDim2.new(1, -175, 1, -65)
    Content.BackgroundTransparency = 1
    Content.Parent = Main

    local Window = {
        Main = Main,
        Screen = Screen,
        Theme = Theme
    }

    function Window:Destroy()
        Screen:Destroy()
    end

    function Window:CreateTab(name)
        name = name or "Tab"

        local Button = Instance.new("TextButton")
        Button.Name = name .. "Tab"
        Button.Size = UDim2.new(1, -8, 0, 35)
        Button.BackgroundColor3 = Theme.Background
        Button.Text = "›  " .. name
        Button.TextColor3 = Theme.Text
        Button.TextSize = 13
        Button.Font = Enum.Font.Gotham
        Button.Parent = Sidebar
        CreateCorner(Button, 6)

        local Page = Instance.new("ScrollingFrame")
        Page.Name = name .. "Page"
        Page.Size = UDim2.fromScale(1, 1)
        Page.BackgroundTransparency = 1
        Page.BorderSizePixel = 0
        Page.ScrollBarThickness = 3
        Page.CanvasSize = UDim2.new()
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Page.Visible = false
        Page.Parent = Content

        local PagePadding = Instance.new("UIPadding")
        PagePadding.PaddingRight = UDim.new(0, 5)
        PagePadding.PaddingTop = UDim.new(0, 3)
        PagePadding.Parent = Page

        CreateLayout(Page, 7)

        Button.MouseButton1Click:Connect(function()
            for _, child in ipairs(Content:GetChildren()) do
                if child:IsA("ScrollingFrame") then
                    child.Visible = false
                end
            end

            Page.Visible = true
        end)

        local Tab = {}

        function Tab:CreateButton(data)
            data = data or {}

            local B = Instance.new("TextButton")
            B.Name = "Button"
            B.Size = UDim2.new(1, -5, 0, 38)
            B.BackgroundColor3 = Theme.Secondary
            B.Text = data.Name or "Button"
            B.TextColor3 = Theme.Text
            B.Font = Enum.Font.Gotham
            B.TextSize = 13
            B.Parent = Page
            CreateCorner(B, 7)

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
            T.Size = UDim2.new(1, -5, 0, 38)
            T.BackgroundColor3 = Theme.Secondary
            T.TextColor3 = Theme.Text
            T.Font = Enum.Font.Gotham
            T.TextSize = 13
            T.Parent = Page
            CreateCorner(T, 7)

            local function Update()
                T.Text = (State and "●  " or "○  ")
                    .. (data.Name or "Toggle")
            end

            local function Set(value)
                State = value == true
                Update()
                if data.Callback then
                    data.Callback(State)
                end
            end

            Update()

            T.MouseButton1Click:Connect(function()
                Set(not State)
            end)

            return {
                Get = function()
                    return State
                end,

                Set = Set,
                Instance = T
            }
        end

        function Tab:CreateSection(data)
            data = data or {}

            local Name = data.Name or "Categoría"

            local Section = Instance.new("Frame")
            Section.Name = Name
            Section.Size = UDim2.new(1, -5, 0, 35)
            Section.AutomaticSize = Enum.AutomaticSize.Y
            Section.BackgroundTransparency = 1
            Section.Parent = Page

            CreateLayout(Section, 5)

            local HeaderButton = Instance.new("TextButton")
            HeaderButton.Name = "SectionHeader"
            HeaderButton.Size = UDim2.new(1, 0, 0, 35)
            HeaderButton.BackgroundColor3 = Theme.Secondary
            HeaderButton.Text = "›    " .. Name
            HeaderButton.TextColor3 = Theme.Text
            HeaderButton.TextSize = 13
            HeaderButton.Font = Enum.Font.GothamBold
            HeaderButton.TextXAlignment = Enum.TextXAlignment.Left
            HeaderButton.Parent = Section
            CreateCorner(HeaderButton, 7)

            local Body = Instance.new("Frame")
            Body.Name = "SectionBody"
            Body.Size = UDim2.new(1, 0, 0, 0)
            Body.AutomaticSize = Enum.AutomaticSize.Y
            Body.BackgroundTransparency = 1
            Body.Visible = false
            Body.Parent = Section

            CreateLayout(Body, 5)

            local BodyPadding = Instance.new("UIPadding")
            BodyPadding.PaddingLeft = UDim.new(0, 5)
            BodyPadding.PaddingRight = UDim.new(0, 2)
            BodyPadding.Parent = Body

            local Open = false

            HeaderButton.MouseButton1Click:Connect(function()
                Open = not Open
                Body.Visible = Open

                HeaderButton.Text =
                    (Open and "⌄    " or "›    ") .. Name
            end)

            local Category = {}

            function Category:CreateButton(options)
                options = options or {}

                local B = Instance.new("TextButton")
                B.Size = UDim2.new(1, -5, 0, 35)
                B.BackgroundColor3 = Theme.Secondary
                B.Text = options.Name or "Button"
                B.TextColor3 = Theme.Text
                B.TextSize = 12
                B.Font = Enum.Font.Gotham
                B.Parent = Body
                CreateCorner(B, 6)

                B.MouseButton1Click:Connect(function()
                    if options.Callback then
                        options.Callback()
                    end
                end)

                return B
            end

            function Category:CreateToggle(options)
                options = options or {}

                local State = options.Default or false

                local T = Instance.new("TextButton")
                T.Size = UDim2.new(1, -5, 0, 35)
                T.BackgroundColor3 = Theme.Secondary
                T.TextColor3 = Theme.Text
                T.TextSize = 12
                T.Font = Enum.Font.Gotham
                T.Parent = Body
                CreateCorner(T, 6)

                local function Update()
                    T.Text = (State and "●  " or "○  ")
                        .. (options.Name or "Toggle")
                end

                local function Set(value)
                    State = value == true
                    Update()

                    if options.Callback then
                        options.Callback(State)
                    end
                end

                Update()

                T.MouseButton1Click:Connect(function()
                    Set(not State)
                end)

                return {
                    Get = function()
                        return State
                    end,

                    Set = Set,
                    Instance = T
                }
            end

            function Category:CreateSlider(options)
                options = options or {}

                local Min = options.Min or 0
                local Max = options.Max or 100

                assert(Max > Min, "Slider Max must be greater than Min")

                local Value = math.clamp(
                    options.Default or Min,
                    Min,
                    Max
                )

                local Callback = options.Callback
                    or function() end

                local Slider = Instance.new("Frame")
                Slider.Name = "Slider"
                Slider.Size = UDim2.new(1, -5, 0, 55)
                Slider.BackgroundTransparency = 1
                Slider.Parent = Body

                local Title = Instance.new("TextLabel")
                Title.Size = UDim2.new(0.7, 0, 0, 22)
                Title.BackgroundTransparency = 1
                Title.Text = options.Name or "Slider"
                Title.TextColor3 = Theme.Text
                Title.TextSize = 12
                Title.Font = Enum.Font.Gotham
                Title.TextXAlignment = Enum.TextXAlignment.Left
                Title.Parent = Slider

                local ValueLabel = Instance.new("TextLabel")
                ValueLabel.Position = UDim2.new(0.7, 0, 0, 0)
                ValueLabel.Size = UDim2.new(0.3, 0, 0, 22)
                ValueLabel.BackgroundTransparency = 1
                ValueLabel.Text = tostring(Value)
                ValueLabel.TextColor3 = Theme.Accent
                ValueLabel.TextSize = 12
                ValueLabel.Font = Enum.Font.GothamBold
                ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
                ValueLabel.Parent = Slider

                local Bar = Instance.new("TextButton")
                Bar.Position = UDim2.new(0, 0, 0, 32)
                Bar.Size = UDim2.new(1, 0, 0, 7)
                Bar.BackgroundColor3 = Theme.Secondary
                Bar.Text = ""
                Bar.AutoButtonColor = false
                Bar.Parent = Slider
                CreateCorner(Bar, 5)

                local Fill = Instance.new("Frame")
                Fill.Size = UDim2.new(
                    (Value - Min) / (Max - Min), 0, 1, 0
                )
                Fill.BackgroundColor3 = Theme.Accent
                Fill.Parent = Bar
                CreateCorner(Fill, 5)

                local Dragging = false

                local function SetValue(newValue)
                    Value = math.clamp(
                        math.floor(newValue + 0.5),
                        Min,
                        Max
                    )

                    local Percent = (Value - Min) / (Max - Min)

                    Fill.Size = UDim2.new(Percent, 0, 1, 0)
                    ValueLabel.Text = tostring(Value)

                    Callback(Value)
                end

                local function Update(input)
                    local Percent = math.clamp(
                        (input.Position.X - Bar.AbsolutePosition.X)
                            / Bar.AbsoluteSize.X,
                        0,
                        1
                    )

                    SetValue(Min + (Max - Min) * Percent)
                end

                Bar.InputBegan:Connect(function(input)
                    if input.UserInputType
                        == Enum.UserInputType.MouseButton1
                        or input.UserInputType
                        == Enum.UserInputType.Touch then

                        Dragging = true
                        Update(input)
                    end
                end)

                UserInputService.InputChanged:Connect(function(input)
                    if Dragging and (
                        input.UserInputType
                            == Enum.UserInputType.MouseMovement
                        or input.UserInputType
                            == Enum.UserInputType.Touch
                    ) then
                        Update(input)
                    end
                end)

                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType
                        == Enum.UserInputType.MouseButton1
                        or input.UserInputType
                        == Enum.UserInputType.Touch then

                        Dragging = false
                    end
                end)

                return {
                    Get = function()
                        return Value
                    end,

                    Set = function(_, newValue)
                        SetValue(newValue)
                    end,

                    Instance = Slider
                }
            end

            return Category
        end

        return Tab
    end

    TweenService:Create(
        Main,
        TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        {
            Size = UDim2.fromOffset(500, 350)
        }
    ):Play()

    return Window
end

return vThiago
