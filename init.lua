local vThiago = {}

vThiago.Name = "vThiago UI"
vThiago.Version = "2.2.0"

vThiago.Themes = {
    Dark = {
        Background = Color3.fromRGB(13, 13, 18),
        Surface = Color3.fromRGB(24, 22, 29),
        Surface2 = Color3.fromRGB(34, 29, 37),
        Accent = Color3.fromRGB(255, 119, 35),
        AccentDark = Color3.fromRGB(190, 65, 25),
        Text = Color3.fromRGB(245, 242, 247),
        Muted = Color3.fromRGB(155, 148, 160),
        Border = Color3.fromRGB(65, 48, 48),
        ToggleOff = Color3.fromRGB(75, 70, 78)
    },

    Purple = {
        Background = Color3.fromRGB(15, 12, 22),
        Surface = Color3.fromRGB(27, 22, 37),
        Surface2 = Color3.fromRGB(39, 30, 53),
        Accent = Color3.fromRGB(166, 103, 255),
        AccentDark = Color3.fromRGB(105, 60, 185),
        Text = Color3.fromRGB(248, 245, 255),
        Muted = Color3.fromRGB(165, 153, 185),
        Border = Color3.fromRGB(65, 49, 88),
        ToggleOff = Color3.fromRGB(75, 68, 88)
    },

    Ember = {
        Background = Color3.fromRGB(15, 12, 12),
        Surface = Color3.fromRGB(31, 22, 22),
        Surface2 = Color3.fromRGB(45, 29, 27),
        Accent = Color3.fromRGB(255, 75, 55),
        AccentDark = Color3.fromRGB(175, 42, 35),
        Text = Color3.fromRGB(255, 245, 242),
        Muted = Color3.fromRGB(175, 145, 140),
        Border = Color3.fromRGB(85, 45, 40),
        ToggleOff = Color3.fromRGB(82, 66, 65)
    }
}

local function Corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = object
    return c
end

local function Stroke(object, color, transparency, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0
    s.Thickness = thickness or 1
    s.Parent = object
    return s
end

local function Padding(object, left, right, top, bottom)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, left or 0)
    p.PaddingRight = UDim.new(0, right or 0)
    p.PaddingTop = UDim.new(0, top or 0)
    p.PaddingBottom = UDim.new(0, bottom or 0)
    p.Parent = object
    return p
end

local function ListLayout(object, gap, direction)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, gap or 6)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.FillDirection = direction or Enum.FillDirection.Vertical
    l.Parent = object
    return l
end

