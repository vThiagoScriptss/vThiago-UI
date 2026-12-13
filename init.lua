local vThiago = {}

vThiago.Name = "vThiago UI"
vThiago.Version = "2.1.0"
vThiago.BackgroundImage = "rbxassetid://137862427360271"

vThiago.Themes = {
    Dark = {
        Background = Color3.fromRGB(13, 13, 18),
        Header = Color3.fromRGB(22, 20, 27),
        Sidebar = Color3.fromRGB(20, 18, 24),
        Card = Color3.fromRGB(29, 26, 34),
        CardHover = Color3.fromRGB(38, 33, 43),
        Accent = Color3.fromRGB(255, 112, 32),
        Text = Color3.fromRGB(245, 242, 248),
        Muted = Color3.fromRGB(155, 148, 162),
        Track = Color3.fromRGB(67, 62, 72),
        Green = Color3.fromRGB(62, 220, 132),
        Red = Color3.fromRGB(198, 60, 35)
    },

    Purple = {
        Background = Color3.fromRGB(14, 12, 21),
        Header = Color3.fromRGB(24, 19, 34),
        Sidebar = Color3.fromRGB(21, 17, 30),
        Card = Color3.fromRGB(34, 27, 46),
        CardHover = Color3.fromRGB(45, 35, 60),
        Accent = Color3.fromRGB(166, 102, 255),
        Text = Color3.fromRGB(248, 245, 255),
        Muted = Color3.fromRGB(165, 153, 184),
        Track = Color3.fromRGB(73, 62, 91),
        Green = Color3.fromRGB(62, 220, 132),
        Red = Color3.fromRGB(198, 60, 65)
    }
}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local function Corner(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = object
    return corner
end

local function Stroke(object, color, transparency, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Transparency = transparency or 0
    stroke.Thickness = thickness or 1
    stroke.Parent = object
    return stroke
end

local function Padding(object, left, right, top, bottom)
    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, left or 0)
    padding.PaddingRight = UDim.new(0, right or 0)
    padding.PaddingTop = UDim.new(0, top or 0)
    padding.PaddingBottom = UDim.new(0, bottom or 0)
    padding.Parent = object
    return padding
end

local function ListLayout(object, gap, direction)
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, gap or 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.FillDirection = direction or Enum.FillDirection.Vertical
    layout.Parent = object
    return layout
end

local function Tween(object, duration, properties)
    local animation = TweenService:Create(
        object,
        TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        properties
    )
    animation:Play()
    return animation
end

local function MakeText(parent, name, text, size, color, font)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.BackgroundTransparency = 1
    label.Text = text or ""
    label.TextSize = size or 13
    label.TextColor3 = color
    label.Font = font or Enum.Font.Gotham
    label.Parent = parent
    return label
end

function vThiago:CreateWindow(options)
    options = options or {}

    local player = Players.LocalPlayer
    assert(player, "vThiago UI must be used by a LocalScript")

    local theme = self.Themes[options.Theme or "Dark"]
    assert(theme, "Theme not found: " .. tostring(options.Theme))

    local screen = Instance.new("ScreenGui")
    screen.Name = "vThiagoUI"
    screen.ResetOnSpawn = false
    screen.IgnoreGuiInset = true
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.Parent = player:WaitForChild("PlayerGui")

    local scale = Instance.new("UIScale")
    scale.Scale = 1
    scale.Parent = screen

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.AnchorPoint = Vector2.new(0.5, 0.5)
    main.Position = UDim2.fromScale(0.5, 0.5)
    main.Size = UDim2.fromOffset(720, 440)
    main.BackgroundColor3 = theme.Background
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Parent = screen
    Corner(main, 17)
    Stroke(main, theme.Accent, 0.72, 1)

    -- Fondo visual personalizado de vThiago.
    local backgroundImage = Instance.new("ImageLabel")
    backgroundImage.Name = "HubBackground"
    backgroundImage.Size = UDim2.fromScale(1, 1)
    backgroundImage.Position = UDim2.fromScale(0, 0)
    backgroundImage.BackgroundTransparency = 1
    backgroundImage.Image = options.BackgroundImage or "rbxassetid://137862427360271"
    backgroundImage.ImageTransparency = options.BackgroundImageTransparency or 0.28
    backgroundImage.ScaleType = Enum.ScaleType.Crop
    backgroundImage.ZIndex = 0
    backgroundImage.Parent = main

    local backgroundShade = Instance.new("Frame")
    backgroundShade.Name = "BackgroundShade"
    backgroundShade.Size = UDim2.fromScale(1, 1)
    backgroundShade.BackgroundColor3 = theme.Background
    backgroundShade.BackgroundTransparency = 0.28
    backgroundShade.BorderSizePixel = 0
    backgroundShade.ZIndex = 0
    backgroundShade.Parent = main

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 58)
    header.BackgroundColor3 = theme.Header
    header.BorderSizePixel = 0
    header.Parent = main

    local logo = Instance.new("Frame")
    logo.Name = "Logo"
    logo.Position = UDim2.fromOffset(17, 10)
    logo.Size = UDim2.fromOffset(38, 38)
    logo.BackgroundColor3 = theme.Accent
    logo.BorderSizePixel = 0
    logo.Parent = header
    Corner(logo, 11)

    local logoText = MakeText(
        logo, "LogoText", options.LogoText or "T",
        18, Color3.new(1, 1, 1), Enum.Font.GothamBlack
    )
    logoText.Size = UDim2.fromScale(1, 1)
    logoText.TextXAlignment = Enum.TextXAlignment.Center
    logoText.TextYAlignment = Enum.TextYAlignment.Center

    local title = MakeText(
        header, "Title", options.Title or "vThiago",
        16, theme.Text, Enum.Font.GothamBold
    )
    title.Position = UDim2.fromOffset(66, 9)
    title.Size = UDim2.new(0, 210, 0, 22)
    title.TextXAlignment = Enum.TextXAlignment.Left

    local version = MakeText(
        header, "Version", "v" .. tostring(options.Version or self.Version),
        10, theme.Accent, Enum.Font.GothamBold
    )
    version.Position = UDim2.fromOffset(67, 31)
    version.Size = UDim2.new(0, 150, 0, 15)
    version.TextXAlignment = Enum.TextXAlignment.Left

    local online = Instance.new("Frame")
    online.Name = "OnlineStatus"
    online.AnchorPoint = Vector2.new(1, 0.5)
    online.Position = UDim2.new(1, -142, 0.5, 0)
    online.Size = UDim2.fromOffset(112, 30)
    online.BackgroundColor3 = theme.Card
    online.BorderSizePixel = 0
    online.Parent = header
    Corner(online, 15)

    local onlineDot = Instance.new("Frame")
    onlineDot.Position = UDim2.fromOffset(12, 11)
    onlineDot.Size = UDim2.fromOffset(8, 8)
    onlineDot.BackgroundColor3 = theme.Green
    onlineDot.BorderSizePixel = 0
    onlineDot.Parent = online
    Corner(onlineDot, 10)

    local onlineText = MakeText(
        online, "StatusText", options.StatusText or "Online",
        11, theme.Text, Enum.Font.Gotham
    )
    onlineText.Position = UDim2.fromOffset(27, 0)
    onlineText.Size = UDim2.new(1, -30, 1, 0)
    onlineText.TextXAlignment = Enum.TextXAlignment.Left

    local minimize = Instance.new("TextButton")
    minimize.Name = "Minimize"
    minimize.AnchorPoint = Vector2.new(1, 0.5)
    minimize.Position = UDim2.new(1, -74, 0.5, 0)
    minimize.Size = UDim2.fromOffset(42, 36)
    minimize.BackgroundColor3 = theme.Card
    minimize.Text = "−"
    minimize.TextColor3 = theme.Text
    minimize.TextSize = 21
    minimize.Font = Enum.Font.GothamBold
    minimize.Parent = header
    Corner(minimize, 10)

    local close = Instance.new("TextButton")
    close.Name = "Close"
    close.AnchorPoint = Vector2.new(1, 0.5)
    close.Position = UDim2.new(1, -16, 0.5, 0)
    close.Size = UDim2.fromOffset(42, 36)
    close.BackgroundColor3 = theme.Red
    close.Text = "×"
    close.TextColor3 = Color3.new(1, 1, 1)
    close.TextSize = 19
    close.Font = Enum.Font.GothamBold
    close.Parent = header
    Corner(close, 10)

    local accentLine = Instance.new("Frame")
    accentLine.Name = "AccentLine"
    accentLine.Position = UDim2.new(0, 0, 0, 58)
    accentLine.Size = UDim2.new(1, 0, 0, 3)
    accentLine.BackgroundColor3 = theme.Accent
    accentLine.BorderSizePixel = 0
    accentLine.Parent = main

    local sidebar = Instance.new("Frame")
    sidebar.Name = "Sidebar"
    sidebar.Position = UDim2.fromOffset(0, 61)
    sidebar.Size = UDim2.new(0, 185, 1, -61)
    sidebar.BackgroundColor3 = theme.Sidebar
    sidebar.BackgroundTransparency = 0.12
    sidebar.BorderSizePixel = 0
    sidebar.Parent = main

    local menuLabel = MakeText(
        sidebar, "MenuLabel", "MENU",
        10, theme.Muted, Enum.Font.GothamBold
    )
    menuLabel.Position = UDim2.fromOffset(18, 15)
    menuLabel.Size = UDim2.new(1, -30, 0, 18)
    menuLabel.TextXAlignment = Enum.TextXAlignment.Left

    local tabList = Instance.new("ScrollingFrame")
    tabList.Name = "TabList"
    tabList.Position = UDim2.fromOffset(10, 42)
    tabList.Size = UDim2.new(1, -20, 1, -52)
    tabList.BackgroundTransparency = 1
    tabList.BorderSizePixel = 0
    tabList.ScrollBarThickness = 2
    tabList.ScrollBarImageColor3 = theme.Accent
    tabList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    tabList.CanvasSize = UDim2.new()
    tabList.Parent = sidebar
    ListLayout(tabList, 7)

    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Position = UDim2.fromOffset(185, 61)
    content.Size = UDim2.new(1, -185, 1, -61)
    content.BackgroundColor3 = theme.Background
    content.BackgroundTransparency = 0.20
    content.BorderSizePixel = 0
    content.Parent = main

    local floating = Instance.new("TextButton")
    floating.Name = "FloatingRestore"
    floating.AnchorPoint = Vector2.new(0, 0)
    floating.Position = UDim2.new(0, 18, 0, 110)
    floating.Size = UDim2.fromOffset(126, 44)
    floating.BackgroundColor3 = theme.Header
    floating.Text = ""
    floating.Visible = false
    floating.Parent = screen
    Corner(floating, 13)
    Stroke(floating, theme.Accent, 0.2, 1.5)

    local floatingLogo = Instance.new("Frame")
    floatingLogo.Position = UDim2.fromOffset(6, 6)
    floatingLogo.Size = UDim2.fromOffset(32, 32)
    floatingLogo.BackgroundColor3 = theme.Accent
    floatingLogo.BorderSizePixel = 0
    floatingLogo.Parent = floating
    Corner(floatingLogo, 9)

    local floatingLetter = MakeText(
        floatingLogo, "Letter", "T",
        16, Color3.new(1, 1, 1), Enum.Font.GothamBlack
    )
    floatingLetter.Size = UDim2.fromScale(1, 1)
    floatingLetter.TextXAlignment = Enum.TextXAlignment.Center
    floatingLetter.TextYAlignment = Enum.TextYAlignment.Center

    local floatingName = MakeText(
        floating, "FloatingName", "vThiago",
        13, theme.Text, Enum.Font.GothamBold
    )
    floatingName.Position = UDim2.fromOffset(45, 0)
    floatingName.Size = UDim2.new(1, -49, 1, 0)
    floatingName.TextXAlignment = Enum.TextXAlignment.Left

    local window = {
        Main = main,
        Screen = screen,
        Theme = theme,
        Tabs = {},
        ActiveTab = nil,
        Minimized = false,
        _connections = {},
        _destroyed = false
    }

    local function Keep(connection)
        table.insert(window._connections, connection)
        return connection
    end

    function window:Destroy()
        if self._destroyed then return end
        self._destroyed = true

        for _, connection in ipairs(self._connections) do
            if connection.Connected then
                connection:Disconnect()
            end
        end

        table.clear(self._connections)
        screen:Destroy()
    end

    function window:Minimize()
        if self.Minimized or self._destroyed then return end
        self.Minimized = true
        main.Visible = false
        floating.Visible = true
        floating.BackgroundTransparency = 1
        Tween(floating, 0.18, {BackgroundTransparency = 0})
    end

    function window:Restore()
        if not self.Minimized or self._destroyed then return end
        self.Minimized = false
        floating.Visible = false
        main.Visible = true
    end

    minimize.MouseButton1Click:Connect(function()
        window:Minimize()
    end)

    floating.MouseButton1Click:Connect(function()
        window:Restore()
    end)

    close.MouseButton1Click:Connect(function()
        window:Destroy()
    end)

    -- Arrastrar la ventana desde la barra superior.
    local dragging = false
    local dragStart
    local startPosition
    local dragInput

    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = main.Position

            local ended
            ended = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if ended then ended:Disconnect() end
                end
            end)
        end
    end)

    header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    Keep(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input == dragInput
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end))

    -- Arrastrar también el botón minimizado.
    local floatingDragging = false
    local floatingStart
    local floatingPosition
    local floatingInput

    floating.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            floatingDragging = true
            floatingStart = input.Position
            floatingPosition = floating.Position
        end
    end)

    floating.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            floatingInput = input
        end
    end)

    Keep(UserInputService.InputChanged:Connect(function(input)
        if floatingDragging and (input == floatingInput
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - floatingStart
            floating.Position = UDim2.new(
                floatingPosition.X.Scale,
                floatingPosition.X.Offset + delta.X,
                floatingPosition.Y.Scale,
                floatingPosition.Y.Offset + delta.Y
            )
        end
    end))

    Keep(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            floatingDragging = false
        end
    end))

    -- Ajuste automático para pantallas pequeñas.
    local function UpdateScale()
                local camera = workspace.CurrentCamera
        if not camera then return end
        local viewport = camera.ViewportSize
        local factor = math.min(viewport.X / 760, viewport.Y / 490, 1)
        scale.Scale = math.max(0.55, factor)
    end

    UpdateScale()
    if workspace.CurrentCamera then
        Keep(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale))
    end

    local function MakeControl(parent, name, height)
        local frame = Instance.new("Frame")
        frame.Name = name or "Control"
        frame.Size = UDim2.new(1, 0, 0, height or 43)
        frame.BackgroundColor3 = theme.Card
        frame.BorderSizePixel = 0
        frame.Parent = parent
        Corner(frame, 11)
        return frame
    end

    local function MakeTab(name)
        name = name or "Principal"

        local button = Instance.new("TextButton")
        button.Name = name .. "Tab"
        button.Size = UDim2.new(1, 0, 0, 45)
        button.BackgroundColor3 = theme.Sidebar
        button.Text = ""
        button.AutoButtonColor = false
        button.Parent = tabList
        Corner(button, 10)

        local activeBar = Instance.new("Frame")
        activeBar.Name = "ActiveBar"
        activeBar.Size = UDim2.new(0, 4, 1, -14)
        activeBar.Position = UDim2.fromOffset(0, 7)
        activeBar.BackgroundColor3 = theme.Accent
        activeBar.BorderSizePixel = 0
        activeBar.Visible = false
        activeBar.Parent = button
        Corner(activeBar, 4)

        local bullet = MakeText(
            button, "Bullet", "•",
            15, theme.Muted, Enum.Font.GothamBold
        )
        bullet.Position = UDim2.fromOffset(19, 0)
        bullet.Size = UDim2.fromOffset(18, 45)
        bullet.TextXAlignment = Enum.TextXAlignment.Center

        local label = MakeText(
            button, "TabName", name,
            13, theme.Muted, Enum.Font.Gotham
        )
        label.Position = UDim2.fromOffset(43, 0)
        label.Size = UDim2.new(1, -50, 1, 0)
        label.TextXAlignment = Enum.TextXAlignment.Left

        local page = Instance.new("ScrollingFrame")
        page.Name = name .. "Page"
        page.Position = UDim2.fromOffset(0, 0)
        page.Size = UDim2.fromScale(1, 1)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ScrollBarThickness = 3
        page.ScrollBarImageColor3 = theme.Accent
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.CanvasSize = UDim2.new()
        page.Visible = false
        page.Parent = content
        Padding(page, 23, 23, 20, 20)
        ListLayout(page, 10)

        local tab = {
            Name = name,
            Button = button,
            Page = page,
            ActiveBar = activeBar,
            Label = label,
            Bullet = bullet
        }

        -- Controles directos de pestaña (compatibilidad con la API anterior).
        function tab:CreateButton(config)
            config = config or {}
            local row = Instance.new("TextButton")
            row.Name = config.Name or "Button"
            row.Size = UDim2.new(1, 0, 0, 43)
            row.BackgroundColor3 = theme.Card
            row.BorderSizePixel = 0
            row.Text = config.Name or "Button"
            row.TextColor3 = theme.Text
            row.TextSize = 13
            row.Font = Enum.Font.Gotham
            row.AutoButtonColor = false
            row.Parent = page
            Corner(row, 11)

            row.MouseEnter:Connect(function()
                Tween(row, 0.12, {BackgroundColor3 = theme.CardHover})
            end)
            row.MouseLeave:Connect(function()
                Tween(row, 0.12, {BackgroundColor3 = theme.Card})
            end)
            row.MouseButton1Click:Connect(function()
                if config.Callback then config.Callback() end
            end)
            return row
        end

        function tab:CreateToggle(config)
            config = config or {}
            local state = config.Default == true
            local row = Instance.new("Frame")
            row.Name = config.Name or "Toggle"
            row.Size = UDim2.new(1, 0, 0, 43)
            row.BackgroundColor3 = theme.Card
            row.BorderSizePixel = 0
            row.Parent = page
            Corner(row, 11)

            local label = MakeText(row, "ToggleName", config.Name or "Toggle",
                13, theme.Text, Enum.Font.Gotham)
            label.Position = UDim2.fromOffset(14, 0)
            label.Size = UDim2.new(1, -85, 1, 0)
            label.TextXAlignment = Enum.TextXAlignment.Left

            local switch = Instance.new("TextButton")
            switch.Name = "Switch"
            switch.AnchorPoint = Vector2.new(1, 0.5)
            switch.Position = UDim2.new(1, -12, 0.5, 0)
            switch.Size = UDim2.fromOffset(46, 25)
            switch.BackgroundColor3 = state and theme.Accent or theme.Track
            switch.Text = ""
            switch.AutoButtonColor = false
            switch.Parent = row
            Corner(switch, 15)

            local knob = Instance.new("Frame")
            knob.Size = UDim2.fromOffset(17, 17)
            knob.Position = state and UDim2.new(1, -21, 0.5, -8)
                or UDim2.new(0, 4, 0.5, -8)
            knob.BackgroundColor3 = Color3.new(1, 1, 1)
            knob.BorderSizePixel = 0
            knob.Parent = switch
            Corner(knob, 12)

            local function Set(value)
                state = value == true
                Tween(switch, 0.16, {
                    BackgroundColor3 = state and theme.Accent or theme.Track
                })
                Tween(knob, 0.16, {
                    Position = state and UDim2.new(1, -21, 0.5, -8)
                        or UDim2.new(0, 4, 0.5, -8)
                })
                if config.Callback then config.Callback(state) end
            end

            switch.MouseButton1Click:Connect(function()
                Set(not state)
            end)

            return {
                Get = function() return state end,
                Set = function(_, value) Set(value) end,
                Instance = row
            }
        end

        function tab:CreateSection(data)
            data = data or {}
            local sectionName = data.Name or "Categoría"

            local section = Instance.new("Frame")
            section.Name = sectionName
            section.Size = UDim2.new(1, 0, 0, 44)
            section.AutomaticSize = Enum.AutomaticSize.Y
            section.BackgroundTransparency = 1
            section.Parent = page

            local sectionLayout = ListLayout(section, 6)

            local headerButton = Instance.new("TextButton")
            headerButton.Name = "SectionHeader"
            headerButton.Size = UDim2.new(1, 0, 0, 43)
            headerButton.BackgroundColor3 = theme.Card
            headerButton.Text = ""
            headerButton.AutoButtonColor = false
            headerButton.Parent = section
            Corner(headerButton, 11)

            local arrow = MakeText(
                headerButton, "Arrow", "›",
                23, theme.Accent, Enum.Font.Gotham
            )
            arrow.Position = UDim2.fromOffset(14, 0)
            arrow.Size = UDim2.fromOffset(25, 43)
            arrow.TextXAlignment = Enum.TextXAlignment.Center

            local sectionTitle = MakeText(
                headerButton, "SectionTitle", sectionName,
                13, theme.Text, Enum.Font.GothamBold
            )
            sectionTitle.Position = UDim2.fromOffset(48, 0)
            sectionTitle.Size = UDim2.new(1, -60, 1, 0)
            sectionTitle.TextXAlignment = Enum.TextXAlignment.Left

            local body = Instance.new("Frame")
            body.Name = "SectionBody"
            body.Size = UDim2.new(1, 0, 0, 0)
            body.AutomaticSize = Enum.AutomaticSize.Y
            body.BackgroundTransparency = 1
            body.Visible = false
            body.Parent = section
            Padding(body, 5, 2, 2, 2)
            ListLayout(body, 7)

            local opened = false
            local category = {}

            local function SetOpen(value)
                opened = value == true
                body.Visible = opened
                arrow.Text = opened and "⌄" or "›"
                Tween(headerButton, 0.16, {
                    BackgroundColor3 = opened and theme.CardHover or theme.Card
                })
            end

            headerButton.MouseButton1Click:Connect(function()
                SetOpen(not opened)
            end)

            function category:CreateButton(config)
                config = config or {}
                local buttonFrame = MakeControl(body, config.Name or "Button", 40)

                local buttonText = MakeText(
                    buttonFrame, "ButtonText", config.Name or "Button",
                    13, theme.Text, Enum.Font.Gotham
                )
                buttonText.Position = UDim2.fromOffset(14, 0)
                buttonText.Size = UDim2.new(1, -28, 1, 0)
                buttonText.TextXAlignment = Enum.TextXAlignment.Left

                local click = Instance.new("TextButton")
                click.Name = "ClickArea"
                click.Size = UDim2.fromScale(1, 1)
                click.BackgroundTransparency = 1
                click.Text = ""
                click.Parent = buttonFrame

                click.MouseButton1Click:Connect(function()
                    if config.Callback then config.Callback() end
                end)

                return buttonFrame
            end

            function category:CreateToggle(config)
                config = config or {}
                local state = config.Default == true
                local row = MakeControl(body, config.Name or "Toggle", 43)

                local textLabel = MakeText(
                    row, "ToggleName", config.Name or "Toggle",
                    13, theme.Text, Enum.Font.Gotham
                )
                textLabel.Position = UDim2.fromOffset(14, 0)
                textLabel.Size = UDim2.new(1, -85, 1, 0)
                textLabel.TextXAlignment = Enum.TextXAlignment.Left

                local switch = Instance.new("TextButton")
                switch.Name = "Switch"
                switch.AnchorPoint = Vector2.new(1, 0.5)
                switch.Position = UDim2.new(1, -12, 0.5, 0)
                switch.Size = UDim2.fromOffset(46, 25)
                switch.BackgroundColor3 = state and theme.Accent or theme.Track
                switch.Text = ""
                switch.AutoButtonColor = false
                switch.Parent = row
                Corner(switch, 15)

                local knob = Instance.new("Frame")
                knob.Size = UDim2.fromOffset(17, 17)
                knob.Position = state and UDim2.new(1, -21, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)
                knob.BackgroundColor3 = Color3.new(1, 1, 1)
                knob.BorderSizePixel = 0
                knob.Parent = switch
                Corner(knob, 12)

                local function Set(value)
                    state = value == true
                    Tween(switch, 0.16, {
                        BackgroundColor3 = state and theme.Accent or theme.Track
                    })
                    Tween(knob, 0.16, {
                        Position = state and UDim2.new(1, -21, 0.5, -8)
                            or UDim2.new(0, 4, 0.5, -8)
                    })
                    if config.Callback then config.Callback(state) end
                end

                switch.MouseButton1Click:Connect(function()
                    Set(not state)
                end)

                return {
                    Get = function() return state end,
                    Set = function(_, value) Set(value) end,
                    Instance = row
                }
            end

            function category:CreateSlider(config)
                config = config or {}
                local minimum = config.Min or 0
                local maximum = config.Max or 100
                assert(maximum > minimum, "Slider Max must be greater than Min")

                local value = math.clamp(config.Default or minimum, minimum, maximum)
                local row = MakeControl(body, config.Name or "Slider", 65)

                local sliderName = MakeText(
                    row, "SliderName", config.Name or "Slider",
                    12, theme.Text, Enum.Font.Gotham
                )
                sliderName.Position = UDim2.fromOffset(13, 5)
                sliderName.Size = UDim2.new(0.7, 0, 0, 22)
                sliderName.TextXAlignment = Enum.TextXAlignment.Left

                local valueText = MakeText(
                    row, "Value", tostring(value),
                    12, theme.Accent, Enum.Font.GothamBold
                )
                valueText.Position = UDim2.new(0.7, 0, 0, 5)
                valueText.Size = UDim2.new(0.27, -10, 0, 22)
                valueText.TextXAlignment = Enum.TextXAlignment.Right

                local bar = Instance.new("TextButton")
                bar.Name = "SliderBar"
                bar.Position = UDim2.new(0, 13, 0, 39)
                bar.Size = UDim2.new(1, -26, 0, 7)
                bar.BackgroundColor3 = theme.Track
                bar.Text = ""
                bar.AutoButtonColor = false
                bar.Parent = row
                Corner(bar, 6)

                local fill = Instance.new("Frame")
                fill.Size = UDim2.new((value - minimum) / (maximum - minimum), 0, 1, 0)
                fill.BackgroundColor3 = theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = bar
                Corner(fill, 6)

                local knob = Instance.new("Frame")
                knob.AnchorPoint = Vector2.new(0.5, 0.5)
                knob.Position = UDim2.new((value - minimum) / (maximum - minimum), 0, 0.5, 0)
                knob.Size = UDim2.fromOffset(13, 13)
                knob.BackgroundColor3 = Color3.new(1, 1, 1)
                knob.BorderSizePixel = 0
                knob.Parent = bar
                Corner(knob, 10)

                local draggingSlider = false
                local callback = config.Callback or function() end

                local function SetValue(newValue)
                    value = math.clamp(math.floor(newValue + 0.5), minimum, maximum)
                    local percent = (value - minimum) / (maximum - minimum)
                    fill.Size = UDim2.new(percent, 0, 1, 0)
                    knob.Position = UDim2.new(percent, 0, 0.5, 0)
                    valueText.Text = tostring(value)
                    callback(value)
                end

                local function Update(input)
                    if bar.AbsoluteSize.X <= 0 then return end
                    local percent = math.clamp(
                        (input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,
                        0, 1
                    )
                    SetValue(minimum + (maximum - minimum) * percent)
                end

                bar.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch then
                        draggingSlider = true
                        Update(input)
                    end
                end)

                Keep(UserInputService.InputChanged:Connect(function(input)
                    if draggingSlider and (
                        input.UserInputType == Enum.UserInputType.MouseMovement
                        or input.UserInputType == Enum.UserInputType.Touch
                    ) then
                        Update(input)
                    end
                end))

                Keep(UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch then
                        draggingSlider = false
                    end
                end))

                return {
                    Get = function() return value end,
                    Set = function(_, newValue) SetValue(newValue) end,
                    Instance = row
                }
            end

            function category:SetOpen(value)
                SetOpen(value)
            end

            return category
        end

        button.MouseButton1Click:Connect(function()
            window.ActiveTab = tab

            for _, existing in ipairs(window.Tabs) do
                existing.Page.Visible = false
                existing.ActiveBar.Visible = false
                existing.Label.TextColor3 = theme.Muted
                existing.Bullet.TextColor3 = theme.Muted
                Tween(existing.Button, 0.15, {
                    BackgroundColor3 = theme.Sidebar
                })
            end

            page.Visible = true
            activeBar.Visible = true
            label.TextColor3 = theme.Text
            bullet.TextColor3 = theme.Accent
            Tween(button, 0.15, {BackgroundColor3 = theme.Card})
        end)

        table.insert(window.Tabs, tab)

        if #window.Tabs == 1 then
            window.ActiveTab = tab
            page.Visible = true
            activeBar.Visible = true
            label.TextColor3 = theme.Text
            bullet.TextColor3 = theme.Accent
            button.BackgroundColor3 = theme.Card
        end

        return tab
    end

    function window:CreateTab(name)
        return MakeTab(name)
    end

    return window
end

return vThiago