local function MakeLabel(parent, name, text, size, color, font)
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

    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")

    local player = Players.LocalPlayer
    assert(player, "CreateWindow must be called from a LocalScript")

    local theme = self.Themes[options.Theme or "Dark"]
    assert(theme, "Theme not found: " .. tostring(options.Theme))

    local screen = Instance.new("ScreenGui")
    screen.Name = "vThiagoUI"
    screen.ResetOnSpawn = false
    screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screen.IgnoreGuiInset = true
    screen.Parent = player:WaitForChild("PlayerGui")

    local scale = Instance.new("UIScale")
    scale.Scale = 1
    scale.Parent = screen

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.AnchorPoint = Vector2.new(0.5, 0.5)
    main.Position = UDim2.fromScale(0.5, 0.5)
    main.Size = UDim2.fromOffset(680, 430)
    main.BackgroundColor3 = theme.Background
    main.BackgroundTransparency = 0.04
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Parent = screen
    Corner(main, 13)
    Stroke(main, theme.Border, 0.2, 1)

    -- Fondo visual opcional. Se dibuja detrás de los controles y no bloquea clics.
    local backgroundImage = Instance.new("ImageLabel")
    backgroundImage.Name = "HubBackground"
    backgroundImage.BackgroundTransparency = 1
    backgroundImage.Size = UDim2.fromScale(1, 1)
    backgroundImage.Position = UDim2.fromScale(0, 0)
    backgroundImage.Image = options.BackgroundImage or "rbxassetid://137862427360271"
    backgroundImage.ImageTransparency = options.BackgroundImageTransparency or 0.32
    backgroundImage.ScaleType = Enum.ScaleType.Crop
    backgroundImage.Active = false
    backgroundImage.ZIndex = 0
    backgroundImage.Parent = main

    local backgroundShade = Instance.new("Frame")
    backgroundShade.Name = "BackgroundShade"
    backgroundShade.Size = UDim2.fromScale(1, 1)
    backgroundShade.BackgroundColor3 = theme.Background
    backgroundShade.BackgroundTransparency = 0.28
    backgroundShade.BorderSizePixel = 0
    backgroundShade.Active = false
    backgroundShade.ZIndex = 0
    backgroundShade.Parent = main

    local sizeConstraint = Instance.new("UISizeConstraint")
    sizeConstraint.MinSize = Vector2.new(320, 260)
    sizeConstraint.MaxSize = Vector2.new(900, 650)
    sizeConstraint.Parent = main

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 58)
    header.BackgroundColor3 = theme.Surface
    header.BorderSizePixel = 0
    header.ZIndex = 2
    header.Parent = main

    local headerLine = Instance.new("Frame")
    headerLine.Name = "AccentLine"
    headerLine.Size = UDim2.new(1, 0, 0, 2)
    headerLine.Position = UDim2.new(0, 0, 1, -2)
    headerLine.BackgroundColor3 = theme.Accent
    headerLine.BorderSizePixel = 0
    headerLine.Parent = header

    local brandMark = Instance.new("Frame")
    brandMark.Size = UDim2.fromOffset(34, 34)
    brandMark.Position = UDim2.fromOffset(14, 12)
    brandMark.BackgroundColor3 = theme.Accent
    brandMark.BorderSizePixel = 0
    brandMark.Parent = header
    Corner(brandMark, 9)

    local markText = MakeLabel(brandMark, "Mark", options.LogoText or "vT", 14, Color3.new(1, 1, 1), Enum.Font.GothamBold)
    markText.Size = UDim2.fromScale(1, 1)

    local title = MakeLabel(header, "Title", options.Title or "vThiago Hub", 16, theme.Text, Enum.Font.GothamBold)
    title.Position = UDim2.fromOffset(58, 8)
    title.Size = UDim2.new(0, 230, 0, 23)
    title.TextXAlignment = Enum.TextXAlignment.Left

    local version = MakeLabel(header, "Version", "v" .. tostring(options.Version or self.Version), 10, theme.Accent, Enum.Font.GothamBold)
    version.Position = UDim2.fromOffset(59, 31)
    version.Size = UDim2.new(0, 100, 0, 15)
    version.TextXAlignment = Enum.TextXAlignment.Left

    local status = Instance.new("Frame")
    status.Name = "Status"
    status.AnchorPoint = Vector2.new(1, 0.5)
    status.Position = UDim2.new(1, -105, 0.5, 0)
    status.Size = UDim2.fromOffset(82, 25)
    status.BackgroundColor3 = theme.Surface2
    status.BorderSizePixel = 0
    status.Parent = header
    Corner(status, 12)

    local statusDot = Instance.new("Frame")
    statusDot.Size = UDim2.fromOffset(7, 7)
    statusDot.Position = UDim2.new(0, 9, 0.5, -3)
    statusDot.BackgroundColor3 = Color3.fromRGB(70, 220, 125)
    statusDot.BorderSizePixel = 0
    statusDot.Parent = status
    Corner(statusDot, 10)

    local statusText = MakeLabel(status, "StatusText", options.Status or "Online", 10, theme.Text, Enum.Font.GothamMedium)
    statusText.Position = UDim2.fromOffset(21, 0)
    statusText.Size = UDim2.new(1, -24, 1, 0)
    statusText.TextXAlignment = Enum.TextXAlignment.Left

    local minimize = Instance.new("TextButton")
    minimize.Name = "Minimize"
    minimize.AnchorPoint = Vector2.new(1, 0.5)
    minimize.Position = UDim2.new(1, -51, 0.5, 0)
    minimize.Size = UDim2.fromOffset(29, 29)
    minimize.BackgroundColor3 = theme.Surface2
    minimize.Text = "—"
    minimize.TextColor3 = theme.Text
    minimize.TextSize = 15
    minimize.Font = Enum.Font.GothamBold
    minimize.Parent = header
    Corner(minimize, 8)

    local close = Instance.new("TextButton")
    close.Name = "Close"
    close.AnchorPoint = Vector2.new(1, 0.5)
    close.Position = UDim2.new(1, -12, 0.5, 0)
    close.Size = UDim2.fromOffset(29, 29)
    close.BackgroundColor3 = theme.AccentDark
    close.Text = "×"
    close.TextColor3 = Color3.new(1, 1, 1)
    close.TextSize = 19
    close.Font = Enum.Font.GothamBold
    close.Parent = header
    Corner(close, 8)

    local sidebar = Instance.new("Frame")
    sidebar.Name = "Sidebar"
    sidebar.Position = UDim2.fromOffset(0, 59)
    sidebar.Size = UDim2.new(0, 166, 1, -59)
    sidebar.BackgroundColor3 = theme.Surface
    sidebar.BorderSizePixel = 0
    sidebar.ZIndex = 2
    sidebar.Parent = main

    local sidebarTitle = MakeLabel(sidebar, "CategoryTitle", "MENU", 10, theme.Muted, Enum.Font.GothamBold)
    sidebarTitle.Position = UDim2.fromOffset(15, 13)
    sidebarTitle.Size = UDim2.new(1, -25, 0, 18)
    sidebarTitle.TextXAlignment = Enum.TextXAlignment.Left

    local tabHolder = Instance.new("ScrollingFrame")
    tabHolder.Name = "TabHolder"
    tabHolder.Position = UDim2.fromOffset(8, 39)
    tabHolder.Size = UDim2.new(1, -16, 1, -48)
    tabHolder.BackgroundTransparency = 1
    tabHolder.BorderSizePixel = 0
    tabHolder.ScrollBarThickness = 2
    tabHolder.CanvasSize = UDim2.new()
    tabHolder.AutomaticCanvasSize = Enum.AutomaticSize.Y
    tabHolder.Parent = sidebar
    Padding(tabHolder, 0, 0, 0, 6)
    ListLayout(tabHolder, 5)

    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Position = UDim2.fromOffset(166, 59)
    content.Size = UDim2.new(1, -166, 1, -59)
    content.BackgroundColor3 = theme.Background
    content.BorderSizePixel = 0
    content.ZIndex = 2
    content.Parent = main

    local contentHeading = MakeLabel(content, "PageHeading", "GENERAL", 10, theme.Muted, Enum.Font.GothamBold)
    contentHeading.Position = UDim2.fromOffset(19, 13)
    contentHeading.Size = UDim2.new(1, -38, 0, 17)
    contentHeading.TextXAlignment = Enum.TextXAlignment.Left

    local searchBox = Instance.new("TextBox")
    searchBox.Name = "Search"
    searchBox.PlaceholderText = "Buscar opciones..."
    searchBox.Text = ""
    searchBox.ClearTextOnFocus = false
    searchBox.Font = Enum.Font.Gotham
    searchBox.TextSize = 11
    searchBox.TextColor3 = theme.Text
    searchBox.PlaceholderColor3 = theme.Muted
    searchBox.BackgroundColor3 = theme.Surface
    searchBox.BorderSizePixel = 0
    searchBox.Position = UDim2.new(1, -174, 0, 7)
    searchBox.Size = UDim2.fromOffset(158, 27)
    searchBox.ZIndex = 3
    searchBox.Parent = content
    Corner(searchBox, 7)
    Padding(searchBox, 9, 8, 0, 0)

    local pageHolder = Instance.new("Frame")
    pageHolder.Name = "PageHolder"
    pageHolder.Position = UDim2.fromOffset(15, 42)
    pageHolder.Size = UDim2.new(1, -30, 1, -54)
    pageHolder.BackgroundTransparency = 1
    pageHolder.Parent = content

    local expandedSize = UDim2.fromOffset(680, 430)
    local minimizedSize = UDim2.fromOffset(680, 58)

    local Window = {
        Main = main,
        Screen = screen,
        Theme = theme,
        HasTab = false,
        Minimized = false,
        _connections = {},
        _tabs = {}
    }

    local function keep(connection)
        table.insert(Window._connections, connection)
        return connection
    end

    local function tween(object, duration, properties)
        local animation = TweenService:Create(
            object,
            TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            properties
        )
        animation:Play()
        return animation
    end

    function Window:SetStatus(text, online)
        statusText.Text = tostring(text or "Online")
        statusDot.BackgroundColor3 = online == false
            and Color3.fromRGB(235, 75, 75)
            or Color3.fromRGB(70, 220, 125)
    end

    function Window:Destroy()
        for _, connection in ipairs(self._connections) do
            if connection.Connected then
                connection:Disconnect()
            end
        end
        table.clear(self._connections)
        screen:Destroy()
    end

    function Window:Minimize()
        if self.Minimized then return end
        self.Minimized = true
        sidebar.Visible = false
        content.Visible = false
        minimize.Text = "+"
        tween(main, 0.25, {Size = minimizedSize})
    end

    function Window:Restore()
        if not self.Minimized then return end
        self.Minimized = false
        minimize.Text = "—"
        sidebar.Visible = true
        content.Visible = true
        tween(main, 0.25, {Size = expandedSize})
    end

    keep(minimize.MouseButton1Click:Connect(function()
        if Window.Minimized then
            Window:Restore()
        else
            Window:Minimize()
        end
    end))

    keep(close.MouseButton1Click:Connect(function()
        Window:Destroy()
    end))

    -- Drag compatible con mouse y pantalla tactil.
    local dragging = false
    local dragStart
    local startPosition
    local dragInput

    keep(header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = main.Position
            dragInput = input

            local endedConnection
            endedConnection = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if endedConnection then endedConnection:Disconnect() end
                end
            end)
        end
    end))

    keep(header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end))

    keep(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPosition.X.Scale,
                                        startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end))

    -- Ajuste automatico para pantallas pequenas.
    local function updateScale()
        local camera = workspace.CurrentCamera
        if not camera then return end
        local viewport = camera.ViewportSize
        local factor = math.min(viewport.X / 720, viewport.Y / 470, 1)
        scale.Scale = math.max(0.55, factor)
    end

    updateScale()
    if workspace.CurrentCamera then
        keep(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
    end

    function Window:CreateTab(name, icon)
        name = name or "Tab"

        local tabButton = Instance.new("TextButton")
        tabButton.Name = tostring(name) .. "Tab"
        tabButton.Size = UDim2.new(1, 0, 0, 36)
        tabButton.BackgroundColor3 = theme.Surface
        tabButton.BackgroundTransparency = 1
        tabButton.Text = ""
        tabButton.AutoButtonColor = false
        tabButton.Parent = tabHolder
        Corner(tabButton, 7)

        local activeBar = Instance.new("Frame")
        activeBar.Name = "ActiveBar"
        activeBar.Size = UDim2.new(0, 3, 1, -12)
        activeBar.Position = UDim2.fromOffset(0, 6)
        activeBar.BackgroundColor3 = theme.Accent
        activeBar.BorderSizePixel = 0
        activeBar.Visible = false
        activeBar.Parent = tabButton
        Corner(activeBar, 4)

        local iconLabel = MakeLabel(tabButton, "Icon", icon or "•", 15, theme.Muted, Enum.Font.GothamBold)
        iconLabel.Position = UDim2.fromOffset(10, 0)
        iconLabel.Size = UDim2.fromOffset(22, 36)

        local nameLabel = MakeLabel(tabButton, "TabName", tostring(name), 12, theme.Muted, Enum.Font.GothamMedium)
        nameLabel.Position = UDim2.fromOffset(35, 0)
        nameLabel.Size = UDim2.new(1, -43, 1, 0)
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left

        local page = Instance.new("ScrollingFrame")
        page.Name = tostring(name) .. "Page"
        page.Size = UDim2.fromScale(1, 1)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ScrollBarThickness = 3
        page.ScrollBarImageColor3 = theme.Accent
        page.CanvasSize = UDim2.new()
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.Visible = false
        page.Parent = pageHolder
        Padding(page, 0, 4, 0, 8)
        ListLayout(page, 9)

        local Tab = {
            Page = page,
            Button = tabButton,
            Name = name
        }

        local function selectTab()
            for _, data in ipairs(Window._tabs) do
                data.Page.Visible = false
                data.ActiveBar.Visible = false
                data.Button.BackgroundTransparency = 1
                data.NameLabel.TextColor3 = theme.Muted
                data.IconLabel.TextColor3 = theme.Muted
            end

            page.Visible = true
            activeBar.Visible = true
            tabButton.BackgroundTransparency = 0
            tabButton.BackgroundColor3 = theme.Surface2
            nameLabel.TextColor3 = theme.Text
            iconLabel.TextColor3 = theme.Accent
            contentHeading.Text = string.upper(tostring(name))
            searchBox.Text = ""
        end

        table.insert(Window._tabs, {
            Page = page,
            Button = tabButton,
            ActiveBar = activeBar,
            NameLabel = nameLabel,
            IconLabel = iconLabel
        })

        keep(tabButton.MouseButton1Click:Connect(selectTab))

        local function applySearch()
            local query = string.lower(searchBox.Text or "")
            for _, descendant in ipairs(page:GetDescendants()) do
                if descendant:IsA("TextButton") or descendant:IsA("Frame") then
                    if descendant.Name == "Toggle" or descendant.Name == "Button" or descendant.Name == "Slider" then
                        local label = descendant:FindFirstChild("Label")
                        local textValue = label and string.lower(label.Text or "") or ""
                        descendant.Visible = query == "" or string.find(textValue, query, 1, true) ~= nil
                    end
                end
            end
        end

        keep(searchBox:GetPropertyChangedSignal("Text"):Connect(applySearch))
        keep(page.DescendantAdded:Connect(function()
            task.defer(applySearch)
        end))

        if not Window.HasTab then
            Window.HasTab = true
            selectTab()
        end

        local function createControlButton(parent, data, compact)
            data = data or {}
            local button = Instance.new("TextButton")
            button.Name = "Button"
            button.Size = UDim2.new(1, 0, 0, compact and 34 or 42)
            button.BackgroundColor3 = theme.Surface
            button.BorderSizePixel = 0
            button.AutoButtonColor = false
            button.Text = ""
            button.Parent = parent
            Corner(button, 8)
            Stroke(button, theme.Border, 0.65, 1)

            local label = MakeLabel(button, "Label", data.Name or "Button", 12, theme.Text, Enum.Font.GothamMedium)
            label.Position = UDim2.fromOffset(13, 0)
            label.Size = UDim2.new(1, -42, 1, 0)
            label.TextXAlignment = Enum.TextXAlignment.Left

            local arrow = MakeLabel(button, "Arrow", "›", 20, theme.Accent, Enum.Font.Gotham)
            arrow.AnchorPoint = Vector2.new(1, 0.5)
            arrow.Position = UDim2.new(1, -12, 0.5, 0)
            arrow.Size = UDim2.fromOffset(18, 24)

            keep(button.MouseEnter:Connect(function()
                tween(button, 0.12, {BackgroundColor3 = theme.Surface2})
            end))
            keep(button.MouseLeave:Connect(function()
                tween(button, 0.12, {BackgroundColor3 = theme.Surface})
            end))
            keep(button.MouseButton1Click:Connect(function()
                if data.Callback then data.Callback() end
            end))
            return button
        end

        local function createToggle(parent, data, compact)
            data = data or {}
            local state = data.Default == true

            local holder = Instance.new("TextButton")
            holder.Name = "Toggle"
            holder.Size = UDim2.new(1, 0, 0, compact and 39 or 45)
            holder.BackgroundColor3 = theme.Surface
            holder.BorderSizePixel = 0
            holder.Text = ""
            holder.AutoButtonColor = false
            holder.Parent = parent
            Corner(holder, 8)
            Stroke(holder, theme.Border, 0.7, 1)

            local label = MakeLabel(holder, "Label", data.Name or "Toggle", 12, theme.Text, Enum.Font.GothamMedium)
            label.Position = UDim2.fromOffset(13, 0)
            label.Size = UDim2.new(1, -75, 1, 0)
            label.TextXAlignment = Enum.TextXAlignment.Left

            local switch = Instance.new("Frame")
            switch.Name = "Switch"
            switch.AnchorPoint = Vector2.new(1, 0.5)
            switch.Position = UDim2.new(1, -12, 0.5, 0)
            switch.Size = UDim2.fromOffset(36, 19)
            switch.BackgroundColor3 = state and theme.Accent or theme.ToggleOff
            switch.BorderSizePixel = 0
            switch.Parent = holder
            Corner(switch, 12)

            local knob = Instance.new("Frame")
            knob.Size = UDim2.fromOffset(13, 13)
            knob.Position = state and UDim2.new(1, -16, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
            knob.BackgroundColor3 = Color3.new(1, 1, 1)
            knob.BorderSizePixel = 0
            knob.Parent = switch
            Corner(knob, 10)

            local function set(value, callCallback)
                state = value == true
                tween(switch, 0.16, {BackgroundColor3 = state and theme.Accent or theme.ToggleOff})
                tween(knob, 0.16, {
                    Position = state and UDim2.new(1, -16, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
                })
                if callCallback ~= false and data.Callback then
                    data.Callback(state)
                end
            end

            keep(holder.MouseButton1Click:Connect(function()
                set(not state, true)
            end))

            return {
                Get = function() return state end,
                Set = function(_, value) set(value, true) end,
                Instance = holder
            }
        end

        local function createSlider(parent, data)
            data = data or {}
            local minimum = tonumber(data.Min) or 0
            local maximum = tonumber(data.Max) or 100
            assert(maximum > minimum, "Slider Max must be greater than Min")

            local value = math.clamp(tonumber(data.Default) or minimum, minimum, maximum)
            local callback = data.Callback or function() end

            local holder = Instance.new("Frame")
            holder.Name = "Slider"
            holder.Size = UDim2.new(1, 0, 0, 62)
            holder.BackgroundColor3 = theme.Surface
            holder.BorderSizePixel = 0
            holder.Parent = parent
            Corner(holder, 8)
            Stroke(holder, theme.Border, 0.7, 1)

            local label = MakeLabel(holder, "Label", data.Name or "Slider", 12, theme.Text, Enum.Font.GothamMedium)
            label.Position = UDim2.fromOffset(13, 7)
            label.Size = UDim2.new(0.7, 0, 0, 19)
            label.TextXAlignment = Enum.TextXAlignment.Left

            local valueLabel = MakeLabel(holder, "Value", tostring(value), 11, theme.Accent, Enum.Font.GothamBold)
            valueLabel.AnchorPoint = Vector2.new(1, 0)
            valueLabel.Position = UDim2.new(1, -13, 0, 7)
            valueLabel.Size = UDim2.new(0, 65, 0, 19)
            valueLabel.TextXAlignment = Enum.TextXAlignment.Right

            local bar = Instance.new("TextButton")
            bar.Name = "Bar"
            bar.Position = UDim2.new(0, 13, 0, 39)
            bar.Size = UDim2.new(1, -26, 0, 6)
            bar.BackgroundColor3 = theme.Surface2
            bar.BorderSizePixel = 0
            bar.Text = ""
            bar.AutoButtonColor = false
            bar.Parent = holder
            Corner(bar, 5)

            local fill = Instance.new("Frame")
            fill.Size = UDim2.new((value - minimum) / (maximum - minimum), 0, 1, 0)
            fill.BackgroundColor3 = theme.Accent
            fill.BorderSizePixel = 0
            fill.Parent = bar
            Corner(fill, 5)

            local knob = Instance.new("Frame")
            knob.AnchorPoint = Vector2.new(0.5, 0.5)
            knob.Position = UDim2.new((value - minimum) / (maximum - minimum), 0, 0.5, 0)
            knob.Size = UDim2.fromOffset(12, 12)
            knob.BackgroundColor3 = Color3.new(1, 1, 1)
            knob.BorderSizePixel = 0
            knob.Parent = bar
            Corner(knob, 10)

            local draggingSlider = false

            local function setValue(newValue, callCallback)
                value = math.clamp(math.floor(newValue + 0.5), minimum, maximum)
                local percent = (value - minimum) / (maximum - minimum)
                fill.Size = UDim2.new(percent, 0, 1, 0)
                knob.Position = UDim2.new(percent, 0, 0.5, 0)
                valueLabel.Text = tostring(value)
                if callCallback ~= false then callback(value) end
            end

            local function updateFromInput(input)
                if bar.AbsoluteSize.X <= 0 then return end
                local percent = math.clamp(
                    (input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,
                    0,
                    1
                )
                setValue(minimum + (maximum - minimum) * percent, true)
            end

            keep(bar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch then
                    draggingSlider = true
                    updateFromInput(input)
                end
            end))

            keep(UserInputService.InputChanged:Connect(function(input)
                if draggingSlider and (
                    input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch
                ) then
                    updateFromInput(input)
                end
            end))

            keep(UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch then
                    draggingSlider = false
                end
            end))

            return {
                Get = function() return value end,
                Set = function(_, newValue) setValue(newValue, true) end,
                Instance = holder
            }
        end

        function Tab:CreateButton(data)
            return createControlButton(page, data, false)
        end

        function Tab:CreateToggle(data)
            return createToggle(page, data, false)
        end

        function Tab:CreateSlider(data)
            return createSlider(page, data)
        end

        function Tab:CreateSection(data)
            data = data or {}
            local sectionName = data.Name or "Section"

            local section = Instance.new("Frame")
            section.Name = sectionName
            section.Size = UDim2.new(1, 0, 0, 40)
            section.AutomaticSize = Enum.AutomaticSize.Y
            section.BackgroundTransparency = 1
            section.Parent = page
            ListLayout(section, 6)

            local headerButton = Instance.new("TextButton")
            headerButton.Name = "SectionHeader"
            headerButton.Size = UDim2.new(1, 0, 0, 37)
            headerButton.BackgroundColor3 = theme.Surface2
            headerButton.BorderSizePixel = 0
            headerButton.Text = ""
            headerButton.AutoButtonColor = false
            headerButton.Parent = section
            Corner(headerButton, 8)

            local sectionTitle = MakeLabel(headerButton, "Title", sectionName, 12, theme.Text, Enum.Font.GothamBold)
            sectionTitle.Position = UDim2.fromOffset(13, 0)
            sectionTitle.Size = UDim2.new(1, -45, 1, 0)
            sectionTitle.TextXAlignment = Enum.TextXAlignment.Left

            local arrow = MakeLabel(headerButton, "Arrow", "›", 20, theme.Accent, Enum.Font.GothamBold)
            arrow.AnchorPoint = Vector2.new(1, 0.5)
            arrow.Position = UDim2.new(1, -13, 0.5, 0)
            arrow.Size = UDim2.fromOffset(16, 24)

            local body = Instance.new("Frame")
            body.Name = "SectionBody"
            body.Size = UDim2.new(1, 0, 0, 0)
            body.AutomaticSize = Enum.AutomaticSize.Y
            body.BackgroundTransparency = 1
            body.Visible = data.OpenByDefault == true
            body.Parent = section
            Padding(body, 3, 3, 0, 2)
            ListLayout(body, 6)

            local open = data.OpenByDefault == true
            arrow.Text = open and "⌄" or "›"

            keep(headerButton.MouseButton1Click:Connect(function()
                open = not open
                body.Visible = open
                arrow.Text = open and "⌄" or "›"
            end))

            local Category = {}

            function Category:CreateButton(options)
                return createControlButton(body, options, true)
            end

            function Category:CreateToggle(options)
                return createToggle(body, options, true)
            end

            function Category:CreateSlider(options)
                return createSlider(body, options)
            end

            return Category
        end

        return Tab
    end

    tween(main, 0.35, {BackgroundTransparency = 0.04})

    return Window
end

return vThiago
