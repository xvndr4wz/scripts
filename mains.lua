local ICONS_URL = "https://raw.githubusercontent.com/xvndr4wz/scripts/refs/heads/main/icons.lua"
local safeCloneref = (cloneref or clonereference or function(reference) return reference end)
local RunService = safeCloneref(game:GetService("RunService"))
local UserInputService = safeCloneref(game:GetService("UserInputService"))
local TweenService = safeCloneref(game:GetService("TweenService"))
local HttpServiceObject = safeCloneref(game:GetService("HttpService"))
local ReplicatedStorage = safeCloneref(game:GetService("ReplicatedStorage"))
local Players = safeCloneref(game:GetService("Players"))
local Modules
Modules = {
cache = {},
load = function(moduleName)
if not Modules.cache[moduleName] then Modules.cache[moduleName] = { c = Modules[moduleName]() } end
return Modules.cache[moduleName].c
end,
}
do
function Modules.ShapeManager()
local shapeImage
local ShapeManager = {
New = nil,
Init = nil,
Shapes = {
Circle = { Image = "rbxassetid://111665032676235", Rect = Rect.new(512, 512, 512, 512), Radius = 512 },
CircleOutline = { Image = "rbxassetid://108556680453287", Rect = Rect.new(512, 512, 512, 512), Radius = 512 },
CircleGlass = { Image = "rbxassetid://95600044758841", Rect = Rect.new(512, 512, 512, 512), Radius = 512 },
SquircleH = { Image = "rbxassetid://125083578015333", Rect = Rect.new(512, 325, 512, 325), Radius = 325 },
SquircleHOutline = { Image = "rbxassetid://107043713170567", Rect = Rect.new(512, 325, 512, 325), Radius = 325 },
SquircleHGlass = { Image = "rbxassetid://84819521201001", Rect = Rect.new(512, 325, 512, 325), Radius = 325 },
["SquircleH-TL-TR"] = { Image = "rbxassetid://90680657206619", Rect = Rect.new(807, 512, 807, 512), Radius = 325, AutoChange = false },
["SquircleH-BL-BR"] = { Image = "rbxassetid://99216342056719", Rect = Rect.new(0, 512, 0, 512), Radius = 325, AutoChange = false },
SquircleV = { Image = "rbxassetid://124965260437653", Rect = Rect.new(325, 512, 325, 512), Radius = 325 },
SquircleVOutline = { Image = "rbxassetid://88808835404198", Rect = Rect.new(325, 512, 325, 512), Radius = 325 },
SquircleVGlass = { Image = "rbxassetid://124982801466667", Rect = Rect.new(325, 512, 325, 512), Radius = 325 },
Squircle = { Image = "rbxassetid://89641024074289", Rect = Rect.new(460, 460, 460, 460), Radius = 310 },
SquircleOutline = { Image = "rbxassetid://74029063732681", Rect = Rect.new(512, 512, 512, 512), Radius = 310 },
SquircleGlass = { Image = "rbxassetid://131126436897551", Rect = Rect.new(512, 512, 512, 512), Radius = 310 },
["Squircle-TL-TR"] = { Image = "rbxassetid://75712142040725", Rect = Rect.new(512, 512, 512, 512), Radius = 310, AutoChange = false },
["Squircle-BL-BR"] = { Image = "rbxassetid://83676684425544", Rect = Rect.new(512, 0, 512, 0), Radius = 310, AutoChange = false },
Square = { Image = "rbxassetid://82909646051652", Rect = Rect.new(512, 512, 512, 512), Radius = 512, AutoChange = false },
},
}
function ShapeManager.Init(self, config)
shapeImage = config
return self.New
end

function ShapeManager.New(self, radius, shapeType, properties, properties2, children, isButton)
local ShapeManager2 = { Radius = radius or 0, Type = shapeType or "Circle", GetRadius = nil, GetType = nil, SetRadius = nil, SetType = nil }
local shapeAliases = { ["Glass-0.7"] = "SquircleGlass", ["Glass-1"] = "SquircleGlass", ["Glass-1.4"] = "SquircleGlass", ["Squircle-Outline"] = "SquircleOutline" }
local function GetShape(shapeName) return ShapeManager.Shapes[shapeAliases[shapeName] or shapeName] or ShapeManager.Shapes.Circle end

local shapeLabel = shapeImage.New(
children and "ImageButton" or "ImageLabel",
{
Image = "",
ScaleType = isButton ~= false and "Slice" or nil,
SliceCenter = ShapeManager2.Type ~= "Squircle" and Rect.new(512, 512, 512, 512) or nil,
SliceScale = 1,
ThemeTag = properties and properties.ThemeTag or nil,
BackgroundTransparency = 1,
},
properties2
)
for key, child in next, properties do
if not table.find({ "ThemeTag" }, key) then shapeLabel[key] = child end
end
function ShapeManager2.SetRadius(self2, radius2)
ShapeManager2.Radius = radius2
shapeLabel.SliceScale = math.max(radius2 / GetShape(ShapeManager2.Type).Radius, 0.0001)
return ShapeManager2
end

function ShapeManager2.SetType(self2, typeValue)
ShapeManager2.Type = typeValue
local shape = GetShape(typeValue)
shapeLabel.Image = shape.Image
shapeLabel.SliceCenter = shape.Rect
ShapeManager2:SetRadius(ShapeManager2.Radius)
return ShapeManager2
end

function ShapeManager2.GetRadius(self2) return ShapeManager2.Radius end

function ShapeManager2.GetType(self2) return ShapeManager2.Type end

ShapeManager2:SetRadius(radius)
ShapeManager2:SetType(shapeType)
shapeImage.AddSignal(shapeLabel:GetPropertyChangedSignal("AbsoluteSize"), function()
local shape = GetShape(ShapeManager2.Type)
if shape.AutoChange == false then return end
if string.find(ShapeManager2.Type, "Squircle") then
local foundAt = string.find(ShapeManager2.Type, "Glass") and "Glass" or nil
local foundAt2 = string.find(ShapeManager2.Type, "Outline") and "Outline" or nil
local roundedValue = math.round(shapeLabel.AbsoluteSize.X / shapeImage.UIScale)
local roundedValue2 = math.round(shapeLabel.AbsoluteSize.Y / shapeImage.UIScale)
local radius2 = ShapeManager2.Radius ~= 0 and ShapeManager2.Radius or math.min(roundedValue, roundedValue2) / 2
local radius3 = ShapeManager.Shapes.Squircle.Radius / 1024
local radius22 = radius2 / math.min(roundedValue, roundedValue2)
local shapeName
if roundedValue > roundedValue2 then
if radius22 >= radius3 then
shapeName = "SquircleH" .. (foundAt2 or foundAt or "")
else
shapeName = "Squircle" .. (foundAt2 or foundAt or "")
end
elseif roundedValue < roundedValue2 then
if radius22 >= radius3 then
shapeName = "SquircleV" .. (foundAt2 or foundAt or "")
else
shapeName = "Squircle" .. (foundAt2 or foundAt or "")
end
else
if radius22 >= radius3 then
shapeName = "Circle" .. (foundAt2 or foundAt or "")
else
shapeName = "Squircle" .. (foundAt2 or foundAt or "")
end
end
if shapeName ~= ShapeManager2:GetType() then ShapeManager2:SetType(shapeName) end
end
end)

return shapeLabel, ShapeManager2
end

return ShapeManager
end

function Modules.IconLibrary()
local function IsExploit() return request and true or false end

local function Get(url)
if IsExploit() then
return game:HttpGet(url)
else
local success, success2 = pcall(function() return HttpServiceObject:GetAsync(url) end)
if success then
return success2
else
return ReplicatedStorage:WaitForChild("Request", 9999):InvokeServer({ Url = url })
end
end
end

local function Loadstring(url)
if not IsExploit() and ReplicatedStorage:WaitForChild("Loadstring", 9999) then
return function() return ReplicatedStorage:WaitForChild("Loadstring", 9999):InvokeServer(url) end
else
return loadstring(url)
end
end

local IconLibrary = { IconsType = "lucide", New = nil, IconThemeTag = nil, Icons = Loadstring(Get(ICONS_URL))() }
local function parseIconString(iconString)
if type(iconString) == "string" then
local foundAt = iconString:find(":")
if foundAt then
local substring = iconString:sub(1, foundAt - 1)
local substring2 = iconString:sub(foundAt + 1)
return substring, substring2
end
end
return nil, iconString
end

function IconLibrary.AddIcons(packName, iconsData)
if type(packName) ~= "string" or type(iconsData) ~= "table" then
error("AddIcons: packName must be string, iconsData must be table")
return
end
if not IconLibrary.Icons[packName] then IconLibrary.Icons[packName] = { Icons = {}, Spritesheets = {} } end
for key, iconsDataItem in pairs(iconsData) do
if type(iconsDataItem) == "number" or (type(iconsDataItem) == "string" and iconsDataItem:match("^rbxassetid://")) then
local iconsDataItem2 = iconsDataItem
if type(iconsDataItem) == "number" then iconsDataItem2 = "rbxassetid://" .. tostring(iconsDataItem) end
IconLibrary.Icons[packName].Icons[key] = { Image = iconsDataItem2, ImageRectSize = Vector2.new(0, 0), ImageRectPosition = Vector2.new(0, 0), Parts = nil }
IconLibrary.Icons[packName].Spritesheets[iconsDataItem2] = iconsDataItem2
elseif type(iconsDataItem) == "table" then
if iconsDataItem.Image and iconsDataItem.ImageRectSize and iconsDataItem.ImageRectPosition then
local Image = iconsDataItem.Image
if type(Image) == "number" then Image = "rbxassetid://" .. tostring(Image) end
IconLibrary.Icons[packName].Icons[key] =
{ Image = Image, ImageRectSize = iconsDataItem.ImageRectSize, ImageRectPosition = iconsDataItem.ImageRectPosition, Parts = iconsDataItem.Parts }
if not IconLibrary.Icons[packName].Spritesheets[Image] then IconLibrary.Icons[packName].Spritesheets[Image] = Image end
else
warn("AddIcons: Invalid spritesheet data format for icon '" .. key .. "'")
end
else
warn("AddIcons: Unsupported data type for icon '" .. key .. "': " .. type(iconsDataItem))
end
end
end

function IconLibrary.SetIconsType(iconsType) IconLibrary.IconsType = iconsType end

function IconLibrary.Init(new, iconThemeTag)
IconLibrary.New = new
IconLibrary.IconThemeTag = iconThemeTag
return IconLibrary
end

function IconLibrary.Icon(iconName, iconType, useThemeTag)
useThemeTag = useThemeTag ~= false
local iconString, iconString2 = parseIconString(iconName)
local iconString3 = iconString or iconType or IconLibrary.IconsType
local iconString22 = iconString2
local icon = IconLibrary.Icons[iconString3]
if icon and icon.Icons and icon.Icons[iconString22] then
return { icon.Spritesheets[tostring(icon.Icons[iconString22].Image)], icon.Icons[iconString22] }
elseif icon and icon[iconString22] and string.find(icon[iconString22], "rbxassetid://") then
return useThemeTag and { icon[iconString22], { ImageRectSize = Vector2.new(0, 0), ImageRectPosition = Vector2.new(0, 0) } } or icon[iconString22]
end
return nil
end

function IconLibrary.GetIcon(iconName, iconType) return IconLibrary.Icon(iconName, iconType, false) end

function IconLibrary.Icon2(iconName, iconType, useThemeTag) return IconLibrary.Icon(iconName, iconType, true) end

function IconLibrary.Image(config)
local iconLibraryData = {
Icon = config.Icon or nil,
Type = config.Type,
Colors = config.Colors or { (IconLibrary.IconThemeTag or Color3.new(1, 1, 1)), Color3.new(1, 1, 1) },
Size = config.Size or UDim2.new(0, 24, 0, 24),
IconFrame = nil,
}
local colorParts = {}
for key, colorValue in next, iconLibraryData.Colors do
colorParts[key] = { ThemeTag = typeof(colorValue) == "string" and colorValue, Color = typeof(colorValue) == "Color3" and colorValue }
end
local iconData = IconLibrary.Icon2(iconLibraryData.Icon, iconLibraryData.Type)
if not iconData then
warn("[ WindUI ] Icon not found: " .. tostring(iconLibraryData.Icon))
iconData = { "", { ImageRectSize = Vector2.new(0, 0), ImageRectPosition = Vector2.new(0, 0) } }
end
local foundAt = typeof(iconData) == "string" and string.find(iconData, "rbxassetid://")
local New = IconLibrary.New
or function(className, properties)
local instance = Instance.new(className)
for key, value in properties do
if key ~= "ThemeTag" and key ~= "Parent" then instance[key] = value end
end
instance.Parent = properties.Parent
return instance
end

local imageLabel = New(
"ImageLabel",
{
Size = iconLibraryData.Size,
BackgroundTransparency = 1,
ImageColor3 = colorParts[1].Color or nil,
ThemeTag = colorParts[1].ThemeTag and { ImageColor3 = colorParts[1].ThemeTag },
Image = foundAt and iconData or iconData[1],
ImageRectSize = not foundAt and iconData[2].ImageRectSize or Vector2.new(0, 0),
ImageRectOffset = not foundAt and iconData[2].ImageRectPosition or Vector2.new(0, 0),
}
)
if not foundAt and iconData[2].Parts then
for key, part in next, iconData[2].Parts do
local partIcon = IconLibrary.Icon(part, iconLibraryData.Type)
New(
"ImageLabel",
{
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
ImageColor3 = colorParts[1 + key].Color or nil,
ThemeTag = colorParts[1 + key].ThemeTag and { ImageColor3 = colorParts[1 + key].ThemeTag },
Image = partIcon[1],
ImageRectSize = partIcon[2].ImageRectSize,
ImageRectOffset = partIcon[2].ImageRectPosition,
Parent = imageLabel,
}
)
end
end
iconLibraryData.IconFrame = imageLabel
return iconLibraryData
end

return IconLibrary
end

function Modules.ThemeFallbacks()
return function(creator)
return {
Primary = "Icon",
White = Color3.new(1, 1, 1),
Black = Color3.new(0, 0, 0),
Dialog = "Accent",
Background = "Accent",
BackgroundTransparency = 0,
Hover = "Text",
PanelBackground = "White",
PanelBackgroundTransparency = 0.95,
WindowBackground = "Background",
WindowShadow = "Black",
WindowTopbarTitle = "Text",
WindowTopbarAuthor = "Text",
WindowTopbarIcon = "Icon",
WindowTopbarButtonIcon = "Icon",
WindowSearchBarBackground = "Dialog",
TabBackground = "Hover",
TabBackgroundHover = "Hover",
TabBackgroundHoverTransparency = 0.97,
TabBackgroundActive = "Hover",
TabBackgroundActiveTransparency = 0.93,
TabText = "Text",
TabTextTransparency = 0.3,
TabTextTransparencyActive = 0,
TabTitle = "Text",
TabIcon = "Icon",
TabIconTransparency = 0.4,
TabIconTransparencyActive = 0.1,
TabBorderTransparency = 1,
TabBorderTransparencyActive = 0.75,
TabBorder = "White",
ElementBackground = "Text",
ElementBackgroundTransparency = 0.93,
ElementBackgroundHover = creator:AddColor("ElementBackground", "#ffffff", 0.1),
ElementTitle = "Text",
ElementDesc = "Text",
ElementIcon = "Icon",
PopupBackground = "Background",
PopupBackgroundTransparency = "BackgroundTransparency",
PopupTitle = "Text",
PopupContent = "Text",
PopupIcon = "Icon",
DialogBackground = "Dialog",
DialogBackgroundTransparency = "BackgroundTransparency",
DialogTitle = "Text",
DialogContent = "Text",
DialogIcon = "Icon",
Toggle = "Button",
ToggleBar = "White",
Checkbox = "Primary",
CheckboxIcon = "White",
CheckboxBorder = "White",
CheckboxBorderTransparency = 0.75,
SliderIcon = "Icon",
Slider = "Primary",
SliderThumb = "White",
SliderIconFrom = "SliderIcon",
SliderIconTo = "SliderIcon",
ProgressBar = "Primary",
ProgressBarTrack = "Text",
ProgressBarTrackTransparency = 0.9,
ProgressBarText = "Text",
Tooltip = Color3.fromHex("4C4C4C"),
TooltipText = "White",
TooltipSecondary = "Primary",
TooltipSecondaryText = "White",
TabSectionIcon = "Icon",
SectionIcon = "Icon",
SectionExpandIcon = "Icon",
SectionExpandIconTransparency = 0.4,
SectionBox = "Text",
SectionBoxTransparency = 0.95,
SectionBoxBorder = "White",
SectionBoxBorderTransparency = 0.75,
SectionBoxBackground = "Text",
SectionBoxBackgroundTransparency = 0.97,
SearchBarBorder = "White",
SearchBarBorderTransparency = 0.75,
Notification = "Background",
Notification2 = "White",
Notification2Transparency = 0.92,
NotificationTitle = "Text",
NotificationTitleTransparency = 0,
NotificationContent = "Text",
NotificationContentTransparency = 0.4,
NotificationDuration = "White",
NotificationDurationTransparency = 0.95,
NotificationBorder = "White",
NotificationBorderTransparency = 0.75,
DropdownTabBorder = "White",
DropdownTabBackground = "ElementBackground",
DropdownBackground = "Background",
LabelBackground = "White",
LabelBackgroundTransparency = 0.95,
ViewportBackground = "ElementBackground",
ViewportBackgroundTransparency = "ElementBackgroundTransparency",
}
end
end

function Modules.Creator()
local LocalizationService = safeCloneref(game:GetService("LocalizationService"))
local ShapeManager = Modules.load("ShapeManager")
local heartbeat = RunService.Heartbeat
local iconLibrary = Modules.load("IconLibrary")
iconLibrary.SetIconsType("lucide")
local renderSignal
local Creator
Creator = {
Font = "rbxassetid://12187365364",
Localization = nil,
CanDraggable = true,
Theme = nil,
Themes = nil,
Icons = iconLibrary,
Signals = {},
Threads = {},
Objects = {},
LocalizationObjects = {},
UIScale = 1,
FontObjects = {},
Language = string.match(LocalizationService.SystemLocaleId, "^[a-z]+"),
Request = http_request or (syn and syn.request) or request,
DefaultProperties = {
ScreenGui = { ResetOnSpawn = false, ZIndexBehavior = "Sibling" },
CanvasGroup = { BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) },
Frame = { BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) },
TextLabel = { BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Text = "", RichText = true, TextColor3 = Color3.new(1, 1, 1), TextSize = 14 },
TextButton = { BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Text = "", AutoButtonColor = false, TextColor3 = Color3.new(1, 1, 1), TextSize = 14 },
TextBox = { BackgroundColor3 = Color3.new(1, 1, 1), BorderColor3 = Color3.new(0, 0, 0), ClearTextOnFocus = false, Text = "", TextColor3 = Color3.new(0, 0, 0), TextSize = 14 },
ImageLabel = { BackgroundTransparency = 1, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 },
ImageButton = { BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, AutoButtonColor = false },
UIListLayout = { SortOrder = "LayoutOrder" },
ScrollingFrame = { ScrollBarImageTransparency = 1, BorderSizePixel = 0 },
VideoFrame = { BorderSizePixel = 0 },
},
Colors = { Red = "#e53935", Orange = "#f57c00", Green = "#43a047", Blue = "#039be5", White = "#ffffff", Grey = "#484848" },
ThemeFallbacks = nil,
ThemeChangeCallbacks = {},
}
function Creator.Init(self)
renderSignal = self
Creator.ThemeFallbacks = Modules.load("ThemeFallbacks")(Creator)
Creator.UIScale = self.UIScale
ShapeManager:Init(Creator)
end

function Creator.AddSignal(signal, callback)
local connection = signal:Connect(callback)
local signals = Creator.Signals
signals[#signals + 1] = connection
if #signals > (Creator.SignalMark or 512) then
local signals2 = {}
for index, signal2 in ipairs(signals) do
if signal2.Connected then signals2[#signals2 + 1] = signal2 end
end
Creator.Signals = signals2
Creator.SignalMark = math.max(512, #signals2 * 2)
end
return connection
end

function Creator.DisconnectAll()
local signals = Creator.Signals
Creator.Signals = {}
for index = #signals, 1, -1 do
signals[index]:Disconnect()
end
end

function Creator.SafeCallback(callback, ...)
if not callback then return end
local thread = coroutine.running()
local previous = Creator.Threads[thread]
Creator.Threads[thread] = true
local success, success2 = pcall(callback, ...)
Creator.Threads[thread] = previous
if not success then
if renderSignal and renderSignal.Window and renderSignal.Window.Debug then
local foundAt, foundAt2 = success2:find(":%d+: ")
warn("[ WindUI: DEBUG Mode ] " .. success2)
return renderSignal:Notify({ Title = "DEBUG Mode: Error", Content = not foundAt2 and success2 or success2:sub(foundAt2 + 1), Duration = 8 })
end
end
end

function Creator.Gradient(gradientStops, gradientProperties)
if renderSignal and renderSignal.Gradient then return renderSignal:Gradient(gradientStops, gradientProperties) end
local colorKeypoints = {}
local transparencyKeypoints = {}
for key, stop in next, gradientStops do
local number = tonumber(key)
if number then
number = math.clamp(number / 100, 0, 1)
table.insert(colorKeypoints, ColorSequenceKeypoint.new(number, stop.Color))
table.insert(transparencyKeypoints, NumberSequenceKeypoint.new(number, stop.Transparency or 0))
end
end
table.sort(colorKeypoints, function(left, right) return left.Time < right.Time end)
table.sort(transparencyKeypoints, function(left, right) return left.Time < right.Time end)
if #colorKeypoints < 2 then error("ColorSequence requires at least 2 keypoints") end
local creatorData = { Color = ColorSequence.new(colorKeypoints), Transparency = NumberSequence.new(transparencyKeypoints) }
if gradientProperties then
for key, propertyValue in pairs(gradientProperties) do
creatorData[key] = propertyValue
end
end
return creatorData
end

function Creator.SetTheme(theme)
local theme2 = Creator.Theme
Creator.Theme = theme
Creator.UpdateTheme(nil, false)
for _, themeCallback in next, Creator.ThemeChangeCallbacks do
Creator.SafeCallback(themeCallback, theme, theme2)
end
end

function Creator.AddFontObject(textObject)
Creator.FontObjects[textObject] = textObject
textObject.FontFace = Font.new(Creator.Font, textObject.FontFace.Weight, textObject.FontFace.Style)
textObject.Destroying:Once(function() Creator.FontObjects[textObject] = nil end)
end

function Creator.UpdateFont(font)
Creator.Font = font
for _, textObject in next, Creator.FontObjects do
textObject.FontFace = Font.new(font, textObject.FontFace.Weight, textObject.FontFace.Style)
end
end

function Creator.GetThemeProperty(property, theme)
local function getValue(themeKey, themeTable)
local themeTableItem = themeTable[themeKey]
if themeTableItem == nil then return nil end
if typeof(themeTableItem) == "string" and string.sub(themeTableItem, 1, 1) == "#" then return Color3.fromHex(themeTableItem) end
if typeof(themeTableItem) == "Color3" then return themeTableItem end
if typeof(themeTableItem) == "number" then return themeTableItem end
if typeof(themeTableItem) == "table" and themeTableItem.Color and themeTableItem.Transparency then return themeTableItem end
if typeof(themeTableItem) == "function" then return themeTableItem(themeTable) end
return themeTableItem
end

local themeValue = getValue(property, theme)
if themeValue ~= nil then
if typeof(themeValue) == "string" and string.sub(themeValue, 1, 1) ~= "#" then
local themeProperty = Creator.GetThemeProperty(themeValue, theme)
if themeProperty ~= nil then return themeProperty end
else
return themeValue
end
end
local themeFallback = Creator.ThemeFallbacks[property]
if themeFallback ~= nil then
if typeof(themeFallback) == "string" and string.sub(themeFallback, 1, 1) ~= "#" then
return Creator.GetThemeProperty(themeFallback, theme)
else
return getValue(property, { [property] = themeFallback })
end
end
themeValue = getValue(property, Creator.Themes.Dark)
if themeValue ~= nil then
if typeof(themeValue) == "string" and string.sub(themeValue, 1, 1) ~= "#" then
local themeProperty = Creator.GetThemeProperty(themeValue, Creator.Themes.Dark)
if themeProperty ~= nil then return themeProperty end
else
return themeValue
end
end
if themeFallback ~= nil then
if typeof(themeFallback) == "string" and string.sub(themeFallback, 1, 1) ~= "#" then
return Creator.GetThemeProperty(themeFallback, Creator.Themes.Dark)
else
return getValue(property, { [property] = themeFallback })
end
end
return nil
end

function Creator.AddThemeObject(themeData, properties, themeProperties)
if Creator.Objects[themeData] then
for key, property in pairs(properties) do
Creator.Objects[themeData].Properties[key] = property
end
else
Creator.Objects[themeData] = { Object = themeData, Properties = properties }
if typeof(themeData) == "Instance" then themeData.Destroying:Once(function() Creator.Objects[themeData] = nil end) end
end
if not themeProperties then Creator.UpdateTheme(themeData, false) end
return themeData
end

function Creator.AddLangObject(textObject)
local localizationObject = Creator.LocalizationObjects[textObject]
if not localizationObject then return end
local object = localizationObject.Object
Creator.SetLangForObject(textObject)
return object
end

function Creator.UpdateTheme(targetObject, isTween, duration, tweenTime, easingStyle, easingDirection)
local function ApplyTheme(objectData)
for key, propertyName in pairs(objectData.Properties or {}) do
local themeProperty = Creator.GetThemeProperty(propertyName, Creator.Theme)
if themeProperty ~= nil then
if typeof(themeProperty) == "Color3" then
local libraryGradient = objectData.Object:FindFirstChild("LibraryGradient")
if libraryGradient then libraryGradient:Destroy() end
if duration then
Creator.Tween(
objectData.Object,
tweenTime or 0.2,
{ [key] = themeProperty },
easingStyle or Enum.EasingStyle.Quint,
easingDirection or Enum.EasingDirection.Out
)
:Play()
elseif isTween then
Creator.Tween(objectData.Object, 0.08, { [key] = themeProperty }):Play()
else
objectData.Object[key] = themeProperty
end
elseif typeof(themeProperty) == "table" and themeProperty.Color and themeProperty.Transparency then
objectData.Object[key] = Color3.new(1, 1, 1)
local libraryGradient = objectData.Object:FindFirstChild("LibraryGradient")
if not libraryGradient then
libraryGradient = Instance.new("UIGradient")
libraryGradient.Name = "LibraryGradient"
libraryGradient.Parent = objectData.Object
end
libraryGradient.Color = themeProperty.Color
libraryGradient.Transparency = themeProperty.Transparency
for key2, themePropertyItem in pairs(themeProperty) do
if key2 ~= "Color" and key2 ~= "Transparency" and libraryGradient[key2] ~= nil then libraryGradient[key2] = themePropertyItem end
end
elseif typeof(themeProperty) == "number" then
if duration then
Creator.Tween(
objectData.Object,
tweenTime or 0.2,
{ [key] = themeProperty },
easingStyle or Enum.EasingStyle.Quint,
easingDirection or Enum.EasingDirection.Out
)
:Play()
elseif isTween then
Creator.Tween(objectData.Object, 0.08, { [key] = themeProperty }):Play()
else
objectData.Object[key] = themeProperty
end
end
else
local libraryGradient = objectData.Object:FindFirstChild("LibraryGradient")
if libraryGradient then libraryGradient:Destroy() end
end
end
end

if targetObject then
local objectData = Creator.Objects[targetObject]
if objectData then ApplyTheme(objectData) end
else
for _, objectData in pairs(Creator.Objects) do
ApplyTheme(objectData)
end
end
end

function Creator.SetThemeTag(self, themeTag1, themeTag2, themeTag3, themeTag)
Creator.AddThemeObject(self, themeTag1)
Creator.UpdateTheme(self, false, true, themeTag2, themeTag3, themeTag)
end

function Creator.SetLangForObject(langForObject)
if Creator.Localization and Creator.Localization.Enabled then
local localizationObject = Creator.LocalizationObjects[langForObject]
if not localizationObject then return end
local object = localizationObject.Object
local translationId = localizationObject.TranslationId
local translation = Creator.Localization.Translations[Creator.Language]
if translation and translation[translationId] then
object.Text = translation[translationId]
else
local translationsEN = Creator.Localization and Creator.Localization.Translations and Creator.Localization.Translations.en or nil
if translationsEN and translationsEN[translationId] then
object.Text = translationsEN[translationId]
else
object.Text = "[" .. translationId .. "]"
end
end
end
end

function Creator.ChangeTranslationKey(self, object, translationKey)
if Creator.Localization and Creator.Localization.Enabled then
local matched = string.match(translationKey, "^" .. Creator.Localization.Prefix .. "(.+)")
if matched then
for index, localizationObject in ipairs(Creator.LocalizationObjects) do
if localizationObject.Object == object then
localizationObject.TranslationId = matched
Creator.SetLangForObject(index)
return
end
end
table.insert(Creator.LocalizationObjects, { TranslationId = matched, Object = object })
Creator.SetLangForObject(#Creator.LocalizationObjects)
end
end
end

function Creator.UpdateLang(language)
if language then Creator.Language = language end
for index = 1, #Creator.LocalizationObjects do
local localizationObject = Creator.LocalizationObjects[index]
if localizationObject.Object and localizationObject.Object.Parent ~= nil then
Creator.SetLangForObject(index)
else
Creator.LocalizationObjects[index] = nil
end
end
end

function Creator.SetLanguage(language)
Creator.Language = language
Creator.UpdateLang()
end

function Creator.Icon(iconName, useThemeTag)
local iconData = iconLibrary.Icon2(iconName, nil, useThemeTag ~= false)
if iconData == nil then return { "", { ImageRectPosition = Vector2.new(0, 0), ImageRectSize = Vector2.new(0, 0) } } end
return iconData
end

function Creator.AddIcons(packName, iconsData) return iconLibrary.AddIcons(packName, iconsData) end

function Creator.New(className, properties, children)
local newInstance = Instance.new(className)
for key, defaultValue in next, Creator.DefaultProperties[className] or {} do
newInstance[key] = defaultValue
end
for key, propertyValue in next, properties or {} do
if key ~= "ThemeTag" then newInstance[key] = propertyValue end
if Creator.Localization and Creator.Localization.Enabled and key == "Text" then
local matched = string.match(propertyValue, "^" .. Creator.Localization.Prefix .. "(.+)")
if matched then
local count = #Creator.LocalizationObjects + 1
Creator.LocalizationObjects[count] = { TranslationId = matched, Object = newInstance }
Creator.SetLangForObject(count)
end
end
end
for _, child in next, children or {} do
child.Parent = newInstance
end
if properties and properties.ThemeTag then Creator.AddThemeObject(newInstance, properties.ThemeTag) end
if properties and properties.FontFace then Creator.AddFontObject(newInstance) end
return newInstance
end

function Creator.Tween(target, duration, goalProperties, style, direction, ...)
return TweenService:Create(target, TweenInfo.new(duration, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out, ...), goalProperties)
end

function Creator.BindRipple(target, radius, canRipple)
local ripple = Creator.New("Frame", {
Name = "Ripple",
AnchorPoint = Vector2.new(0.5, 0.5),
BorderSizePixel = 0,
BackgroundTransparency = 1,
ZIndex = 0,
ThemeTag = { BackgroundColor3 = "Primary" },
Parent = target,
}, { Creator.New("UICorner", { CornerRadius = UDim.new(0, radius) }) })
Creator.AddSignal(target.InputBegan, function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if canRipple and not canRipple() then return end
local size = target.AbsoluteSize
if size.X <= 0 or size.Y <= 0 then return end
local startX = math.clamp((input.Position.X - target.AbsolutePosition.X) / size.X, 0.15, 0.85)
local startY = math.clamp((input.Position.Y - target.AbsolutePosition.Y) / size.Y, 0.25, 0.75)
ripple.Position = UDim2.fromScale(startX, startY)
ripple.Size = UDim2.fromScale(0.3, 0.5)
ripple.BackgroundTransparency = 0.75
Creator.Tween(ripple, 0.3, { Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quad):Play()
Creator.Tween(ripple, 0.45, { BackgroundTransparency = 1 }, Enum.EasingStyle.Sine):Play()
end)
end

function Creator.NewRoundFrame(properties, properties2, properties3, properties4, properties5, config)
return ShapeManager:New(properties, properties2, properties3, properties4, properties5, nil)
end

local New = Creator.New
local Tween = Creator.Tween
function Creator.SetDraggable(canDraggable) Creator.CanDraggable = canDraggable end

function Creator.Drag(dragTarget, dragHandles, onDragChanged, getGhostStyle)
local guid = renderSignal.GenerateGUID()
local dragController
local isDragging = false
local dragStart, startPosition
local input
local Creator2 = { CanDraggable = true }
if not dragHandles or typeof(dragHandles) ~= "table" then dragHandles = { dragTarget } end
local ghost, ghostOrigin, startAbsolute, endPosition
local function getSafeArea()
local screenGui = dragTarget:FindFirstAncestorWhichIsA("ScreenGui")
if not screenGui then return end
if not Creator.SafeArea then
local probe = Instance.new("ScreenGui")
probe.Name = "WindUI/SafeArea"
probe.ResetOnSpawn = false
pcall(function() probe.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets end)
probe.Parent = screenGui.Parent
Creator.SafeArea = probe
end
if Creator.SafeArea.AbsoluteSize.X <= 0 then return screenGui end
return Creator.SafeArea
end

local function clampInside(x, y)
local area = getSafeArea()
if not area then return Vector2.new(x, y) end
local low = area.AbsolutePosition
local high = low + area.AbsoluteSize - dragTarget.AbsoluteSize
return Vector2.new(math.clamp(x, math.min(low.X, high.X), math.max(low.X, high.X)), math.clamp(y, math.min(low.Y, high.Y), math.max(low.Y, high.Y)))
end

local function offsetPosition(position, move)
return UDim2.new(position.X.Scale, position.X.Offset + move.X, position.Y.Scale, position.Y.Offset + move.Y)
end

local isWatching, isChecking = false, false
local function keepInside()
if isChecking then return end
isChecking = true
task.delay(0.35, function()
isChecking = false
if isDragging or not Creator2.CanDraggable or not dragTarget.Parent then return end
local current = dragTarget.AbsolutePosition
local move = clampInside(current.X, current.Y) - current
if math.abs(move.X) < 1 and math.abs(move.Y) < 1 then return end
local position = offsetPosition(dragTarget.Position, move)
Creator.Tween(dragTarget, 0.3, { Position = position }):Play()
if onDragChanged then onDragChanged(false, nil, position) end
end)
end

local function watchScreen()
if isWatching or not getSafeArea() then return end
isWatching = true
Creator.AddSignal(Creator.SafeArea:GetPropertyChangedSignal("AbsoluteSize"), keepInside)
Creator.AddSignal(Creator.SafeArea:GetPropertyChangedSignal("AbsolutePosition"), keepInside)
end

task.defer(watchScreen)
local function removeGhost()
if not ghost then return end
local oldGhost = ghost
ghost = nil
Creator.Tween(oldGhost, 0.2, { BackgroundTransparency = 1 }):Play()
Creator.Tween(oldGhost.UIStroke, 0.2, { Transparency = 1 }):Play()
task.delay(0.22, function() oldGhost:Destroy() end)
task.delay(0.15, function()
if not ghost then Creator.IsGhostDragging = false end
end)
end

local function createGhost()
local screenGui = dragTarget:FindFirstAncestorWhichIsA("ScreenGui")
if not screenGui then return end
startAbsolute = dragTarget.AbsolutePosition
ghostOrigin = startAbsolute - screenGui.AbsolutePosition
local color, corner
if getGhostStyle then
color, corner = getGhostStyle()
end
color = color or Creator.GetThemeProperty("Primary", Creator.Theme) or Color3.new(1, 1, 1)
local rotation = 0
if typeof(color) == "table" then
rotation = color.Rotation or 0
color = color.Color
end
if typeof(color) == "Color3" then color = ColorSequence.new(color) end
ghost = Creator.New(
"Frame",
{
Name = "DragGhost",
Parent = screenGui,
ZIndex = 100000,
BorderSizePixel = 0,
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = 1,
Position = UDim2.fromOffset(ghostOrigin.X, ghostOrigin.Y),
Size = UDim2.fromOffset(dragTarget.AbsoluteSize.X, dragTarget.AbsoluteSize.Y),
},
{
Creator.New("UICorner", { CornerRadius = corner or UDim.new(0, 16) }),
Creator.New(
"UIStroke",
{ Color = Color3.new(1, 1, 1), Thickness = 2, Transparency = 1 },
{ Creator.New("UIGradient", { Color = color, Rotation = rotation }) }
),
}
)
Creator.IsGhostDragging = true
Creator.Tween(ghost, 0.15, { BackgroundTransparency = 0.92 }):Play()
Creator.Tween(ghost.UIStroke, 0.15, { Transparency = 0 }):Play()
end

local function update(input2)
if not isDragging or not Creator2.CanDraggable then return end
local delta = input2.Position - dragStart
if not ghost then
if math.abs(delta.X) < 6 and math.abs(delta.Y) < 6 then return end
createGhost()
if not ghost then return end
end
local move = clampInside(startAbsolute.X + delta.X, startAbsolute.Y + delta.Y) - startAbsolute
Creator.Tween(ghost, 0.08, { Position = UDim2.fromOffset(ghostOrigin.X + move.X, ghostOrigin.Y + move.Y) }):Play()
endPosition = offsetPosition(startPosition, move)
end

for _, dragHandle in pairs(dragHandles) do
dragHandle.InputBegan:Connect(function(input2)
if not Creator2.CanDraggable or isDragging then return end
if input2.UserInputType == Enum.UserInputType.MouseButton1 or input2.UserInputType == Enum.UserInputType.Touch then
if renderSignal and renderSignal.CurrentInput and renderSignal.CurrentInput ~= guid then return end
renderSignal.CurrentInput = guid
isDragging = true
input = input2
dragController = dragHandle
dragStart = input2.Position
startPosition = dragTarget.Position
watchScreen()
if onDragChanged and typeof(onDragChanged) == "function" then onDragChanged(true, dragController) end
end
end)
end
Creator.AddSignal(UserInputService.InputChanged, function(input2)
if not isDragging then return end
if renderSignal.CurrentInput and renderSignal.CurrentInput ~= guid then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 then
if input2.UserInputType == Enum.UserInputType.MouseMovement then update(input2) end
elseif input.UserInputType == Enum.UserInputType.Touch then
if input2 == input then update(input2) end
end
end)

Creator.AddSignal(UserInputService.InputEnded, function(input2)
if not isDragging or renderSignal.CurrentInput ~= guid then return end
if input2 == input or (input.UserInputType == Enum.UserInputType.MouseButton1 and input2.UserInputType == Enum.UserInputType.MouseButton1) then
renderSignal.CurrentInput = nil
isDragging = false
input = nil
dragController = nil
local finalPosition = ghost and endPosition
if finalPosition then Creator.Tween(dragTarget, 0.45, { Position = finalPosition }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play() end
removeGhost()
if onDragChanged and typeof(onDragChanged) == "function" then onDragChanged(false, nil, finalPosition) end
end
end)

function Creator2.Set(self, canDraggable)
Creator2.CanDraggable = canDraggable
if not canDraggable then removeGhost() end
end

return Creator2
end

iconLibrary.Init(New, "Icon")
function Creator.SanitizeFilename(fileName)
local matched = fileName:match("([^/]+)$") or fileName
matched = matched:gsub("%.[^%.]+$", "")
matched = matched:gsub("[^%w%-_]", "_")
if #matched > 50 then matched = matched:sub(1, 50) end
return matched
end

function Creator.Image(icon, imageSource, imageName, cornerRadius, folderName, imageType, useThemeTag, isIconThemed)
cornerRadius = cornerRadius or "Temp"
imageSource = Creator.SanitizeFilename(imageSource)
local frame = New(
"Frame",
{ Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1 },
{
New(
"ImageLabel",
{
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
ScaleType = "Crop",
ThemeTag = (iconLibrary.Icon2(icon) or useThemeTag) and { ImageColor3 = imageType and (isIconThemed or "Icon") or nil } or nil,
},
{ New("UICorner", { CornerRadius = UDim.new(0, imageName) }) }
),
}
)
if iconLibrary.Icon2(icon) then
frame.ImageLabel:Destroy()
local iconFrame =
iconLibrary.Image({ Icon = icon, Size = UDim2.new(1, 0, 1, 0), Colors = { (imageType and (isIconThemed or "Icon") or false), "Button" } }).IconFrame
iconFrame.Parent = frame
elseif string.find(icon, "http") and not string.find(icon, "roblox.com") then
local filePath = "WindUI/" .. cornerRadius .. "/assets/." .. folderName .. "-" .. imageSource .. ".png"
local success, success2 = pcall(function()
task.spawn(function()
local body = Creator.Request and Creator.Request({ Url = icon, Method = "GET" }).Body or {}
if not RunService:IsStudio() and writefile then writefile(filePath, body) end
local success, success2 = pcall(getcustomasset, filePath)
if success then
frame.ImageLabel.Image = success2
else
warn(string.format("[ WindUI.Creator ] Failed to load custom asset '%s': %s", filePath, tostring(success2)))
frame:Destroy()
return
end
end)
end)

if not success then
warn("[ WindUI.Creator ]  '" .. identifyexecutor() or "Studio" .. "' doesnt support the URL Images. Error: " .. success2)
frame:Destroy()
end
elseif icon == "" then
frame.Visible = false
else
frame.ImageLabel.Image = icon
end
return frame
end

function Creator.Color3ToHSB(color)
local colorR, colorG, colorB = color.R, color.G, color.B
local maxValue = math.max(colorR, colorG, colorB)
local minValue = math.min(colorR, colorG, colorB)
local maxValue2 = maxValue - minValue
local colorG2 = 0
if maxValue2 ~= 0 then
if maxValue == colorR then
colorG2 = (colorG - colorB) / maxValue2 % 6
elseif maxValue == colorG then
colorG2 = (colorB - colorR) / maxValue2 + 2
else
colorG2 = (colorR - colorG) / maxValue2 + 4
end
colorG2 = colorG2 * 60
else
colorG2 = 0
end
local saturationValue = (maxValue == 0) and 0 or (maxValue2 / maxValue)
local maxValue3 = maxValue
return { h = math.floor(colorG2 + 0.5), s = saturationValue, b = maxValue3 }
end

function Creator.GetPerceivedBrightness(color)
local colorR = color.R
local colorG = color.G
local colorB = color.B
return 0.299 * colorR + 0.587 * colorG + 0.114 * colorB
end

function Creator.GetTextColorForHSB(backgroundColor, threshold)
local hsbColor = Creator.Color3ToHSB(backgroundColor)
local hsbColorH, hsbColorS, hsbColorB = hsbColor.h, hsbColor.s, hsbColor.b
if Creator.GetPerceivedBrightness(backgroundColor) > (threshold or 0.5) then
return Color3.fromHSV(hsbColorH / 360, 0, 0.05)
else
return Color3.fromHSV(hsbColorH / 360, 0, 0.98)
end
end

function Creator.GetAverageColor(config)
local totalRed, totalGreen, totalBlue = 0, 0, 0
local keypoints = config.Color.Keypoints
for index, keypoint in ipairs(keypoints) do
totalRed = totalRed + keypoint.Value.R
totalGreen = totalGreen + keypoint.Value.G
totalBlue = totalBlue + keypoint.Value.B
end
local count = #keypoints
return Color3.new(totalRed / count, totalGreen / count, totalBlue / count)
end

function Creator.GenerateUniqueID(self) return HttpServiceObject:GenerateGUID(false) end

function Creator.OnThemeChange(self, themeCallback)
if typeof(themeCallback) ~= "function" then return end
local guid = HttpServiceObject:GenerateGUID(false)
Creator.ThemeChangeCallbacks[guid] = themeCallback
return { Disconnect = function() Creator.ThemeChangeCallbacks[guid] = nil end }
end

function Creator.AddColor(self, colorInput, transparencyInput, alpha)
alpha = math.clamp(alpha or 1, 0, 1)
if typeof(transparencyInput) == "string" then transparencyInput = Color3.fromHex(transparencyInput) end
return function(theme)
local themeProperty
if typeof(colorInput) == "string" and string.sub(colorInput, 1, 1) ~= "#" then
themeProperty = Creator.GetThemeProperty(colorInput, theme)
elseif typeof(colorInput) == "string" then
themeProperty = Color3.fromHex(colorInput)
else
themeProperty = colorInput
end
if not themeProperty or typeof(themeProperty) ~= "Color3" then return nil end
return Color3.new(
math.clamp(themeProperty.R + transparencyInput.R * alpha, 0, 1),
math.clamp(themeProperty.G + transparencyInput.G * alpha, 0, 1),
math.clamp(themeProperty.B + transparencyInput.B * alpha, 0, 1)
)
end
end

function Creator.GetElementPosition(self, elements, currentIndex, isColumn)
if type(currentIndex) ~= "number" or currentIndex ~= math.floor(currentIndex) then return nil, 1 end
local count = #elements
if count == 0 or currentIndex < 1 or currentIndex > count then return nil, 2 end
local function isDelimiter(elementType)
if elementType == nil then return true end
local typeObject = elementType.__type
return typeObject == "Divider" or typeObject == "Space" or typeObject == "Section"
end

if isDelimiter(elements[currentIndex]) then return nil, 3 end
local function calculate(currentIndex2, totalCount)
if totalCount == 1 then return "Squircle" end
if currentIndex2 == 1 then return isColumn and "SquircleH-TL-TR" or "Squircle-TL-TR" end
if currentIndex2 == totalCount then return isColumn and "SquircleH-BL-BR" or "Squircle-BL-BR" end
return "Square"
end

local startIndex = 1
local endIndex = 0
for index = 1, count do
local element = elements[index]
if isDelimiter(element) then
if currentIndex >= startIndex and currentIndex <= index - 1 then
local indexInGroup = currentIndex - startIndex + 1
return calculate(indexInGroup, endIndex)
end
startIndex = index + 1
endIndex = 0
else
endIndex = endIndex + 1
end
end
if currentIndex >= startIndex and currentIndex <= count then
local groupSize = currentIndex - startIndex + 1
return calculate(groupSize, endIndex)
end
return nil, 4
end

return Creator
end

function Modules.Localization()
local Localization = {}
function Localization.New(self, self2, windUI)
local localization =
{ Enabled = self2.Enabled or false, Translations = self2.Translations or {}, Prefix = self2.Prefix or "loc:", DefaultLanguage = self2.DefaultLanguage or "en" }
windUI.Localization = localization
return localization
end

return Localization
end

function Modules.NotificationManager()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local NotificationManager =
{ Size = UDim2.new(0, 300, 1, -156), SizeLower = UDim2.new(0, 300, 1, -56), UICorner = 18, UIPadding = 14, Holder = nil, NotificationIndex = 0, Notifications = {} }
function NotificationManager.Init(parent)
local NotificationManager2 = { Lower = false }
function NotificationManager2.SetLower(lower)
NotificationManager2.Lower = lower
NotificationManager2.Frame.Size = lower and NotificationManager.SizeLower or NotificationManager.Size
end

NotificationManager2.Frame = New(
"Frame",
{ Position = UDim2.new(1, -29, 0, 56), AnchorPoint = Vector2.new(1, 0), Size = NotificationManager.Size, Parent = parent, BackgroundTransparency = 1 },
{
New("UIListLayout", { HorizontalAlignment = "Center", SortOrder = "LayoutOrder", VerticalAlignment = "Bottom", Padding = UDim.new(0, 8) }),
New("UIPadding", { PaddingBottom = UDim.new(0, 29) }),
}
)
return NotificationManager2
end

function NotificationManager.New(config)
local NotificationManager2 = {
Title = config.Title or "Notification",
Content = config.Content or nil,
Icon = config.Icon or nil,
IconThemed = config.IconThemed,
Background = config.Background,
BackgroundImageTransparency = config.BackgroundImageTransparency,
Duration = config.Duration or 5,
Buttons = config.Buttons or {},
CanClose = config.CanClose ~= false,
UIElements = {},
Closed = false,
}
NotificationManager.NotificationIndex = NotificationManager.NotificationIndex + 1
NotificationManager.Notifications[NotificationManager.NotificationIndex] = NotificationManager2
local iconImage
if NotificationManager2.Icon then
iconImage = Creator.Image(
NotificationManager2.Icon,
NotificationManager2.Title .. ":" .. NotificationManager2.Icon,
0,
config.Window,
"Notification",
NotificationManager2.IconThemed
)
iconImage.Size = UDim2.new(0, 26, 0, 26)
iconImage.Position = UDim2.new(0, NotificationManager.UIPadding, 0, NotificationManager.UIPadding)
end
local imageButton
if NotificationManager2.CanClose then
local closeIcon = Creator.Icon("x")
imageButton = New(
"ImageButton",
{
Image = closeIcon and closeIcon[1],
ImageRectSize = closeIcon and closeIcon[2] and closeIcon[2].ImageRectSize,
ImageRectOffset = closeIcon and closeIcon[2] and closeIcon[2].ImageRectPosition,
BackgroundTransparency = 1,
Size = UDim2.new(0, 16, 0, 16),
Position = UDim2.new(1, -NotificationManager.UIPadding, 0, NotificationManager.UIPadding),
AnchorPoint = Vector2.new(1, 0),
ThemeTag = { ImageColor3 = "Text" },
ImageTransparency = 0.4,
},
{ New(
"TextButton",
{ Size = UDim2.new(1, 8, 1, 8), BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Text = "" }
) }
)
end
local roundFrame = Creator.NewRoundFrame(
NotificationManager.UICorner,
"Squircle",
{ Size = UDim2.new(0, 0, 1, 0), ThemeTag = { ImageTransparency = "NotificationDurationTransparency", ImageColor3 = "NotificationDuration" } }
)
local frame = New(
"Frame",
{
Size = UDim2.new(1, NotificationManager2.Icon and -28 - NotificationManager.UIPadding or 0, 1, 0),
Position = UDim2.new(1, 0, 0, 0),
AnchorPoint = Vector2.new(1, 0),
BackgroundTransparency = 1,
AutomaticSize = "Y",
},
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, NotificationManager.UIPadding),
PaddingLeft = UDim.new(0, NotificationManager.UIPadding),
PaddingRight = UDim.new(0, NotificationManager.UIPadding),
PaddingBottom = UDim.new(0, NotificationManager.UIPadding),
}
),
New(
"TextLabel",
{
AutomaticSize = "Y",
Size = UDim2.new(1, -30 - NotificationManager.UIPadding, 0, 0),
TextWrapped = true,
TextXAlignment = "Left",
RichText = true,
BackgroundTransparency = 1,
TextSize = 18,
ThemeTag = { TextColor3 = "NotificationTitle", TextTransparency = "NotificationTitleTransparency" },
Text = NotificationManager2.Title,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
}
),
New("UIListLayout", { Padding = UDim.new(0, NotificationManager.UIPadding / 3) }),
}
)
if NotificationManager2.Content then
New(
"TextLabel",
{
AutomaticSize = "Y",
Size = UDim2.new(1, 0, 0, 0),
TextWrapped = true,
TextXAlignment = "Left",
RichText = true,
BackgroundTransparency = 1,
TextSize = 15,
ThemeTag = { TextColor3 = "NotificationContent", TextTransparency = "NotificationContentTransparency" },
Text = NotificationManager2.Content,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
Parent = frame,
}
)
end
local roundFrame2 = Creator.NewRoundFrame(
NotificationManager.UICorner,
"Squircle",
{
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.new(2, 0, 1, 0),
AnchorPoint = Vector2.new(0, 1),
AutomaticSize = "Y",
ImageTransparency = 0.05,
ThemeTag = { ImageColor3 = "Notification" },
},
{
Creator.NewRoundFrame(
NotificationManager.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "Notification2", ImageTransparency = "Notification2Transparency" } }
),
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Name = "DurationFrame" },
{ New("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true }, { roundFrame }) }
),
New(
"ImageLabel",
{
Name = "Background",
Image = NotificationManager2.Background,
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
ScaleType = "Crop",
ImageTransparency = NotificationManager2.BackgroundImageTransparency,
},
{ New("UICorner", { CornerRadius = UDim.new(0, NotificationManager.UICorner) }) }
),
frame,
iconImage,
imageButton,
}
)
local frame2 = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), Parent = config.Holder }, { roundFrame2 })
function NotificationManager2.Close(self)
if not NotificationManager2.Closed then
NotificationManager2.Closed = true
Tween(frame2, 0.45, { Size = UDim2.new(1, 0, 0, -8) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(roundFrame2, 0.55, { Position = UDim2.new(2, 0, 1, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
task.wait(0.45)
frame2:Destroy()
end
end

task.spawn(function()
task.wait()
Tween(frame2, 0.45, { Size = UDim2.new(1, 0, 0, roundFrame2.AbsoluteSize.Y) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(roundFrame2, 0.45, { Position = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
if NotificationManager2.Duration then
roundFrame.Size = UDim2.new(0, roundFrame2.DurationFrame.AbsoluteSize.X, 1, 0)
Tween(roundFrame2.DurationFrame.Frame, NotificationManager2.Duration, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut):Play()
task.wait(NotificationManager2.Duration)
NotificationManager2:Close()
end
end)

if imageButton then Creator.AddSignal(imageButton.TextButton.MouseButton1Click, function() NotificationManager2:Close() end) end
return NotificationManager2
end

return NotificationManager
end

function Modules.PlatoboostService()
local cacheLink
local MOD32 = 4294967296
local SHA256_K = {
0x428a2f98,
0x71374491,
0xb5c0fbcf,
0xe9b5dba5,
0x3956c25b,
0x59f111f1,
0x923f82a4,
0xab1c5ed5,
0xd807aa98,
0x12835b01,
0x243185be,
0x550c7dc3,
0x72be5d74,
0x80deb1fe,
0x9bdc06a7,
0xc19bf174,
0xe49b69c1,
0xefbe4786,
0x0fc19dc6,
0x240ca1cc,
0x2de92c6f,
0x4a7484aa,
0x5cb0a9dc,
0x76f988da,
0x983e5152,
0xa831c66d,
0xb00327c8,
0xbf597fc7,
0xc6e00bf3,
0xd5a79147,
0x06ca6351,
0x14292967,
0x27b70a85,
0x2e1b2138,
0x4d2c6dfc,
0x53380d13,
0x650a7354,
0x766a0abb,
0x81c2c92e,
0x92722c85,
0xa2bfe8a1,
0xa81a664b,
0xc24b8b70,
0xc76c51a3,
0xd192e819,
0xd6990624,
0xf40e3585,
0x106aa070,
0x19a4c116,
0x1e376c08,
0x2748774c,
0x34b0bcb5,
0x391c0cb3,
0x4ed8aa4a,
0x5b9cca4f,
0x682e6ff3,
0x748f82ee,
0x78a5636f,
0x84c87814,
0x8cc70208,
0x90befffa,
0xa4506ceb,
0xbef9a3f7,
0xc67178f2,
}
local function stringToHex(inputString)
return string.gsub(inputString, ".", function(character) return string.format("%02x", string.byte(character)) end)
end

local function numberToBytes(number, byteCount)
local bytes = ""
for _ = 1, byteCount do
local lowByte = number % 256
bytes = string.char(lowByte) .. bytes
number = (number - lowByte) / 256
end
return bytes
end

local function bytesToNumber(buffer, offset)
local number = 0
for index = offset, offset + 3 do
number = number * 256 + string.byte(buffer, index)
end
return number
end

local function padMessage(message)
local messageLength = #message
local zeroCount = (64 - (messageLength + 9) % 64) % 64
local lengthBytes = numberToBytes(8 * messageLength, 8)
message = message .. "\128" .. string.rep("\0", zeroCount) .. lengthBytes
assert(#message % 64 == 0)
return message
end

local function createInitialHash() return { 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19 } end

local function processBlock(message, offset, hashState)
local words = {}
for index = 1, 16 do
words[index] = bytesToNumber(message, offset + (index - 1) * 4)
end
for index = 17, 64 do
local word15 = words[index - 15]
local word2 = words[index - 2]
local sigma0 = bit32.bxor(bit32.rrotate(word15, 7), bit32.rrotate(word15, 18), bit32.rshift(word15, 3))
local sigma1 = bit32.bxor(bit32.rrotate(word2, 17), bit32.rrotate(word2, 19), bit32.rshift(word2, 10))
words[index] = (words[index - 16] + sigma0 + words[index - 7] + sigma1) % MOD32
end
local stateA, stateB, stateC, stateD = hashState[1], hashState[2], hashState[3], hashState[4]
local stateE, stateF, stateG, stateH = hashState[5], hashState[6], hashState[7], hashState[8]
for index = 1, 64 do
local bigSigma0 = bit32.bxor(bit32.rrotate(stateA, 2), bit32.rrotate(stateA, 13), bit32.rrotate(stateA, 22))
local majority = bit32.bxor(bit32.band(stateA, stateB), bit32.band(stateA, stateC), bit32.band(stateB, stateC))
local temp2 = (bigSigma0 + majority) % MOD32
local bigSigma1 = bit32.bxor(bit32.rrotate(stateE, 6), bit32.rrotate(stateE, 11), bit32.rrotate(stateE, 25))
local choose = bit32.bxor(bit32.band(stateE, stateF), bit32.band(bit32.bnot(stateE), stateG))
local temp1 = (stateH + bigSigma1 + choose + SHA256_K[index] + words[index]) % MOD32
stateH = stateG
stateG = stateF
stateF = stateE
stateE = (stateD + temp1) % MOD32
stateD = stateC
stateC = stateB
stateB = stateA
stateA = (temp1 + temp2) % MOD32
end
local results = { stateA, stateB, stateC, stateD, stateE, stateF, stateG, stateH }
for index = 1, 8 do
hashState[index] = (hashState[index] + results[index]) % MOD32
end
end

local function sha256(message)
message = padMessage(message)
local hashState = createInitialHash()
for offset = 1, #message, 64 do
processBlock(message, offset, hashState)
end
local digest = ""
for index = 1, 8 do
digest = digest .. numberToBytes(hashState[index], 4)
end
return stringToHex(digest)
end

local jsonEncodeValue
local ESCAPE_MAP = { ["\\"] = "\\", ['"'] = '"', ["\b"] = "b", ["\f"] = "f", ["\n"] = "n", ["\r"] = "r", ["\t"] = "t" }
local UNESCAPE_MAP = { ["/"] = "/" }
for plain, escaped in pairs(ESCAPE_MAP) do
UNESCAPE_MAP[escaped] = plain
end
local function escapeCharacter(character) return "\\" .. (ESCAPE_MAP[character] or string.format("u%04x", character:byte())) end

local function encodeNil() return "null" end

local function encodeTable(tableValue, visited)
local encodedItems = {}
visited = visited or {}
if visited[tableValue] then error("circular reference") end
visited[tableValue] = true
local isArray = rawget(tableValue, 1) ~= nil or next(tableValue) == nil
if isArray then
local itemCount = 0
for key in pairs(tableValue) do
if type(key) ~= "number" then error("invalid table: mixed or invalid key types") end
itemCount = itemCount + 1
end
if itemCount ~= #tableValue then error("invalid table: sparse array") end
for _, item in ipairs(tableValue) do
table.insert(encodedItems, jsonEncodeValue(item, visited))
end
visited[tableValue] = nil
return "[" .. table.concat(encodedItems, ",") .. "]"
end
for key, value in pairs(tableValue) do
if type(key) ~= "string" then error("invalid table: mixed or invalid key types") end
table.insert(encodedItems, jsonEncodeValue(key, visited) .. ":" .. jsonEncodeValue(value, visited))
end
visited[tableValue] = nil
return "{" .. table.concat(encodedItems, ",") .. "}"
end

local function encodeString(text) return '"' .. text:gsub('[%z\1-\31\\"]', escapeCharacter) .. '"' end

local function encodeNumber(number)
if number ~= number or number <= -math.huge or number >= math.huge then error("unexpected number value '" .. tostring(number) .. "'") end
return string.format("%.14g", number)
end

local TYPE_ENCODERS = { ["nil"] = encodeNil, table = encodeTable, string = encodeString, number = encodeNumber, boolean = tostring }
function jsonEncodeValue(value, visited)
local typeName = type(value)
local encoder = TYPE_ENCODERS[typeName]
if encoder then return encoder(value, visited) end
error("unexpected type '" .. typeName .. "'")
end

local function jsonEncode(value) return jsonEncodeValue(value) end

local parseValue
local function createSet(...)
local set = {}
for index = 1, select("#", ...) do
set[select(index, ...)] = true
end
return set
end

local WHITESPACE = createSet(" ", "\t", "\r", "\n")
local DELIMITERS = createSet(" ", "\t", "\r", "\n", "]", "}", ",")
local VALID_ESCAPES = createSet("\\", "/", '"', "b", "f", "n", "r", "t", "u")
local VALID_LITERALS = createSet("true", "false", "null")
local LITERAL_VALUES = { ["true"] = true, ["false"] = false, ["null"] = nil }
local function findChar(text, startPos, charSet, isNegated)
for position = startPos, #text do
if charSet[text:sub(position, position)] ~= isNegated then return position end
end
return #text + 1
end

local function skipWhitespace(text, startPos) return findChar(text, startPos, WHITESPACE, true) end

local function decodeError(text, errorPos, message)
local lineNumber = 1
local columnNumber = 1
for position = 1, errorPos - 1 do
columnNumber = columnNumber + 1
if text:sub(position, position) == "\n" then
lineNumber = lineNumber + 1
columnNumber = 1
end
end
error(string.format("%s at line %d col %d", message, lineNumber, columnNumber))
end

local function codepointToUtf8(codepoint)
local floor = math.floor
if codepoint <= 0x7f then
return string.char(codepoint)
elseif codepoint <= 0x7ff then
return string.char(floor(codepoint / 64) + 192, codepoint % 64 + 128)
elseif codepoint <= 0xffff then
return string.char(floor(codepoint / 4096) + 224, floor(codepoint % 4096 / 64) + 128, codepoint % 64 + 128)
elseif codepoint <= 0x10ffff then
return string.char(floor(codepoint / 262144) + 240, floor(codepoint % 262144 / 4096) + 128, floor(codepoint % 4096 / 64) + 128, codepoint % 64 + 128)
end
error(string.format("invalid unicode codepoint '%x'", codepoint))
end

local function parseUnicodeEscape(hexDigits)
local highValue = tonumber(hexDigits:sub(1, 4), 16)
local lowValue = tonumber(hexDigits:sub(7, 10), 16)
if lowValue then return codepointToUtf8((highValue - 0xd800) * 0x400 + lowValue - 0xdc00 + 0x10000) end
return codepointToUtf8(highValue)
end

local function parseString(text, startPos)
local parsed = ""
local currentPos = startPos + 1
local chunkStart = currentPos
while currentPos <= #text do
local byteValue = text:byte(currentPos)
if byteValue < 32 then
decodeError(text, currentPos, "control character in string")
elseif byteValue == 92 then
parsed = parsed .. text:sub(chunkStart, currentPos - 1)
currentPos = currentPos + 1
local escapeCode = text:sub(currentPos, currentPos)
if escapeCode == "u" then
local hexMatch = text:match("^[dD][89aAbB]%x%x\\u%x%x%x%x", currentPos + 1)
or text:match("^%x%x%x%x", currentPos + 1)
or decodeError(text, currentPos - 1, "invalid unicode escape in string")
parsed = parsed .. parseUnicodeEscape(hexMatch)
currentPos = currentPos + #hexMatch
else
if not VALID_ESCAPES[escapeCode] then decodeError(text, currentPos - 1, "invalid escape char '" .. escapeCode .. "' in string") end
parsed = parsed .. UNESCAPE_MAP[escapeCode]
end
chunkStart = currentPos + 1
elseif byteValue == 34 then
parsed = parsed .. text:sub(chunkStart, currentPos - 1)
return parsed, currentPos + 1
end
currentPos = currentPos + 1
end
decodeError(text, startPos, "expected closing quote for string")
end

local function parseNumber(text, startPos)
local endPos = findChar(text, startPos, DELIMITERS)
local numberText = text:sub(startPos, endPos - 1)
local number = tonumber(numberText)
if not number then decodeError(text, startPos, "invalid number '" .. numberText .. "'") end
return number, endPos
end

local function parseLiteral(text, startPos)
local endPos = findChar(text, startPos, DELIMITERS)
local literal = text:sub(startPos, endPos - 1)
if not VALID_LITERALS[literal] then decodeError(text, startPos, "invalid literal '" .. literal .. "'") end
return LITERAL_VALUES[literal], endPos
end

local function parseArray(text, startPos)
local array = {}
local itemCount = 1
startPos = startPos + 1
while true do
local item
startPos = skipWhitespace(text, startPos)
if text:sub(startPos, startPos) == "]" then
startPos = startPos + 1
break
end
item, startPos = parseValue(text, startPos)
array[itemCount] = item
itemCount = itemCount + 1
startPos = skipWhitespace(text, startPos)
local nextChar = text:sub(startPos, startPos)
startPos = startPos + 1
if nextChar == "]" then break end
if nextChar ~= "," then decodeError(text, startPos, "expected ']' or ','") end
end
return array, startPos
end

local function parseObject(text, startPos)
local object = {}
startPos = startPos + 1
while true do
local key, value
startPos = skipWhitespace(text, startPos)
if text:sub(startPos, startPos) == "}" then
startPos = startPos + 1
break
end
if text:sub(startPos, startPos) ~= '"' then decodeError(text, startPos, "expected string for key") end
key, startPos = parseValue(text, startPos)
startPos = skipWhitespace(text, startPos)
if text:sub(startPos, startPos) ~= ":" then decodeError(text, startPos, "expected ':' after key") end
startPos = skipWhitespace(text, startPos + 1)
value, startPos = parseValue(text, startPos)
object[key] = value
startPos = skipWhitespace(text, startPos)
local nextChar = text:sub(startPos, startPos)
startPos = startPos + 1
if nextChar == "}" then break end
if nextChar ~= "," then decodeError(text, startPos, "expected '}' or ','") end
end
return object, startPos
end

local CHARACTER_PARSERS = { ['"'] = parseString, ["["] = parseArray, ["{"] = parseObject, ["-"] = parseNumber, t = parseLiteral, f = parseLiteral, n = parseLiteral }
for digit = 0, 9 do
CHARACTER_PARSERS[tostring(digit)] = parseNumber
end
function parseValue(text, startPos)
local firstChar = text:sub(startPos, startPos)
local parser = CHARACTER_PARSERS[firstChar]
if parser then return parser(text, startPos) end
decodeError(text, startPos, "unexpected character '" .. firstChar .. "'")
end

local function jsonDecode(text)
if type(text) ~= "string" then error("expected argument of type string, got " .. type(text)) end
local decoded, endPos = parseValue(text, skipWhitespace(text, 1))
endPos = skipWhitespace(text, endPos)
if endPos <= #text then decodeError(text, endPos, "trailing garbage") end
return decoded
end

local encodeJson, decodeJson, hashString = jsonEncode, jsonDecode, sha256
local getHwid = {}
function getHwid.New(serviceId, secret)
local service = serviceId
local secretKey = secret
local useNonce = true
local notify = function(noop) end
repeat
task.wait(1)
until game:IsLoaded()
local isRequesting = false
local setclipboardFunction, requestFunction, char, tostringFunction, sub, time, random, floor, gethwidFunction =
setclipboard or toclipboard,
request or http_request or syn_request,
string.char,
tostring,
string.sub,
os.time,
math.random,
math.floor,
gethwid or function() return safeCloneref(game:GetService("Players")).LocalPlayer.UserId end
local url, cachedLink = "", 0
local apiHost = "https://api.platoboost.app"
local connectivityResponse = requestFunction({ Url = apiHost .. "/public/connectivity", Method = "GET" })
if connectivityResponse.StatusCode ~= 200 and connectivityResponse.StatusCode ~= 429 then apiHost = "https://api.platoboost.net" end
function cacheLink()
if cachedLink + 600 < time() then
local fallbackResponse = requestFunction({
Url = apiHost .. "/public/start",
Method = "POST",
Body = encodeJson({ service = service, identifier = hashString(gethwidFunction()) }),
Headers = { ["Content-Type"] = "application/json", ["User-Agent"] = "Roblox/Exploit" },
})
if fallbackResponse.StatusCode == 200 then
local decoded = decodeJson(fallbackResponse.Body)
if decoded.success == true then
url = decoded.data.url
cachedLink = time()
return true, url
else
notify(decoded.message)
return false, decoded.message
end
elseif fallbackResponse.StatusCode == 429 then
local errorMessage = "you are being rate limited, please wait 20 seconds and try again."
notify(errorMessage)
return false, errorMessage
end
local errorMessage = "Failed to cache link."
notify(errorMessage)
return false, errorMessage
else
return true, url
end
end

cacheLink()
local generateNonce = function()
local nonce = ""
for index = 1, 16 do
nonce = nonce .. char(floor(random() * 26) + 97)
end
return nonce
end

for index = 1, 5 do
local newNonce = generateNonce()
task.wait(0.2)
if generateNonce() == newNonce then
local errorMessage = "platoboost nonce error."
notify(errorMessage)
error(errorMessage)
end
end
local copy = function()
local success, linkOrError = cacheLink()
if success then setclipboardFunction(linkOrError) end
end

local redeemKey = function(key)
local nonce = generateNonce()
local filePath = apiHost .. "/public/redeem/" .. tostringFunction(service)
local requestBody = { identifier = hashString(gethwidFunction()), key = key }
if useNonce then requestBody.nonce = nonce end
local response = requestFunction({ Url = filePath, Method = "POST", Body = encodeJson(requestBody), Headers = { ["Content-Type"] = "application/json" } })
if response.StatusCode == 200 then
local decoded = decodeJson(response.Body)
if decoded.success == true then
if decoded.data.valid == true then
if useNonce then
if decoded.data.hash == hashString("true" .. "-" .. nonce .. "-" .. secretKey) then
return true
else
notify("failed to verify integrity.")
return false
end
else
return true
end
else
notify("key is invalid.")
return false
end
else
if sub(decoded.message, 1, 27) == "unique constraint violation" then
notify("you already have an active key, please wait for it to expire before redeeming it.")
return false
else
notify(decoded.message)
return false
end
end
elseif response.StatusCode == 429 then
notify("you are being rate limited, please wait 20 seconds and try again.")
return false
else
notify("server returned an invalid status code, please try again later.")
return false
end
end

local verify = function(key)
if isRequesting == true then
return false, "A request is already being sent, please slow down."
else
isRequesting = true
end
local nonce = generateNonce()
local filePath = apiHost .. "/public/whitelist/" .. tostringFunction(service) .. "?identifier=" .. hashString(gethwidFunction()) .. "&key=" .. key
if useNonce then filePath = filePath .. "&nonce=" .. nonce end
local response = requestFunction({ Url = filePath, Method = "GET" })
isRequesting = false
if response.StatusCode == 200 then
local decoded = decodeJson(response.Body)
if decoded.success == true then
if decoded.data.valid == true then
if useNonce then
if decoded.data.hash == hashString("true" .. "-" .. nonce .. "-" .. secretKey) then
return true, ""
else
return false, "failed to verify integrity."
end
else
return true
end
else
if sub(key, 1, 4) == "KEY_" then
return true, redeemKey(key)
else
return false, "Key is invalid."
end
end
else
return false, decoded.message
end
elseif response.StatusCode == 429 then
return false, "You are being rate limited, please wait 20 seconds and try again."
else
return false, "Server returned an invalid status code, please try again later."
end
end

local getFlag = function(flagName)
local nonce = generateNonce()
local filePath = apiHost .. "/public/flag/" .. tostringFunction(service) .. "?name=" .. flagName
if useNonce then filePath = filePath .. "&nonce=" .. nonce end
local response = requestFunction({ Url = filePath, Method = "GET" })
if response.StatusCode == 200 then
local decoded = decodeJson(response.Body)
if decoded.success == true then
if useNonce then
if decoded.data.hash == hashString(tostringFunction(decoded.data.value) .. "-" .. nonce .. "-" .. secretKey) then
return decoded.data.value
else
notify("failed to verify integrity.")
return nil
end
else
return decoded.data.value
end
else
notify(decoded.message)
return nil
end
else
return nil
end
end

return { Verify = verify, GetFlag = getFlag, Copy = copy }
end

return getHwid
end

function Modules.PandaService()
local ValidateKey, GetKeyLink, CopyLink
local PandaService = {}
function PandaService.New(serviceID)
local gethwidFunction = gethwid or function() return safeCloneref(game:GetService("Players")).LocalPlayer.UserId end
local requestFunction, setclipboardFunction = request or http_request or syn_request, setclipboard or toclipboard
function ValidateKey(key)
local url = "https://api.pandauth.com/api/v1/keys/validate"
local payload = { ServiceID = serviceID, HWID = tostring(gethwidFunction()), Key = tostring(key) }
local encodedJson = HttpServiceObject:JSONEncode(payload)
local success, success2 = pcall(
function()
return requestFunction({ Url = url, Method = "POST", Headers = { ["User-Agent"] = "Roblox/Exploit", ["Content-Type"] = "application/json" }, Body = encodedJson })
end
)
if success and success2 then
if success2.Success then
local success3, success4 = pcall(function() return HttpServiceObject:JSONDecode(success2.Body) end)
if success3 and success4 then
if success4.Authenticated_Status and success4.Authenticated_Status == "Success" then
return true, "Authenticated"
else
local note = success4.Note or "Unknown reason"
return false, "Authentication failed: " .. note
end
else
return false, "JSON decode error"
end
else
warn(" HTTP request was not successful. Code: " .. tostring(success2.StatusCode) .. " Message: " .. success2.StatusMessage)
return false, "HTTP request failed: " .. success2.StatusMessage
end
else
return false, "Request pcall error"
end
end

function GetKeyLink() return "https://new.pandadevelopment.net/getkey/" .. tostring(serviceID) .. "?hwid=" .. tostring(gethwidFunction()) end

function CopyLink() return setclipboardFunction(GetKeyLink()) end

return { Verify = ValidateKey, Copy = CopyLink }
end

return PandaService
end

function Modules.LuarmorService()
local ValidateKey, CopyLink
local LuarmorService = {}
function LuarmorService.New(scriptId, scriptId2)
local libraryUrl = "https://sdkapi-public.luarmor.net/library.lua"
local luarmorApi = loadstring(game.HttpGet and game:HttpGet(libraryUrl) or HttpServiceObject:GetAsync(libraryUrl))()
local setclipboardFunction = setclipboard or toclipboard
luarmorApi.script_id = scriptId
function ValidateKey(key)
local keyStatus = luarmorApi.check_key(key)
if keyStatus.code == "KEY_VALID" then
return true, "Whitelisted!"
elseif keyStatus.code == "KEY_HWID_LOCKED" then
return false, "Key linked to a different HWID. Please reset it using our bot"
elseif keyStatus.code == "KEY_INCORRECT" then
return false, "Key is wrong or deleted!"
else
return false, "Key check failed:" .. keyStatus.message .. " Code: " .. keyStatus.code
end
end

function CopyLink() setclipboardFunction(tostring(scriptId2)) end

return { Verify = ValidateKey, Copy = CopyLink }
end

return LuarmorService
end

function Modules.JunkieService()
local JunkieService = {}
function JunkieService.New(serviceid, apikey, provider)
local JunkieProtected = JunkieProtected or (getgenv and getgenv().JunkieProtected)
if not JunkieProtected then
warn("[ WindUI ] Junkie SDK (JunkieProtected) is not loaded")
return { Verify = function() return false, "Junkie SDK is not loaded." end, Copy = function() end }
end
JunkieProtected.API_KEY = apikey
JunkieProtected.PROVIDER = provider
JunkieProtected.SERVICE_ID = serviceid
local function ValidateKeyValue(key)
if not key or key == "" then
print("No key provided!")
return false, "No key provided. Please get a key."
end
local isKeylessMode = JunkieProtected.IsKeylessMode()
if isKeylessMode and isKeylessMode.keyless_mode then
print("Keyless mode enabled. Starting script...")
return true, "Keyless mode enabled. Starting script..."
end
local validation = JunkieProtected.ValidateKey({ Key = key })
if validation == "valid" then
print("Key is valid! Starting script...")
if _G.JD_IsPremium then
print("Premium user detected!")
else
print("Standard user")
end
return true, "Key is valid!"
else
local keyLink = JunkieProtected.GetKeyLink()
print("Invalid key!")
return false, "Invalid key. Get one from:" .. keyLink
end
end

local function copyLink()
local keyLink = JunkieProtected.GetKeyLink()
if setclipboard then setclipboard(keyLink) end
end

return { Verify = ValidateKeyValue, Copy = copyLink }
end

return JunkieService
end

function Modules.KeyServices()
return {
platoboost = { Name = "Platoboost", Icon = "rbxassetid://75920162824531", Args = { "ServiceId", "Secret" }, New = Modules.load("PlatoboostService").New },
pandadevelopment = { Name = "Panda Development", Icon = "panda", Args = { "ServiceId" }, New = Modules.load("PandaService").New },
luarmor = { Name = "Luarmor", Icon = "rbxassetid://130918283130165", Args = { "ScriptId", "Discord" }, New = Modules.load("LuarmorService").New },
junkiedevelopment = { Name = "Junkie Development", Icon = "rbxassetid://106310347705078", Args = { "ServiceId", "ApiKey", "Provider" }, New = Modules.load("JunkieService").New },
}
end

function Modules.PackageInfo()
return [[
{
"name": "windui",
"version": "1.6.66",
"main": "./dist/main.lua",
"repository": "https://github.com/Footagesus/WindUI",
"discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
"author": "Footagesus",
"description": "Roblox UI Library for scripts",
"license": "MIT",
"scripts": {
"dev": "bash build/build.sh dev $INPUT_FILE",
"build": "bash build/build.sh build $INPUT_FILE",
"live": "python3 -m http.server 8642",
"watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
"live-build": "concurrently \"npm run live\" \"npm run watch --\"",
"example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
"updater": "python3 updater/main.py"
},
"keywords": [
"ui-library",
"ui-design",
"script",
"script-hub",
"exploiting"
],
"devDependencies": {
"chokidar-cli": "^3.0.0",
"concurrently": "^9.2.0"
}
}
]]
end

function Modules.ButtonComponent()
local ButtonComponent = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function ButtonComponent.New(title, icon, callback, variant, parent, parent2, isFullRounded, cornerRadius)
variant = variant or "Primary"
local radius = cornerRadius or (not isFullRounded and 10 or 999)
local imageLabel
local iconFrame = Creator.Icon(icon)
if icon and icon ~= "" and iconFrame then
imageLabel = New(
"ImageLabel",
{
Image = iconFrame[1],
ImageRectSize = iconFrame[2].ImageRectSize,
ImageRectOffset = iconFrame[2].ImageRectPosition,
Size = UDim2.new(0, 21, 0, 21),
BackgroundTransparency = 1,
ImageColor3 = variant == "White" and Color3.new(0, 0, 0) or nil,
ImageTransparency = variant == "White" and 0.4 or 0,
ThemeTag = { ImageColor3 = variant ~= "White" and "Icon" or nil },
}
)
end
local textButton = New(
"TextButton",
{ Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", Parent = parent, BackgroundTransparency = 1 },
{
Creator.NewRoundFrame(
radius,
"Squircle",
{
ThemeTag = { ImageColor3 = variant ~= "White" and "Button" or nil },
ImageColor3 = variant == "White" and Color3.new(1, 1, 1) or nil,
Size = UDim2.new(1, 0, 1, 0),
Name = "Squircle",
ImageTransparency = variant == "Primary" and 0 or variant == "White" and 0 or 0.9,
}
),
Creator.NewRoundFrame(
radius,
"Squircle",
{ ImageColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 1, 0), Name = "Special", ImageTransparency = variant == "Secondary" and 0.95 or 1 }
),
Creator.NewRoundFrame(
radius,
"Shadow-sm",
{
ImageColor3 = Color3.new(0, 0, 0),
Size = UDim2.new(1, 3, 1, 3),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Name = "Shadow",
ImageTransparency = 1,
Visible = not isFullRounded,
}
),
Creator.NewRoundFrame(
radius,
"SquircleGlass",
{
ThemeTag = { ImageColor3 = "White" },
Size = UDim2.new(1, 1, 1, 1),
ImageTransparency = 0.9,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Name = "Outline",
},
{}
),
Creator.NewRoundFrame(
radius,
"Squircle",
{
Size = UDim2.new(1, 0, 1, 0),
Name = "Frame",
ThemeTag = { ImageColor3 = variant ~= "White" and "Text" or nil },
ImageColor3 = variant == "White" and Color3.new(0, 0, 0) or nil,
ImageTransparency = 1,
},
{
New("UIPadding", { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }),
New("UIListLayout", { FillDirection = "Horizontal", Padding = UDim.new(0, 8), VerticalAlignment = "Center", HorizontalAlignment = "Center" }),
imageLabel,
New(
"TextLabel",
{
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
Text = title or "Button",
ThemeTag = { TextColor3 = (variant ~= "Primary" and variant ~= "White") and "Text" },
TextColor3 = variant == "Primary" and Color3.new(1, 1, 1) or variant == "White" and Color3.new(0, 0, 0) or nil,
AutomaticSize = "XY",
TextSize = 18,
}
),
}
),
}
)
Creator.AddSignal(textButton.MouseEnter, function() Tween(textButton.Frame, 0.047, { ImageTransparency = 0.95 }):Play() end)
Creator.AddSignal(textButton.MouseLeave, function() Tween(textButton.Frame, 0.047, { ImageTransparency = 1 }):Play() end)
Creator.AddSignal(textButton.MouseButton1Click, function()
if parent2 then parent2:Close()() end
if callback then Creator.SafeCallback(callback) end
end)

return textButton
end

return ButtonComponent
end

function Modules.InputComponent()
local InputComponent = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function InputComponent.New(placeholderText, placeholder, parent, inputType, parent2, callback, onlyTitle, clearTextOnFocus, isOutline)
inputType = inputType or "Input"
local cornerRadius = onlyTitle or 10
local imageLabel
local iconFrame = Creator.Icon(placeholder)
if placeholder and placeholder ~= "" and iconFrame then
imageLabel = New(
"ImageLabel",
{
Image = iconFrame[1],
ImageRectSize = iconFrame[2].ImageRectSize,
ImageRectOffset = iconFrame[2].ImageRectPosition,
Size = UDim2.new(0, 21, 0, 21),
BackgroundTransparency = 1,
ThemeTag = { ImageColor3 = "Icon" },
}
)
end
local isTextarea = inputType == "Textarea"
local textBox = New(
"TextBox",
{
BackgroundTransparency = 1,
TextSize = 17,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
Size = UDim2.new(1, imageLabel and -29 or 0, 1, 0),
PlaceholderText = placeholderText,
ClearTextOnFocus = clearTextOnFocus or false,
ClipsDescendants = true,
TextWrapped = isTextarea,
MultiLine = isTextarea,
TextXAlignment = "Left",
TextYAlignment = inputType ~= "Textarea" and "Center" or "Top",
ThemeTag = { PlaceholderColor3 = "PlaceholderText", TextColor3 = "Text" },
}
)
local frame = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 42), Parent = parent, BackgroundTransparency = 1 },
{
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
Creator.NewRoundFrame(cornerRadius, "Squircle", { ThemeTag = { ImageColor3 = "Placeholder" }, Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.85 }),
not isOutline and Creator.NewRoundFrame(
cornerRadius - 1,
"SquircleGlass",
{
ThemeTag = { ImageColor3 = "Outline" },
Size = UDim2.new(1, 1, 1, 1),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
ImageTransparency = 0.8,
}
) or nil,
Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), Name = "Frame", ThemeTag = { ImageColor3 = "LabelBackground", ImageTransparency = "LabelBackgroundTransparency" } },
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, inputType ~= "Textarea" and 0 or 12),
PaddingLeft = UDim.new(0, 12),
PaddingRight = UDim.new(0, 12),
PaddingBottom = UDim.new(0, inputType ~= "Textarea" and 0 or 12),
}
),
New(
"UIListLayout",
{ FillDirection = "Horizontal", Padding = UDim.new(0, 8), VerticalAlignment = inputType ~= "Textarea" and "Center" or "Top", HorizontalAlignment = "Left" }
),
imageLabel,
textBox,
}
),
}
),
}
)
if callback then
Creator.AddSignal(textBox:GetPropertyChangedSignal("Text"), function()
if parent2 then Creator.SafeCallback(parent2, textBox.Text) end
end)
else
Creator.AddSignal(textBox.FocusLost, function()
if parent2 then Creator.SafeCallback(parent2, textBox.Text) end
end)
end
return frame
end

return InputComponent
end

function Modules.DialogWindow()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local DialogWindow = { Holder = nil, Parent = nil }
function DialogWindow.Create(isFullScreen, dialogType, window, windUI, window2)
local DialogWindow2 = { UICorner = 28, UIPadding = 12, Window = window, WindUI = windUI, UIElements = {} }
if isFullScreen then DialogWindow2.UIPadding = 0 end
if isFullScreen then DialogWindow2.UICorner = 26 end
dialogType = dialogType or "Dialog"
if not isFullScreen then
DialogWindow2.UIElements.FullScreen = New(
"Frame",
{
ZIndex = 999,
BackgroundTransparency = 1,
BackgroundColor3 = Color3.fromHex("#000000"),
Size = UDim2.new(1, 0, 1, 0),
Active = false,
Visible = false,
Parent = DialogWindow.Parent or (window and window.UIElements and window.UIElements.Main and window.UIElements.Main.Main),
},
{ New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) }) }
)
end
New(
"ImageLabel",
{
Image = "rbxassetid://8992230677",
ThemeTag = { ImageColor3 = "WindowShadow" },
ImageTransparency = 1,
Size = UDim2.new(1, 100, 1, 100),
Position = UDim2.new(0, -50, 0, -50),
ScaleType = "Slice",
SliceCenter = Rect.new(99, 99, 99, 99),
BackgroundTransparency = 1,
ZIndex = -999999999999999,
Name = "Blur",
}
)
DialogWindow2.UIElements.Main = New(
"Frame",
{ Size = UDim2.new(0, 280, 0, 0), ThemeTag = { BackgroundColor3 = dialogType .. "Background" }, AutomaticSize = "Y", BackgroundTransparency = 1, Visible = false, ZIndex = 99999 },
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, DialogWindow2.UIPadding),
PaddingLeft = UDim.new(0, DialogWindow2.UIPadding),
PaddingRight = UDim.new(0, DialogWindow2.UIPadding),
PaddingBottom = UDim.new(0, DialogWindow2.UIPadding),
}
),
}
)
DialogWindow2.UIElements.MainContainer = Creator.NewRoundFrame(
DialogWindow2.UICorner,
"Squircle",
{
Visible = false,
ImageTransparency = isFullScreen and 0.15 or 0,
Parent = window2 or DialogWindow2.UIElements.FullScreen,
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
AutomaticSize = "XY",
ThemeTag = { ImageColor3 = dialogType .. "Background", ImageTransparency = dialogType .. "BackgroundTransparency" },
ZIndex = 9999,
},
{ DialogWindow2.UIElements.Main }
)
function DialogWindow2.Open(self)
if not isFullScreen then
DialogWindow2.UIElements.FullScreen.Visible = true
DialogWindow2.UIElements.FullScreen.Active = true
end
task.spawn(function()
DialogWindow2.UIElements.MainContainer.Visible = true
if not isFullScreen then Tween(DialogWindow2.UIElements.FullScreen, 0.1, { BackgroundTransparency = 0.65 }):Play() end
Tween(DialogWindow2.UIElements.MainContainer, 0.1, { ImageTransparency = 0 }):Play()
task.spawn(function()
task.wait(0.05)
DialogWindow2.UIElements.Main.Visible = true
end)
end)
end

function DialogWindow2.Close(self)
if not isFullScreen then
Tween(DialogWindow2.UIElements.FullScreen, 0.1, { BackgroundTransparency = 1 }):Play()
DialogWindow2.UIElements.FullScreen.Active = false
task.spawn(function()
task.wait(0.1)
DialogWindow2.UIElements.FullScreen.Visible = false
end)
end
DialogWindow2.UIElements.Main.Visible = false
Tween(DialogWindow2.UIElements.MainContainer, 0.1, { ImageTransparency = 1 }):Play()
task.spawn(function()
task.wait(0.1)
if not isFullScreen then
DialogWindow2.UIElements.FullScreen:Destroy()
else
DialogWindow2.UIElements.MainContainer:Destroy()
end
end)

return function() end
end

return DialogWindow2
end

return DialogWindow
end

function Modules.KeySystem()
local KeySystem = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local NewButtonComponent = Modules.load("ButtonComponent").New
local NewInputComponent = Modules.load("InputComponent").New
function KeySystem.new(config, config2, validatedCallback, onClose)
local dialogWindow = Modules.load("DialogWindow")
local keyDialog = dialogWindow.Create(true, "Popup", config.Window, config.WindUI, config.WindUI.ScreenGui.KeySystem)
local services = {}
local enteredKey
local width = (config.KeySystem.Thumbnail and config.KeySystem.Thumbnail.Width) or 200
local dialogWidth = 430
if config.KeySystem.Thumbnail and config.KeySystem.Thumbnail.Image then dialogWidth = 430 + (width / 2) end
keyDialog.UIElements.Main.AutomaticSize = "Y"
keyDialog.UIElements.Main.Size = UDim2.new(0, dialogWidth, 0, 0)
local iconImage
if config.Icon then
iconImage = Creator.Image(config.Icon, config.Title .. ":" .. config.Icon, 0, "Temp", "KeySystem", config.IconThemed)
iconImage.Size = UDim2.new(0, 24, 0, 24)
iconImage.LayoutOrder = -1
end
local textLabel = New(
"TextLabel",
{
AutomaticSize = "XY",
BackgroundTransparency = 1,
Text = config.KeySystem.Title or config.Title,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
ThemeTag = { TextColor3 = "Text" },
TextSize = 20,
}
)
local keySystemLabel = New(
"TextLabel",
{
AutomaticSize = "XY",
BackgroundTransparency = 1,
Text = "Key System",
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
TextTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
ThemeTag = { TextColor3 = "Text" },
TextSize = 16,
}
)
local frame = New(
"Frame",
{ BackgroundTransparency = 1, AutomaticSize = "XY" },
{ New("UIListLayout", { Padding = UDim.new(0, 14), FillDirection = "Horizontal", VerticalAlignment = "Center" }), iconImage, textLabel }
)
local frame2 = New("Frame", { AutomaticSize = "Y", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 }, { frame, keySystemLabel })
local keyInput = NewInputComponent("Enter Key", "key", nil, "Input", function(text) enteredKey = text end)
local textLabel2
if config.KeySystem.Note and config.KeySystem.Note ~= "" then
textLabel2 = New(
"TextLabel",
{
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
TextXAlignment = "Left",
Text = config.KeySystem.Note,
TextSize = 18,
TextTransparency = 0.4,
ThemeTag = { TextColor3 = "Text" },
BackgroundTransparency = 1,
RichText = true,
TextWrapped = true,
}
)
end
local frame3 = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1 },
{
New(
"Frame",
{ BackgroundTransparency = 1, AutomaticSize = "X", Size = UDim2.new(0, 0, 1, 0) },
{ New("UIListLayout", { Padding = UDim.new(0, 9), FillDirection = "Horizontal" }) }
),
}
)
local imageLabel
if config.KeySystem.Thumbnail and config.KeySystem.Thumbnail.Image then
local textLabel3
if config.KeySystem.Thumbnail.Title then
textLabel3 = New(
"TextLabel",
{
Text = config.KeySystem.Thumbnail.Title,
ThemeTag = { TextColor3 = "Text" },
TextSize = 18,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
BackgroundTransparency = 1,
AutomaticSize = "XY",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
}
)
end
imageLabel = New(
"ImageLabel",
{
Image = config.KeySystem.Thumbnail.Image,
BackgroundTransparency = 1,
Size = UDim2.new(0, width, 1, -12),
Position = UDim2.new(0, 6, 0, 6),
Parent = keyDialog.UIElements.Main,
ScaleType = "Crop",
},
{ textLabel3, New("UICorner", { CornerRadius = UDim.new(0, 20) }) }
)
end
New(
"Frame",
{ Size = UDim2.new(1, imageLabel and -width or 0, 1, 0), Position = UDim2.new(0, imageLabel and width or 0, 0, 0), BackgroundTransparency = 1, Parent = keyDialog.UIElements.Main },
{
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
New("UIListLayout", { Padding = UDim.new(0, 18), FillDirection = "Vertical" }),
frame2,
textLabel2,
keyInput,
frame3,
New("UIPadding", { PaddingTop = UDim.new(0, 16), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), PaddingBottom = UDim.new(0, 16) }),
}
),
}
)
local exitButton = NewButtonComponent("Exit", "log-out", function() keyDialog:Close()() end, "Tertiary", frame3.Frame)
if imageLabel then
exitButton.Parent = imageLabel
exitButton.Size = UDim2.new(0, 0, 0, 42)
exitButton.Position = UDim2.new(0, 10, 1, -10)
exitButton.AnchorPoint = Vector2.new(0, 1)
end
if config.KeySystem.URL then NewButtonComponent("Get key", "key", function() setclipboard(config.KeySystem.URL) end, "Secondary", frame3.Frame) end
if config.KeySystem.API then
local thumbnailWidth = 240
local isOpen = false
local getKeyButton = NewButtonComponent("Get key", "key", nil, "Secondary", frame3.Frame)
local roundFrame = Creator.NewRoundFrame(99, "Squircle", { Size = UDim2.new(0, 1, 1, 0), ThemeTag = { ImageColor3 = "Text" }, ImageTransparency = 0.9 })
New(
"Frame",
{ BackgroundTransparency = 1, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", Parent = getKeyButton.Frame },
{ roundFrame, New("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }) }
)
local iconImage2 = Creator.Image("chevron-down", "chevron-down", 0, "Temp", "KeySystem", true)
iconImage2.Size = UDim2.new(1, 0, 1, 0)
New("Frame", { Size = UDim2.new(0, 21, 0, 21), Parent = getKeyButton.Frame, BackgroundTransparency = 1 }, { iconImage2 })
local roundFrame2 = Creator.NewRoundFrame(
15,
"Squircle",
{ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = "Y", ThemeTag = { ImageColor3 = "Background" } },
{
New("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5) }),
New("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, 5) }),
}
)
local frame4 = New(
"Frame",
{
BackgroundTransparency = 1,
Size = UDim2.new(0, thumbnailWidth, 0, 0),
ClipsDescendants = true,
AnchorPoint = Vector2.new(1, 0),
Parent = getKeyButton,
Position = UDim2.new(1, 0, 1, 15),
},
{ roundFrame2 }
)
New(
"TextLabel",
{
Text = "Select Service",
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
ThemeTag = { TextColor3 = "Text" },
TextTransparency = 0.2,
TextSize = 16,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
TextWrapped = true,
TextXAlignment = "Left",
Parent = roundFrame2,
},
{ New("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }) }
)
for _, serviceEntry in next, config.KeySystem.API do
local service = config.WindUI.Services[serviceEntry.Type]
if service then
local serviceArgs = {}
for _, argName in next, service.Args do
table.insert(serviceArgs, serviceEntry[argName])
end
local service2 = service.New(table.unpack(serviceArgs))
service2.Type = serviceEntry.Type
table.insert(services, service2)
local iconImage3 = Creator.Image(serviceEntry.Icon or service.Icon or "user", serviceEntry.Icon or service.Icon or "user", 0, "Temp", "KeySystem", true)
iconImage3.Size = UDim2.new(0, 24, 0, 24)
local roundFrame3 = Creator.NewRoundFrame(
10,
"Squircle",
{ Size = UDim2.new(1, 0, 0, 0), ThemeTag = { ImageColor3 = "Text" }, ImageTransparency = 1, Parent = roundFrame2, AutomaticSize = "Y" },
{
New("UIListLayout", { FillDirection = "Horizontal", Padding = UDim.new(0, 10), VerticalAlignment = "Center" }),
iconImage3,
New("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }),
New(
"Frame",
{ BackgroundTransparency = 1, Size = UDim2.new(1, -34, 0, 0), AutomaticSize = "Y" },
{
New("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, 5), HorizontalAlignment = "Center" }),
New(
"TextLabel",
{
Text = serviceEntry.Title or service.Name,
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
ThemeTag = { TextColor3 = "Text" },
TextTransparency = 0.05,
TextSize = 18,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
TextWrapped = true,
TextXAlignment = "Left",
}
),
New(
"TextLabel",
{
Text = serviceEntry.Desc or "",
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
ThemeTag = { TextColor3 = "Text" },
TextTransparency = 0.2,
TextSize = 16,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
TextWrapped = true,
Visible = serviceEntry.Desc and true or false,
TextXAlignment = "Left",
}
),
}
),
},
true
)
Creator.AddSignal(roundFrame3.MouseEnter, function() Tween(roundFrame3, 0.08, { ImageTransparency = 0.95 }):Play() end)
Creator.AddSignal(roundFrame3.InputEnded, function() Tween(roundFrame3, 0.08, { ImageTransparency = 1 }):Play() end)
Creator.AddSignal(roundFrame3.MouseButton1Click, function()
service2.Copy()
config.WindUI:Notify({ Title = "Key System", Content = "Key link copied to clipboard.", Image = "key" })
end)
end
end
Creator.AddSignal(getKeyButton.MouseButton1Click, function()
if not isOpen then
Tween(frame4, 0.3, { Size = UDim2.new(0, thumbnailWidth, 0, roundFrame2.AbsoluteSize.Y + 1) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(iconImage2, 0.3, { Rotation = 180 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
else
Tween(frame4, 0.25, { Size = UDim2.new(0, thumbnailWidth, 0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(iconImage2, 0.25, { Rotation = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
isOpen = not isOpen
end)
end
local function handleSuccess(key)
keyDialog:Close()()
writefile((config.Folder or "Temp") .. "/" .. config2 .. ".key", tostring(key))
task.wait(0.4)
validatedCallback(true)
end

local submitButton = NewButtonComponent("Submit", "arrow-right", function()
local keyText = tostring(enteredKey or "empty")
local folder = config.Folder or config.Title
if config.KeySystem.KeyValidator then
local isValid = config.KeySystem.KeyValidator(keyText)
if isValid then
if config.KeySystem.SaveKey then
handleSuccess(keyText)
else
keyDialog:Close()()
task.wait(0.4)
validatedCallback(true)
end
else
config.WindUI:Notify({ Title = "Key System. Error", Content = "Invalid key.", Icon = "triangle-alert" })
end
elseif not config.KeySystem.API then
local foundAt = type(config.KeySystem.Key) == "table" and table.find(config.KeySystem.Key, keyText) or config.KeySystem.Key == keyText
if foundAt then
if config.KeySystem.SaveKey then
handleSuccess(keyText)
else
keyDialog:Close()()
task.wait(0.4)
validatedCallback(true)
end
end
else
local isValid, content
for _, service in next, services do
local success, verifyMessage = service.Verify(keyText)
if success then
isValid, content = true, verifyMessage
break
end
content = verifyMessage
end
if isValid then
handleSuccess(keyText)
else
config.WindUI:Notify({ Title = "Key System. Error", Content = content, Icon = "triangle-alert" })
end
end
end, "Primary", frame3)

submitButton.AnchorPoint = Vector2.new(1, 0.5)
submitButton.Position = UDim2.new(1, 0, 0.5, 0)
keyDialog:Open()
end

return KeySystem
end

function Modules.AcrylicUtils()
local function map(value, inMin, inMax, outMin, outMax) return (value - inMin) * (outMax - outMin) / (inMax - inMin) + outMin end

local function viewportPointToWorld(screenPoint, distance)
local ray = safeCloneref(game:GetService("Workspace")).CurrentCamera:ScreenPointToRay(screenPoint.X, screenPoint.Y)
return ray.Origin + ray.Direction * distance
end

local function getOffset()
local viewportSizeY = safeCloneref(game:GetService("Workspace")).CurrentCamera.ViewportSize.Y
return map(viewportSizeY, 0, 2560, 8, 56)
end

return { viewportPointToWorld, getOffset }
end

function Modules.AcrylicBlur()
local Creator = Modules.load("Creator")
local New = Creator.New
local unpacked, unpacked2 = unpack(Modules.load("AcrylicUtils"))
local folder = Instance.new("Folder", safeCloneref(game:GetService("Workspace")).CurrentCamera)
Creator.AcrylicFolder = folder
local function createAcrylic()
local bodyFrame = New(
"Part",
{
Name = "Body",
Color = Color3.new(0, 0, 0),
Material = Enum.Material.Glass,
Size = Vector3.new(1, 1, 0),
Anchored = true,
CanCollide = false,
Locked = true,
CastShadow = false,
Transparency = 0.98,
},
{ New("SpecialMesh", { MeshType = Enum.MeshType.Brick, Offset = Vector3.new(0, 0, -1E-6) }) }
)
return bodyFrame
end

local function createAcrylicBlur(distance)
local cleanups = {}
distance = distance or 0.001
local positions = { topLeft = Vector2.new(), topRight = Vector2.new(), bottomRight = Vector2.new() }
local acrylic = createAcrylic()
acrylic.Parent = folder
local function updatePositions(size, topLeft)
positions.topLeft = topLeft
positions.topRight = topLeft + Vector2.new(size.X, 0)
positions.bottomRight = topLeft + size
end

local function render()
local currentCamera = safeCloneref(game:GetService("Workspace")).CurrentCamera
if currentCamera then currentCamera = currentCamera.CFrame end
local currentCamera2 = currentCamera
if not currentCamera2 then currentCamera2 = CFrame.new() end
local currentCamera22 = currentCamera2
local topLeft = positions.topLeft
local topRight = positions.topRight
local bottomRight = positions.bottomRight
local topLeftWorld = unpacked(topLeft, distance)
local topRightWorld = unpacked(topRight, distance)
local bottomRightWorld = unpacked(bottomRight, distance)
local magnitude = (topRightWorld - topLeftWorld).Magnitude
local magnitude2 = (topRightWorld - bottomRightWorld).Magnitude
acrylic.CFrame = CFrame.fromMatrix((topLeftWorld + bottomRightWorld) / 2, currentCamera22.XVector, currentCamera22.YVector, currentCamera22.ZVector)
acrylic.Mesh.Scale = Vector3.new(magnitude, magnitude2, 0)
end

local function onChange(frame)
local inset = unpacked2()
local absoluteSize = frame.AbsoluteSize - Vector2.new(inset, inset)
local absolutePosition = frame.AbsolutePosition + Vector2.new(inset / 2, inset / 2)
updatePositions(absoluteSize, absolutePosition)
task.spawn(render)
end

local function renderOnChange()
local currentCamera = safeCloneref(game:GetService("Workspace")).CurrentCamera
if not currentCamera then return end
table.insert(cleanups, currentCamera:GetPropertyChangedSignal("CFrame"):Connect(render))
table.insert(cleanups, currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(render))
table.insert(cleanups, currentCamera:GetPropertyChangedSignal("FieldOfView"):Connect(render))
task.spawn(render)
end

acrylic.Destroying:Connect(function()
for _, cleanup in cleanups do
pcall(function() cleanup:Disconnect() end)
end
end)

renderOnChange()
return onChange, acrylic
end

return function(distance)
local acrylicBlurData = {}
local acrylicBlur, acrylicBlur2 = createAcrylicBlur(distance)
local frame = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) })
Creator.AddSignal(frame:GetPropertyChangedSignal("AbsolutePosition"), function() acrylicBlur(frame) end)
Creator.AddSignal(frame:GetPropertyChangedSignal("AbsoluteSize"), function() acrylicBlur(frame) end)
acrylicBlurData.AddParent = function(parentFrame)
Creator.AddSignal(parentFrame:GetPropertyChangedSignal("Visible"), function() end)
end

acrylicBlurData.SetVisibility = function(visibility) acrylicBlur2.Transparency = visibility and 0.98 or 1 end
acrylicBlurData.Frame = frame
acrylicBlurData.Model = acrylicBlur2
return acrylicBlurData
end
end

function Modules.AcrylicPaint()
local Creator = Modules.load("Creator")
local acrylicBlur = Modules.load("AcrylicBlur")
local New = Creator.New
return function(config)
local acrylicPaintData = {}
acrylicPaintData.Frame = New(
"Frame",
{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0 },
{
New("UICorner", { CornerRadius = UDim.new(0, 8) }),
New(
"Frame",
{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Name = "Background", ThemeTag = { BackgroundColor3 = "AcrylicMain" } },
{ New("UICorner", { CornerRadius = UDim.new(0, 8) }) }
),
New("Frame", { BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, {}),
New(
"ImageLabel",
{
Image = "rbxassetid://9968344105",
ImageTransparency = 0.98,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.new(0, 128, 0, 128),
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
},
{ New("UICorner", { CornerRadius = UDim.new(0, 8) }) }
),
New(
"ImageLabel",
{
Image = "rbxassetid://9968344227",
ImageTransparency = 0.9,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.new(0, 128, 0, 128),
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ThemeTag = { ImageTransparency = "AcrylicNoise" },
},
{ New("UICorner", { CornerRadius = UDim.new(0, 8) }) }
),
New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2 }, {}),
}
)
local acrylicModel
task.wait()
if config.UseAcrylic then
acrylicModel = acrylicBlur()
acrylicModel.Frame.Parent = acrylicPaintData.Frame
acrylicPaintData.Model = acrylicModel.Model
acrylicPaintData.AddParent = acrylicModel.AddParent
acrylicPaintData.SetVisibility = acrylicModel.SetVisibility
end
return acrylicPaintData, acrylicModel
end
end

function Modules.Acrylic()
local Acrylic = { AcrylicBlur = Modules.load("AcrylicBlur"), AcrylicPaint = Modules.load("AcrylicPaint") }
function Acrylic.init()
local depthOfFieldEffect = Instance.new("DepthOfFieldEffect")
depthOfFieldEffect.FarIntensity = 0
depthOfFieldEffect.InFocusRadius = 0.1
depthOfFieldEffect.NearIntensity = 1
local originalEffects = {}
function Acrylic.Enable()
for _, originalEffect in pairs(originalEffects) do
originalEffect.Enabled = false
end
depthOfFieldEffect.Parent = safeCloneref(game:GetService("Lighting"))
end

function Acrylic.Disable()
for _, originalEffect in pairs(originalEffects) do
originalEffect.Enabled = originalEffect.enabled
end
depthOfFieldEffect.Parent = nil
end

local function registerDefaults()
local function register(effect)
if effect:IsA("DepthOfFieldEffect") then originalEffects[effect] = { enabled = effect.Enabled } end
end

for _, childrenItem in pairs(safeCloneref(game:GetService("Lighting")):GetChildren()) do
register(childrenItem)
end
if safeCloneref(game:GetService("Workspace")).CurrentCamera then
for _, childrenItem in pairs(safeCloneref(game:GetService("Workspace")).CurrentCamera:GetChildren()) do
register(childrenItem)
end
end
end

registerDefaults()
Acrylic.Enable()
end

return Acrylic
end

function Modules.Popup()
local Popup = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function Popup.new(config, config2)
local popupData = {
Title = config.Title or "Dialog",
Content = config.Content,
Icon = config.Icon,
IconThemed = config.IconThemed,
Thumbnail = config.Thumbnail,
Buttons = config.Buttons,
IconSize = 22,
}
local dialogWindow = Modules.load("DialogWindow")
local popupDialog = dialogWindow.Create(true, "Popup", config.WindUI.Window, config.WindUI, config2)
local thumbnailWidth = 200
local dialogWidth = 430
if popupData.Thumbnail and popupData.Thumbnail.Image then dialogWidth = 430 + (thumbnailWidth / 2) end
popupDialog.UIElements.Main.AutomaticSize = "Y"
popupDialog.UIElements.Main.Size = UDim2.new(0, dialogWidth, 0, 0)
local iconImage
if popupData.Icon then
iconImage = Creator.Image(popupData.Icon, popupData.Title .. ":" .. popupData.Icon, 0, config.WindUI.Window, "Popup", true, config.IconThemed, "PopupIcon")
iconImage.Size = UDim2.new(0, popupData.IconSize, 0, popupData.IconSize)
iconImage.LayoutOrder = -1
end
local textLabel = New(
"TextLabel",
{
AutomaticSize = "Y",
BackgroundTransparency = 1,
Text = popupData.Title,
TextXAlignment = "Left",
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
ThemeTag = { TextColor3 = "PopupTitle" },
TextSize = 20,
TextWrapped = true,
Size = UDim2.new(1, iconImage and -popupData.IconSize - 14 or 0, 0, 0),
}
)
local frame = New(
"Frame",
{ BackgroundTransparency = 1, AutomaticSize = "XY" },
{ New("UIListLayout", { Padding = UDim.new(0, 14), FillDirection = "Horizontal", VerticalAlignment = "Center" }), iconImage, textLabel }
)
local frame2 = New("Frame", { AutomaticSize = "Y", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 }, { frame })
local textLabel2
if popupData.Content and popupData.Content ~= "" then
textLabel2 = New(
"TextLabel",
{
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
TextXAlignment = "Left",
Text = popupData.Content,
TextSize = 18,
TextTransparency = 0.2,
ThemeTag = { TextColor3 = "PopupContent" },
BackgroundTransparency = 1,
RichText = true,
TextWrapped = true,
}
)
end
local frame3 = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1 },
{ New("UIListLayout", { Padding = UDim.new(0, 9), FillDirection = "Horizontal", HorizontalAlignment = "Right" }) }
)
local imageLabel
if popupData.Thumbnail and popupData.Thumbnail.Image then
local textLabel3
if popupData.Thumbnail.Title then
textLabel3 = New(
"TextLabel",
{
Text = popupData.Thumbnail.Title,
ThemeTag = { TextColor3 = "Text" },
TextSize = 18,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
BackgroundTransparency = 1,
AutomaticSize = "XY",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
}
)
end
imageLabel = New(
"ImageLabel",
{ Image = popupData.Thumbnail.Image, BackgroundTransparency = 1, Size = UDim2.new(0, thumbnailWidth, 1, 0), Parent = popupDialog.UIElements.Main, ScaleType = "Crop" },
{ textLabel3, New("UICorner", { CornerRadius = UDim.new(0, 0) }) }
)
end
New(
"Frame",
{
Size = UDim2.new(1, imageLabel and -thumbnailWidth or 0, 1, 0),
Position = UDim2.new(0, imageLabel and thumbnailWidth or 0, 0, 0),
BackgroundTransparency = 1,
Parent = popupDialog.UIElements.Main,
},
{
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
New("UIListLayout", { Padding = UDim.new(0, 18), FillDirection = "Vertical" }),
frame2,
textLabel2,
frame3,
New("UIPadding", { PaddingTop = UDim.new(0, 16), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), PaddingBottom = UDim.new(0, 16) }),
}
),
}
)
local NewButtonComponent = Modules.load("ButtonComponent").New
for _, buttonData in next, popupData.Buttons do
NewButtonComponent(buttonData.Title, buttonData.Icon, buttonData.Callback, buttonData.Variant, frame3, popupDialog)
end
popupDialog:Open()
return popupData
end

return Popup
end

function Modules.Themes()
return function(creator, isThemed)
return {
Dark = {
Name = "Dark",
Accent = Color3.fromHex("#1c1c25"),
Dialog = Color3.fromHex("#16161d"),
Outline = Color3.fromHex("#FFFFFF"),
Text = Color3.fromHex("#FFFFFF"),
Placeholder = Color3.fromHex("#9a9aac"),
Background = Color3.fromHex("#0e0e13"),
Button = Color3.fromHex("#4b4b5c"),
Icon = Color3.fromHex("#a6a6b8"),
Toggle = Color3.fromHex("#22c55e"),
Slider = Color3.fromHex("#6366f1"),
Checkbox = Color3.fromHex("#6366f1"),
PanelBackground = Color3.fromHex("#FFFFFF"),
PanelBackgroundTransparency = 0.95,
SliderIcon = Color3.fromHex("#8f8fa3"),
Primary = Color3.fromHex("#6366f1"),
LabelBackground = Color3.fromHex("#000000"),
LabelBackgroundTransparency = 0.83,
ElementBackground = Color3.fromHex("#1d1d26"),
ElementBackgroundTransparency = 0,
},
Light = {
Name = "Light",
Accent = Color3.fromHex("#efefef"),
Dialog = Color3.fromHex("#f4f4f5"),
Outline = Color3.fromHex("#ffffff"),
Text = Color3.fromHex("#000000"),
Placeholder = Color3.fromHex("#555555"),
Background = Color3.fromHex("#FFFFFF"),
Button = Color3.fromHex("#18181b"),
Icon = Color3.fromHex("#52525b"),
Toggle = Color3.fromHex("#33C759"),
Slider = Color3.fromHex("#0091FF"),
Checkbox = Color3.fromHex("#0091FF"),
DropdownTabBackground = Color3.fromHex("#bebebe"),
DropdownBackground = Color3.fromHex("#ffffff"),
TabBackground = Color3.fromHex("#ffffff"),
TabBackgroundHover = Color3.fromHex("#f3f3f3"),
TabBackgroundHoverTransparency = 0,
TabBackgroundActive = Color3.fromHex("#efefef"),
TabBackgroundActiveTransparency = 0,
PanelBackground = Color3.fromHex("#efefef"),
PanelBackgroundTransparency = 0,
LabelBackground = Color3.fromHex("#efefef"),
LabelBackgroundTransparency = 0,
ElementBackground = Color3.fromHex("#ffffff"),
ElementBackgroundTransparency = 0,
},
Rose = {
Name = "Rose",
Accent = Color3.fromHex("#be185d"),
Dialog = Color3.fromHex("#4c0519"),
Text = Color3.fromHex("#fdf2f8"),
Placeholder = Color3.fromHex("#d67aa6"),
Background = Color3.fromHex("#1f0308"),
Button = Color3.fromHex("#e95f74"),
Icon = Color3.fromHex("#fb7185"),
ElementBackground = Color3.fromHex("#381E23"),
ElementBackgroundTransparency = 0,
},
Plant = {
Name = "Plant",
Accent = Color3.fromHex("#166534"),
Dialog = Color3.fromHex("#052e16"),
Text = Color3.fromHex("#f0fdf4"),
Placeholder = Color3.fromHex("#4fbf7a"),
Background = Color3.fromHex("#0a1b0f"),
Button = Color3.fromHex("#16a34a"),
Icon = Color3.fromHex("#4ade80"),
ElementBackground = Color3.fromHex("#28342A"),
ElementBackgroundTransparency = 0,
},
Red = {
Name = "Red",
Accent = Color3.fromHex("#991b1b"),
Dialog = Color3.fromHex("#450a0a"),
Text = Color3.fromHex("#fef2f2"),
Placeholder = Color3.fromHex("#d95353"),
Background = Color3.fromHex("#1c0606"),
Button = Color3.fromHex("#dc2626"),
Icon = Color3.fromHex("#ef4444"),
ElementBackground = Color3.fromHex("#322221"),
ElementBackgroundTransparency = 0,
},
Indigo = {
Name = "Indigo",
Accent = Color3.fromHex("#3730a3"),
Dialog = Color3.fromHex("#1e1b4b"),
Text = Color3.fromHex("#f1f5f9"),
Placeholder = Color3.fromHex("#7078d9"),
Background = Color3.fromHex("#0f0a2e"),
Button = Color3.fromHex("#4f46e5"),
Icon = Color3.fromHex("#6366f1"),
ElementBackground = Color3.fromHex("#282543"),
ElementBackgroundTransparency = 0,
},
Sky = {
Name = "Sky",
Accent = Color3.fromHex("#00d4ff"),
Dialog = Color3.fromHex("#0a4d66"),
Text = Color3.fromHex("#e6f7ff"),
Placeholder = Color3.fromHex("#66b3cc"),
Background = Color3.fromHex("#051a26"),
Button = Color3.fromHex("#00a8cc"),
Icon = Color3.fromHex("#2db8d9"),
Toggle = Color3.fromHex("#00d9d9"),
Slider = Color3.fromHex("#00d4ff"),
Checkbox = Color3.fromHex("#00d4ff"),
PanelBackground = Color3.fromHex("#0d3a47"),
PanelBackgroundTransparency = 0.8,
ElementBackground = Color3.fromHex("#172E3B"),
ElementBackgroundTransparency = 0,
},
Violet = {
Name = "Violet",
Accent = Color3.fromHex("#6d28d9"),
Dialog = Color3.fromHex("#3c1361"),
Text = Color3.fromHex("#faf5ff"),
Placeholder = Color3.fromHex("#8f7ee0"),
Background = Color3.fromHex("#1e0a3e"),
Button = Color3.fromHex("#7c3aed"),
Icon = Color3.fromHex("#8b5cf6"),
ElementBackground = Color3.fromHex("#342650"),
ElementBackgroundTransparency = 0,
},
Amber = {
Name = "Amber",
Accent = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#b45309"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#d97706"), Transparency = 0 } },
{ Rotation = 45 }
),
Dialog = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#451a03"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#6b2e05"), Transparency = 0 } },
{ Rotation = 90 }
),
Text = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#fffbeb"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#fff7ed"), Transparency = 0 } },
{ Rotation = 45 }
),
Placeholder = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#d1a326"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#fbbf24"), Transparency = 0 } },
{ Rotation = 45 }
),
Background = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#1c1003"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#3f210d"), Transparency = 0 } },
{ Rotation = 90 }
),
Button = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#d97706"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#f59e0b"), Transparency = 0 } },
{ Rotation = 45 }
),
Icon = Color3.fromHex("#f59e0b"),
Toggle = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#d97706"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#f59e0b"), Transparency = 0 } },
{ Rotation = 45 }
),
Slider = Color3.fromHex("#d97706"),
Checkbox = creator:Gradient(
{ ["0"] = { Color = Color3.fromHex("#d97706"), Transparency = 0 }, ["100"] = { Color = Color3.fromHex("#fbbf24"), Transparency = 0 } },
{ Rotation = 45 }
),
PanelBackground = Color3.fromHex("#FFFFFF"),
PanelBackgroundTransparency = 0.95,
ElementBackground = Color3.fromHex("#3A2E22"),
ElementBackgroundTransparency = 0,
},
Emerald = {
Name = "Emerald",
Accent = Color3.fromHex("#047857"),
Dialog = Color3.fromHex("#022c22"),
Text = Color3.fromHex("#ecfdf5"),
Placeholder = Color3.fromHex("#3fbf8f"),
Background = Color3.fromHex("#011411"),
Button = Color3.fromHex("#059669"),
Icon = Color3.fromHex("#10b981"),
ElementBackground = Color3.fromHex("#202E2A"),
ElementBackgroundTransparency = 0,
},
Midnight = {
Name = "Midnight",
Accent = Color3.fromHex("#1e3a8a"),
Dialog = Color3.fromHex("#0c1e42"),
Text = Color3.fromHex("#dbeafe"),
Placeholder = Color3.fromHex("#2f74d1"),
Background = Color3.fromHex("#0a0f1e"),
Button = Color3.fromHex("#2563eb"),
Primary = Color3.fromHex("#2563eb"),
Icon = Color3.fromHex("#5591f4"),
ElementBackground = Color3.fromHex("#242836"),
ElementBackgroundTransparency = 0,
},
Crimson = {
Name = "Crimson",
Accent = Color3.fromHex("#b91c1c"),
Dialog = Color3.fromHex("#450a0a"),
Text = Color3.fromHex("#fef2f2"),
Placeholder = Color3.fromHex("#6f757b"),
Background = Color3.fromHex("#0c0404"),
Button = Color3.fromHex("#991b1b"),
Icon = Color3.fromHex("#dc2626"),
ElementBackground = Color3.fromHex("#251F1F"),
ElementBackgroundTransparency = 0,
},
MonokaiPro = {
Name = "Monokai Pro",
Accent = Color3.fromHex("#fc9867"),
Dialog = Color3.fromHex("#1e1e1e"),
Text = Color3.fromHex("#fcfcfa"),
Placeholder = Color3.fromHex("#afafaf"),
Background = Color3.fromHex("#191622"),
Button = Color3.fromHex("#ab9df2"),
Icon = Color3.fromHex("#a9dc76"),
ElementBackground = Color3.fromHex("#323039"),
ElementBackgroundTransparency = 0,
Metadata = { PullRequest = 23 },
},
CottonCandy = {
Name = "Cotton Candy",
Accent = Color3.fromHex("#ec4899"),
Dialog = Color3.fromHex("#2d1b3d"),
Text = Color3.fromHex("#fdf2f8"),
Placeholder = Color3.fromHex("#8a5fd3"),
Background = Color3.fromHex("#1a0b2e"),
Button = Color3.fromHex("#d946ef"),
Slider = Color3.fromHex("#d946ef"),
Icon = Color3.fromHex("#06b6d4"),
ElementBackground = Color3.fromHex("#312643"),
ElementBackgroundTransparency = 0,
},
Mellowsi = {
Name = "Mellowsi",
Accent = Color3.fromHex("#342A1E"),
Dialog = Color3.fromHex("#291C13"),
Text = Color3.fromHex("#F5EBDD"),
Placeholder = Color3.fromHex("#9C8A73"),
Background = Color3.fromHex("#1C1002"),
Button = Color3.fromHex("#342A1E"),
Icon = Color3.fromHex("#C9B79C"),
Toggle = Color3.fromHex("#a9873f"),
Slider = Color3.fromHex("#C9A24D"),
Checkbox = Color3.fromHex("#C9A24D"),
ElementBackground = Color3.fromHex("#33291E"),
ElementBackgroundTransparency = 0,
Metadata = { PullRequest = 52 },
},
Rainbow = {
Name = "Rainbow",
Accent = creator:Gradient(
{
["0"] = { Color = Color3.fromHex("#00ff41"), Transparency = 0 },
["33"] = { Color = Color3.fromHex("#00ffff"), Transparency = 0 },
["66"] = { Color = Color3.fromHex("#0080ff"), Transparency = 0 },
["100"] = { Color = Color3.fromHex("#8000ff"), Transparency = 0 },
},
{ Rotation = 45 }
),
Dialog = creator:Gradient(
{
["0"] = { Color = Color3.fromHex("#ff0080"), Transparency = 0 },
["25"] = { Color = Color3.fromHex("#8000ff"), Transparency = 0 },
["50"] = { Color = Color3.fromHex("#0080ff"), Transparency = 0 },
["75"] = { Color = Color3.fromHex("#00ff80"), Transparency = 0 },
["100"] = { Color = Color3.fromHex("#ff8000"), Transparency = 0 },
},
{ Rotation = 135 }
),
Text = Color3.fromHex("#ffffff"),
Placeholder = Color3.fromHex("#00ff80"),
Background = creator:Gradient(
{
["0"] = { Color = Color3.fromHex("#ff0040"), Transparency = 0 },
["20"] = { Color = Color3.fromHex("#ff4000"), Transparency = 0 },
["40"] = { Color = Color3.fromHex("#ffff00"), Transparency = 0 },
["60"] = { Color = Color3.fromHex("#00ff40"), Transparency = 0 },
["80"] = { Color = Color3.fromHex("#0040ff"), Transparency = 0 },
["100"] = { Color = Color3.fromHex("#4000ff"), Transparency = 0 },
},
{ Rotation = 90 }
),
Button = creator:Gradient(
{
["0"] = { Color = Color3.fromHex("#ff0080"), Transparency = 0 },
["25"] = { Color = Color3.fromHex("#ff8000"), Transparency = 0 },
["50"] = { Color = Color3.fromHex("#ffff00"), Transparency = 0 },
["75"] = { Color = Color3.fromHex("#80ff00"), Transparency = 0 },
["100"] = { Color = Color3.fromHex("#00ffff"), Transparency = 0 },
},
{ Rotation = 60 }
),
Icon = Color3.fromHex("#ffffff"),
},
}
end
end

function Modules.LabelComponent()
local LabelComponent = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function LabelComponent.New(text, icon, parent, isPlaceholder, cornerRadius, isOutline)
local radius = cornerRadius or 10
local imageLabel
local iconFrame = Creator.Icon(icon)
if icon and icon ~= "" and iconFrame then
imageLabel = New(
"ImageLabel",
{
Image = iconFrame[1],
ImageRectSize = iconFrame[2].ImageRectSize,
ImageRectOffset = iconFrame[2].ImageRectPosition,
Size = UDim2.new(0, 21, 0, 21),
BackgroundTransparency = 1,
ThemeTag = { ImageColor3 = "Icon" },
}
)
end
local textLabel = New(
"TextLabel",
{
BackgroundTransparency = 1,
TextSize = 17,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
Size = UDim2.new(1, imageLabel and -29 or 0, 1, 0),
TextXAlignment = "Left",
ThemeTag = { TextColor3 = isPlaceholder and "Placeholder" or "Text" },
Text = text,
}
)
local textButton = New(
"TextButton",
{ Size = UDim2.new(1, 0, 0, 42), Parent = parent, BackgroundTransparency = 1, Text = "" },
{
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
Creator.NewRoundFrame(radius, "Squircle", { ThemeTag = { ImageColor3 = "Placeholder" }, Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.85 }),
not isOutline and Creator.NewRoundFrame(
radius,
"SquircleGlass",
{
ThemeTag = { ImageColor3 = "Outline" },
Size = UDim2.new(1, 1, 1, 1),
ImageTransparency = 0.9,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
}
) or nil,
Creator.NewRoundFrame(
radius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), Name = "Frame", ThemeTag = { ImageColor3 = "LabelBackground", ImageTransparency = "LabelBackgroundTransparency" } },
{
New("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
New("UIListLayout", { FillDirection = "Horizontal", Padding = UDim.new(0, 8), VerticalAlignment = "Center", HorizontalAlignment = "Left" }),
imageLabel,
textLabel,
}
),
}
),
}
)
return textButton
end

return LabelComponent
end

function Modules.ScrollSlider()
local ScrollSlider = {}
local Creator = Modules.load("Creator")
local New = Creator.New
function ScrollSlider.New(scrollFrame, parent, parent2, thickness, window)
local frame = New(
"Frame",
{ Size = UDim2.new(0, thickness, 1, 0), BackgroundTransparency = 1, Position = UDim2.new(1, 0, 0, 0), AnchorPoint = Vector2.new(1, 0), Parent = parent, ZIndex = 999, Active = true }
)
local roundFrame =
Creator.NewRoundFrame(thickness / 2, "Squircle", { Size = UDim2.new(1, 0, 0, 0), ImageTransparency = 1, ThemeTag = { ImageColor3 = "Text" }, Parent = frame })
local frame2 = New(
"Frame",
{
Size = UDim2.new(1, 12, 1, 12),
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 1,
Active = true,
ZIndex = 999,
Parent = roundFrame,
}
)
local inputId = Creator:GenerateUniqueID()
local isDragging = false
local connection, connection2
local function UpdateVisuals()
local absoluteCanvasSizeY = scrollFrame.AbsoluteCanvasSize.Y
local absoluteWindowSizeY = scrollFrame.AbsoluteWindowSize.Y
if absoluteCanvasSizeY <= absoluteWindowSizeY then
roundFrame.Visible = false
return
end
roundFrame.Visible = true
local clampValue = math.clamp(absoluteWindowSizeY / absoluteCanvasSizeY, 0.05, 1)
roundFrame.Size = UDim2.new(1, 0, clampValue, 0)
local absoluteCanvasSizeY2 = absoluteCanvasSizeY - absoluteWindowSizeY
local thumbScale = 1 - clampValue
if absoluteCanvasSizeY2 > 0 then
local canvasPositionY = scrollFrame.CanvasPosition.Y / absoluteCanvasSizeY2
roundFrame.Position = UDim2.new(0, 0, math.clamp(canvasPositionY * thumbScale, 0, thumbScale), 0)
else
roundFrame.Position = UDim2.new(0, 0, 0, 0)
end
end

local lastScroll = 0
local isShown = false
local function ShowWhileScrolling()
lastScroll = os.clock()
if isShown then return end
isShown = true
Creator.Tween(roundFrame, 0.15, { ImageTransparency = 0.6 }):Play()
task.spawn(function()
while isDragging or os.clock() - lastScroll < 0.8 do
task.wait(0.2)
end
isShown = false
Creator.Tween(roundFrame, 0.4, { ImageTransparency = 1 }):Play()
end)
end

local function StopDrag()
if window.CurrentInput == inputId then window.CurrentInput = nil end
isDragging = false
scrollFrame.ScrollingEnabled = true
if connection then connection:Disconnect() end
if connection2 then connection2:Disconnect() end
end

Creator.AddSignal(frame2.InputBegan, function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if isDragging then return end
if window.CurrentInput and window.CurrentInput ~= inputId then return end
window.CurrentInput = inputId
isDragging = true
ShowWhileScrolling()
scrollFrame.ScrollingEnabled = false
local positionY = input.Position.Y
local canvasPositionY = scrollFrame.CanvasPosition.Y
connection = Creator.AddSignal(UserInputService.InputChanged, function(input2)
if input2.UserInputType == Enum.UserInputType.MouseMovement or input2.UserInputType == Enum.UserInputType.Touch then
local positionY2 = input2.Position.Y - positionY
local absoluteCanvasSizeY = scrollFrame.AbsoluteCanvasSize.Y
local absoluteWindowSizeY = scrollFrame.AbsoluteWindowSize.Y
local maxValue = math.max(absoluteCanvasSizeY - absoluteWindowSizeY, 0)
local absoluteSizeY = frame.AbsoluteSize.Y
local absoluteSizeY2 = roundFrame.AbsoluteSize.Y
local maxValue2 = math.max(absoluteSizeY - absoluteSizeY2, 1)
local positionY22 = positionY2 * (maxValue / maxValue2)
scrollFrame.CanvasPosition = Vector2.new(scrollFrame.CanvasPosition.X, math.clamp(canvasPositionY + positionY22, 0, maxValue))
end
end)

connection2 = Creator.AddSignal(UserInputService.InputEnded, function(input2)
if input2.UserInputType == input.UserInputType then
if window.CurrentInput and window.CurrentInput ~= inputId then return end
window.CurrentInput = nil
StopDrag()
end
end)
end)

Creator.AddSignal(scrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"), UpdateVisuals)
Creator.AddSignal(scrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"), UpdateVisuals)
Creator.AddSignal(scrollFrame:GetPropertyChangedSignal("CanvasPosition"), UpdateVisuals)
UpdateVisuals()
Creator.AddSignal(scrollFrame:GetPropertyChangedSignal("CanvasPosition"), ShowWhileScrolling)
return frame
end

return ScrollSlider
end

function Modules.Tag()
local Tag = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function Tag.New(self, config, parent)
local Tag2 = {
Title = config.Title or "Tag",
Icon = config.Icon,
Color = config.Color or Color3.fromHex("#315dff"),
Radius = config.Radius or 999,
Border = config.Border or false,
TagFrame = nil,
Height = 26,
Padding = 10,
TextSize = 14,
IconSize = 16,
}
local iconImage
if Tag2.Icon then
iconImage = Creator.Image(Tag2.Icon, Tag2.Icon, 0, config.Window, "Tag", false)
iconImage.Size = UDim2.new(0, Tag2.IconSize, 0, Tag2.IconSize)
iconImage.ImageLabel.ImageColor3 = typeof(Tag2.Color) == "Color3" and Creator.GetTextColorForHSB(Tag2.Color)
or typeof(Tag2.Color) == "string" and (Creator.GetTextColorForHSB(Creator.GetThemeProperty(Tag2.Color, Creator.Theme)))
end
local textLabel = New(
"TextLabel",
{
BackgroundTransparency = 1,
AutomaticSize = "XY",
TextSize = Tag2.TextSize,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
Text = Tag2.Title,
TextColor3 = typeof(Tag2.Color) == "Color3" and Creator.GetTextColorForHSB(Tag2.Color)
or typeof(Tag2.Color) == "string" and (Creator.GetTextColorForHSB(Creator.GetThemeProperty(Tag2.Color, Creator.Theme))),
LayoutOrder = 9999,
}
)
local uiGradient
if typeof(Tag2.Color) == "table" then
uiGradient = New("UIGradient")
for key, colorValue in next, Tag2.Color do
uiGradient[key] = colorValue
end
textLabel.TextColor3 = Creator.GetTextColorForHSB(Creator.GetAverageColor(uiGradient))
if iconImage then iconImage.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(Creator.GetAverageColor(uiGradient)) end
end
local roundFrame = Creator.NewRoundFrame(
Tag2.Radius,
"Squircle",
{
AutomaticSize = "X",
Size = UDim2.new(0, 0, 0, Tag2.Height),
Parent = parent,
ImageColor3 = typeof(Tag2.Color) == "Color3" and Tag2.Color or typeof(Tag2.Color) == "table" and Color3.new(1, 1, 1) or nil,
ThemeTag = typeof(Tag2.Color) == "string" and { ImageColor3 = Tag2.Color },
},
{
uiGradient,
Creator.NewRoundFrame(
Tag2.Radius + 1,
"SquircleGlass",
{ Size = UDim2.new(1, 1, 1, 1), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ThemeTag = { ImageColor3 = "White" }, ImageTransparency = 0.75 }
),
New(
"Frame",
{ Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", Name = "Content", BackgroundTransparency = 1 },
{
iconImage,
textLabel,
New("UIPadding", { PaddingLeft = UDim.new(0, Tag2.Padding), PaddingRight = UDim.new(0, Tag2.Padding) }),
New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", Padding = UDim.new(0, Tag2.Padding / 1.5) }),
}
),
}
)
function Tag2.SetTitle(self2, title)
Tag2.Title = title
textLabel.Text = title
return Tag2
end

function Tag2.SetColor(self2, newColor)
Tag2.Color = newColor
if typeof(newColor) == "table" then
local averageColor = Creator.GetAverageColor(newColor)
Tween(textLabel, 0.06, { TextColor3 = Creator.GetTextColorForHSB(averageColor) }):Play()
local uiGradient2 = roundFrame:FindFirstChildOfClass("UIGradient") or New("UIGradient", { Parent = roundFrame })
for key, colorValue in next, newColor do
uiGradient2[key] = colorValue
end
Tween(roundFrame, 0.06, { ImageColor3 = Color3.new(1, 1, 1) }):Play()
else
if uiGradient then uiGradient:Destroy() end
Tween(textLabel, 0.06, { TextColor3 = Creator.GetTextColorForHSB(newColor) }):Play()
if iconImage then Tween(iconImage.ImageLabel, 0.06, { ImageColor3 = Creator.GetTextColorForHSB(newColor) }):Play() end
Tween(roundFrame, 0.06, { ImageColor3 = newColor }):Play()
end
return Tag2
end

function Tag2.SetIcon(self2, icon)
Tag2.Icon = icon
if iconImage then
iconImage:Destroy()
iconImage = nil
end
if icon then
iconImage = Creator.Image(icon, icon, 0, config.Window, "Tag", false)
iconImage.Size = UDim2.new(0, Tag2.IconSize, 0, Tag2.IconSize)
iconImage.Parent = roundFrame:FindFirstChild("Content")
if typeof(Tag2.Color) == "Color3" then
iconImage.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(Tag2.Color)
elseif typeof(Tag2.Color) == "table" then
iconImage.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(Creator.GetAverageColor(uiGradient))
end
end
return Tag2
end

function Tag2.Destroy(self2)
roundFrame:Destroy()
return Tag2
end

Creator:OnThemeChange(function(themeName, themeData)
textLabel.TextColor3 = Creator.GetTextColorForHSB(Creator.GetThemeProperty(Tag2.Color, Creator.Theme))
iconImage.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(Creator.GetThemeProperty(Tag2.Color, Creator.Theme))
end)

return Tag2
end

return Tag
end

function Modules.ConfigManager()
local parserData
local ConfigManager
ConfigManager = {
Folder = nil,
Path = nil,
Configs = {},
Parser = {
Colorpicker = {
Save = function(config) return { __type = config.__type, value = config.Default:ToHex(), transparency = config.Transparency or nil } end,
Load = function(element, data)
if element and element.Update then element:Update(Color3.fromHex(data.value), data.transparency or nil) end
end,
},
Dropdown = {
Save = function(config) return { __type = config.__type, value = config.Value } end,
Load = function(element, data)
if element and element.Select then element:Select(data.value) end
end,
},
Input = {
Save = function(config) return { __type = config.__type, value = config.Value } end,
Load = function(element, data)
if element and element.Set then element:Set(data.value) end
end,
},
Keybind = {
Save = function(config) return { __type = config.__type, value = config.Value } end,
Load = function(element, data)
if element and element.Set then element:Set(data.value) end
end,
},
Slider = {
Save = function(config) return { __type = config.__type, value = config.Value.Default } end,
Load = function(element, data)
if element and element.Set then element:Set(tonumber(data.value)) end
end,
},
Toggle = {
Save = function(config) return { __type = config.__type, value = config.Value } end,
Load = function(element, data)
if element and element.Set then element:Set(data.value) end
end,
},
},
}
function ConfigManager.Init(self, window)
if not window.Folder then
warn("[ WindUI.ConfigManager ] Window.Folder is not specified.")
return false
end
if RunService:IsStudio() or not writefile then
warn("[ WindUI.ConfigManager ] The config system doesn't work in the studio.")
return false
end
parserData = window
ConfigManager.Folder = parserData.Folder
ConfigManager.Path = "WindUI/" .. tostring(ConfigManager.Folder) .. "/config/"
if not isfolder(ConfigManager.Path) then makefolder(ConfigManager.Path) end
local allConfigs = ConfigManager:AllConfigs()
for _, configName in next, allConfigs do
if isfile and readfile and isfile(configName .. ".json") then ConfigManager.Configs[configName] = readfile(configName .. ".json") end
end
return ConfigManager
end

function ConfigManager.SetPath(self, path)
if not path then
warn("[ WindUI.ConfigManager ] Custom path is not specified.")
return false
end
ConfigManager.Path = path
if not path:match("/$") then ConfigManager.Path = path .. "/" end
if not isfolder(ConfigManager.Path) then makefolder(ConfigManager.Path) end
return true
end

function ConfigManager.CreateConfig(self, configName, autoLoad)
local ConfigManager2 = { Path = ConfigManager.Path .. configName .. ".json", Elements = {}, CustomData = {}, AutoLoad = autoLoad or false, Version = 1.2 }
if not configName then return false, "No config file is selected" end
function ConfigManager2.SetAsCurrent(self2) parserData:SetCurrentConfig(ConfigManager2) end

function ConfigManager2.Register(self2, flagName, element) ConfigManager2.Elements[flagName] = element end

function ConfigManager2.Set(self2, self3, dataKey) ConfigManager2.CustomData[self3] = dataKey end

function ConfigManager2.Get(self2, dataKey) return ConfigManager2.CustomData[dataKey] end

function ConfigManager2.SetAutoLoad(self2, autoLoad2) ConfigManager2.AutoLoad = autoLoad2 end

function ConfigManager2.Save(self2)
if parserData.PendingFlags then
for key, pendingElement in next, parserData.PendingFlags do
ConfigManager2:Register(key, pendingElement)
end
end
local configManagerData = { __version = ConfigManager2.Version, __elements = {}, __autoload = ConfigManager2.AutoLoad, __custom = ConfigManager2.CustomData }
for key, element in next, ConfigManager2.Elements do
if ConfigManager.Parser[element.__type] then configManagerData.__elements[tostring(key)] = ConfigManager.Parser[element.__type].Save(element) end
end
local encodedJson = HttpServiceObject:JSONEncode(configManagerData)
if writefile then writefile(ConfigManager2.Path, encodedJson) end
return configManagerData
end

function ConfigManager2.Load(self2)
if isfile and not isfile(ConfigManager2.Path) then return false, "Config file does not exist" end
local success, success2 = pcall(function()
local readfileFunction = readfile or function()
warn("[ WindUI.ConfigManager ] The config system doesn't work in the studio.")
return nil
end

return HttpServiceObject:JSONDecode(readfileFunction(ConfigManager2.Path))
end)

if not success then return false, "Failed to parse config file" end
if not success2.__version then
local configData = { __version = ConfigManager2.Version, __elements = success2, __custom = {} }
success2 = configData
end
if parserData.PendingFlags then
for key, pendingElement in next, parserData.PendingFlags do
ConfigManager2:Register(key, pendingElement)
end
end
for key, elementData in next, (success2.__elements or {}) do
if ConfigManager2.Elements[key] and ConfigManager.Parser[elementData.__type] then
task.spawn(function() ConfigManager.Parser[elementData.__type].Load(ConfigManager2.Elements[key], elementData) end)
end
end
ConfigManager2.CustomData = success2.__custom or {}
return ConfigManager2.CustomData
end

function ConfigManager2.Delete(self2)
if not delfile then return false, "delfile function is not available" end
if not isfile(ConfigManager2.Path) then return false, "Config file does not exist" end
local success, success2 = pcall(function() delfile(ConfigManager2.Path) end)
if not success then return false, "Failed to delete config file: " .. tostring(success2) end
ConfigManager.Configs[configName] = nil
if parserData.CurrentConfig == ConfigManager2 then parserData.CurrentConfig = nil end
return true, "Config deleted successfully"
end

function ConfigManager2.GetData(self2) return { elements = ConfigManager2.Elements, custom = ConfigManager2.CustomData, autoload = ConfigManager2.AutoLoad } end

if isfile(ConfigManager2.Path) then
local success, success2 = pcall(function() return HttpServiceObject:JSONDecode(readfile(ConfigManager2.Path)) end)
if success and success2 and success2.__autoload then
ConfigManager2.AutoLoad = true
task.spawn(function()
task.wait(0.5)
local success3, success4 = pcall(function() return ConfigManager2:Load() end)
if success3 then
if parserData.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: " .. configName) end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: " .. configName .. " - " .. tostring(success4))
end
end)
end
end
ConfigManager2:SetAsCurrent()
ConfigManager.Configs[configName] = ConfigManager2
return ConfigManager2
end

function ConfigManager.Config(self, configName, autoLoad) return ConfigManager:CreateConfig(configName, autoLoad) end

function ConfigManager.GetAutoLoadConfigs(self)
local configManagerData = {}
for key, config in pairs(ConfigManager.Configs) do
if config.AutoLoad then table.insert(configManagerData, key) end
end
return configManagerData
end

function ConfigManager.DeleteConfig(self, configName)
if not delfile then return false, "delfile function is not available" end
local filePath = ConfigManager.Path .. configName .. ".json"
if not isfile(filePath) then return false, "Config file does not exist" end
local success, success2 = pcall(function() delfile(filePath) end)
if not success then return false, "Failed to delete config file: " .. tostring(success2) end
ConfigManager.Configs[configName] = nil
if parserData.CurrentConfig and parserData.CurrentConfig.Path == filePath then parserData.CurrentConfig = nil end
return true, "Config deleted successfully"
end

function ConfigManager.AllConfigs(self)
if not listfiles then return {} end
local configManagerData = {}
if not isfolder(ConfigManager.Path) then
makefolder(ConfigManager.Path)
return configManagerData
end
for _, filePath in next, listfiles(ConfigManager.Path) do
local matched = filePath:match("([^\\/]+)%.json$")
if matched then table.insert(configManagerData, matched) end
end
return configManagerData
end

function ConfigManager.GetConfig(self, configName) return ConfigManager.Configs[configName] end

return ConfigManager
end

function Modules.OpenButton()
local OpenButton = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function OpenButton.New(config)
local OpenButton2 = { Button = nil }
local iconImage
local textLabel = New(
"TextLabel",
{ Text = config.Title, TextSize = 17, FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium), BackgroundTransparency = 1, AutomaticSize = "XY" }
)
local moveIcon = Creator.Icon("move")
local dragFrame = New(
"Frame",
{ Size = UDim2.new(0, 36, 0, 36), BackgroundTransparency = 1, Name = "Drag" },
{
New(
"ImageLabel",
{
Image = moveIcon and moveIcon[1],
ImageRectOffset = moveIcon and moveIcon[2] and moveIcon[2].ImageRectPosition,
ImageRectSize = moveIcon and moveIcon[2] and moveIcon[2].ImageRectSize,
Size = UDim2.new(0, 18, 0, 18),
BackgroundTransparency = 1,
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
ThemeTag = { ImageColor3 = "Icon" },
ImageTransparency = 0.3,
}
),
}
)
local frame = New(
"Frame",
{ Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(0, 36, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9 }
)
local frame2 = New(
"Frame",
{
Size = UDim2.new(0, 0, 0, 0),
Position = UDim2.new(0.5, 0, 0, 28),
AnchorPoint = Vector2.new(0.5, 0.5),
Parent = config.Parent,
BackgroundTransparency = 1,
Active = true,
Visible = false,
}
)
local uiScale = New("UIScale", { Scale = 1 })
local frame3 = New(
"Frame",
{ Size = UDim2.new(0, 0, 0, 44), AutomaticSize = "X", Parent = frame2, Active = false, BackgroundTransparency = 0.25, ZIndex = 99, BackgroundColor3 = Color3.new(
0,
0,
0
) },
{
uiScale,
New("UICorner", { CornerRadius = UDim.new(1, 0) }),
New(
"UIStroke",
{ Thickness = 1, ApplyStrokeMode = "Border", Color = Color3.new(1, 1, 1), Transparency = 0 },
{ New("UIGradient", { Color = ColorSequence.new(Color3.fromHex("40c9ff"), Color3.fromHex("e81cff")) }) }
),
dragFrame,
frame,
New("UIListLayout", { Padding = UDim.new(0, 4), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
New(
"TextButton",
{ AutomaticSize = "XY", Active = true, BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 36), BackgroundColor3 = Color3.new(1, 1, 1) },
{
New("UICorner", { CornerRadius = UDim.new(1, -4) }),
iconImage,
New("UIListLayout", { Padding = UDim.new(0, config.UIPadding), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
textLabel,
New("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11) }),
}
),
New("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
}
)
OpenButton2.Button = frame3
function OpenButton2.SetIcon(self, icon)
if iconImage then iconImage:Destroy() end
if icon then
iconImage = Creator.Image(icon, config.Title, 0, config.Folder, "OpenButton", true, config.IconThemed)
iconImage.Size = UDim2.new(0, 22, 0, 22)
iconImage.LayoutOrder = -1
iconImage.Parent = OpenButton2.Button.TextButton
end
end

if config.Icon then OpenButton2:SetIcon(config.Icon) end
Creator.AddSignal(frame3:GetPropertyChangedSignal("AbsoluteSize"), function() frame2.Size = UDim2.new(0, frame3.AbsoluteSize.X, 0, frame3.AbsoluteSize.Y) end)
Creator.AddSignal(frame3.TextButton.MouseEnter, function() Tween(frame3.TextButton, 0.1, { BackgroundTransparency = 0.93 }):Play() end)
Creator.AddSignal(frame3.TextButton.MouseLeave, function() Tween(frame3.TextButton, 0.1, { BackgroundTransparency = 1 }):Play() end)
local dragController = Creator.Drag(frame2, nil, nil, function() return frame3.UIStroke.UIGradient.Color, frame3.UICorner.CornerRadius end)
function OpenButton2.Visible(self, visible) frame2.Visible = visible end

function OpenButton2.SetScale(self, scale) uiScale.Scale = scale end

function OpenButton2.Edit(self, config2)
local info = {
Title = config2.Title,
Icon = config2.Icon,
Enabled = config2.Enabled,
Position = config2.Position,
OnlyIcon = config2.OnlyIcon or false,
Draggable = config2.Draggable or nil,
OnlyMobile = config2.OnlyMobile,
CornerRadius = config2.CornerRadius or UDim.new(1, 0),
StrokeThickness = config2.StrokeThickness or 2,
Scale = config2.Scale or 1,
Color = config2.Color or ColorSequence.new(Color3.fromHex("40c9ff"), Color3.fromHex("e81cff")),
}
if info.Enabled == false then config.IsOpenButtonEnabled = false end
if info.OnlyMobile ~= false then
info.OnlyMobile = true
else
config.IsPC = false
end
if info.Draggable == false and dragFrame and frame then
dragFrame.Visible = info.Draggable
frame.Visible = info.Draggable
if dragController then dragController:Set(info.Draggable) end
end
if info.Position and frame2 then frame2.Position = info.Position end
if info.OnlyIcon == true and textLabel then
textLabel.Visible = false
frame3.TextButton.UIPadding.PaddingLeft = UDim.new(0, 7)
frame3.TextButton.UIPadding.PaddingRight = UDim.new(0, 7)
elseif info.OnlyIcon == false then
textLabel.Visible = true
frame3.TextButton.UIPadding.PaddingLeft = UDim.new(0, 11)
frame3.TextButton.UIPadding.PaddingRight = UDim.new(0, 11)
end
if textLabel then
if info.Title then
textLabel.Text = info.Title
Creator:ChangeTranslationKey(textLabel, info.Title)
elseif info.Title == nil then
end
end
if info.Icon then OpenButton2:SetIcon(info.Icon) end
frame3.UIStroke.UIGradient.Color = info.Color
frame3.UICorner.CornerRadius = info.CornerRadius
frame3.TextButton.UICorner.CornerRadius = UDim.new(info.CornerRadius.Scale, info.CornerRadius.Offset - 4)
frame3.UIStroke.Thickness = info.StrokeThickness
OpenButton2:SetScale(info.Scale)
end

return OpenButton2
end

return OpenButton
end

function Modules.ToolTip()
local ToolTip = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function ToolTip.New(title, parent, visible, parent2, arrowSize, textWrapped)
local ToolTip2 = {
Container = nil,
TooltipSize = 16,
TooltipArrowSizeX = arrowSize == "Small" and 16 or 24,
TooltipArrowSizeY = arrowSize == "Small" and 6 or 9,
PaddingX = arrowSize == "Small" and 12 or 14,
PaddingY = arrowSize == "Small" and 7 or 9,
Radius = 999,
TitleFrame = nil,
}
parent2 = parent2 or ""
textWrapped = textWrapped ~= false
local textLabel = New(
"TextLabel",
{
AutomaticSize = "XY",
TextWrapped = textWrapped,
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
Text = title,
TextSize = arrowSize == "Small" and 15 or 17,
TextTransparency = 1,
ThemeTag = { TextColor3 = "Tooltip" .. parent2 .. "Text" },
}
)
ToolTip2.TitleFrame = textLabel
local uiScale = New("UIScale", { Scale = 0.9 })
local frame = New(
"Frame",
{ AnchorPoint = Vector2.new(0.5, 0), AutomaticSize = "XY", BackgroundTransparency = 1, Parent = parent, Visible = false },
{
New("UISizeConstraint", { MaxSize = Vector2.new(400, math.huge) }),
New(
"Frame",
{ AutomaticSize = "XY", BackgroundTransparency = 1, LayoutOrder = 99, Visible = visible, Name = "Arrow" },
{
New(
"ImageLabel",
{
Size = UDim2.new(0, ToolTip2.TooltipArrowSizeX, 0, ToolTip2.TooltipArrowSizeY),
BackgroundTransparency = 1,
Image = "rbxassetid://105854070513330",
ThemeTag = { ImageColor3 = "Tooltip" .. parent2 },
},
{}
),
}
),
Creator.NewRoundFrame(
ToolTip2.Radius,
"Squircle",
{ AutomaticSize = "XY", ThemeTag = { ImageColor3 = "Tooltip" .. parent2 }, ImageTransparency = 1, Name = "Background" },
{
New(
"Frame",
{ AutomaticSize = "XY", BackgroundTransparency = 1 },
{
New("UICorner", { CornerRadius = UDim.new(0, 16) }),
New("UIListLayout", { Padding = UDim.new(0, 12), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
textLabel,
New(
"UIPadding",
{
PaddingTop = UDim.new(0, ToolTip2.PaddingY),
PaddingLeft = UDim.new(0, ToolTip2.PaddingX),
PaddingRight = UDim.new(0, ToolTip2.PaddingX),
PaddingBottom = UDim.new(0, ToolTip2.PaddingY),
}
),
}
),
}
),
uiScale,
New("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = "Vertical", VerticalAlignment = "Center", HorizontalAlignment = "Center" }),
}
)
ToolTip2.Container = frame
function ToolTip2.Open(self)
frame.Visible = true
Tween(frame.Background, 0.2, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(frame.Arrow.ImageLabel, 0.2, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(textLabel, 0.2, { TextTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(uiScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end

function ToolTip2.Close(self, isAnimated)
Tween(frame.Background, 0.3, { ImageTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(frame.Arrow.ImageLabel, 0.2, { ImageTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(textLabel, 0.3, { TextTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(uiScale, 0.35, { Scale = 0.9 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In):Play()
isAnimated = isAnimated ~= false
if isAnimated then
task.wait(0.35)
frame.Visible = false
frame:Destroy()
end
end

return ToolTip2
end

return ToolTip
end

function Modules.ElementBase()
game:GetService("ReplicatedStorage")
local Creator = Modules.load("Creator")
local New = Creator.New
local NewRoundFrame = Creator.NewRoundFrame
local Tween = Creator.Tween
local Tag = Modules.load("Tag")
local GetTextColorForHSB = Creator.GetTextColorForHSB
return function(config)
local ElementBase = {
Title = config.Title,
Desc = config.Desc or nil,
Hover = config.Hover,
Thumbnail = config.Thumbnail,
ThumbnailSize = config.ThumbnailSize or 80,
Image = config.Image,
IconThemed = config.IconThemed or false,
ImageSize = config.ImageSize or 30,
Color = config.Color,
Scalable = config.Scalable,
Parent = config.Parent,
Justify = config.Justify or "Between",
UIPadding = config.Window.ElementConfig.UIPadding,
UICorner = config.Window.ElementConfig.UICorner,
Size = config.Size or "Default",
Tags = config.Tags or {},
UIElements = {},
Index = config.Index,
}
local descOffset = ElementBase.Size == "Small" and -4 or ElementBase.Size == "Large" and 4 or 0
local descOffset2 = ElementBase.Size == "Small" and -4 or ElementBase.Size == "Large" and 4 or 0
local imageSize = ElementBase.ImageSize
local thumbnailSize = ElementBase.ThumbnailSize
local isHovering = true
local imageSize2 = 0
local iconImage
local iconImage2
if ElementBase.Thumbnail then
iconImage = Creator.Image(
ElementBase.Thumbnail,
ElementBase.Title,
config.Window.NewElements and ElementBase.UICorner - 11 or (ElementBase.UICorner - 4),
config.Window.Folder,
"Thumbnail",
false,
ElementBase.IconThemed
)
iconImage.Size = UDim2.new(1, 0, 0, thumbnailSize)
end
if ElementBase.Image then
iconImage2 = Creator.Image(
ElementBase.Image,
ElementBase.Title,
config.Window.NewElements and ElementBase.UICorner - 11 or (ElementBase.UICorner - 4),
config.Window.Folder,
"Image",
ElementBase.IconThemed,
not ElementBase.Color and true or false,
"ElementIcon"
)
if typeof(ElementBase.Color) == "string" and not string.find(ElementBase.Image, "rbxthumb") then
iconImage2.ImageLabel.ImageColor3 = GetTextColorForHSB(Color3.fromHex(Creator.Colors[ElementBase.Color]))
elseif typeof(ElementBase.Color) == "Color3" and not string.find(ElementBase.Image, "rbxthumb") then
iconImage2.ImageLabel.ImageColor3 = GetTextColorForHSB(ElementBase.Color)
end
iconImage2.Size = UDim2.new(0, imageSize, 0, imageSize)
imageSize2 = imageSize
end
local function CreateText(text, textType)
local textColorForHSB = typeof(ElementBase.Color) == "string" and GetTextColorForHSB(Color3.fromHex(Creator.Colors[ElementBase.Color]))
or typeof(ElementBase.Color) == "Color3" and GetTextColorForHSB(ElementBase.Color)
return New(
"TextLabel",
{
BackgroundTransparency = 1,
Text = text or "",
TextSize = textType == "Desc" and 15 or 17,
TextXAlignment = "Left",
ThemeTag = { TextColor3 = not ElementBase.Color and ("Element" .. textType) or nil },
TextColor3 = ElementBase.Color and textColorForHSB or nil,
TextTransparency = textType == "Desc" and 0.3 or 0,
TextWrapped = true,
Size = UDim2.new(ElementBase.Justify == "Between" and 1 or 0, 0, 0, 0),
AutomaticSize = ElementBase.Justify == "Between" and "Y" or "XY",
FontFace = Font.new(Creator.Font, textType == "Desc" and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
}
)
end

local titleLabel = CreateText(ElementBase.Title, "Title")
local descLabel = CreateText(ElementBase.Desc, "Desc")
if not ElementBase.Title or ElementBase.Title == "" then descLabel.Visible = false end
if not ElementBase.Desc or ElementBase.Desc == "" then descLabel.Visible = false end
ElementBase.UIElements.Title = titleLabel
ElementBase.UIElements.Desc = descLabel
ElementBase.UIElements.Container = New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), AutomaticSize = "Y", BackgroundTransparency = 1 },
{
New(
"UIListLayout",
{
Padding = UDim.new(0, ElementBase.UIPadding),
FillDirection = "Vertical",
VerticalAlignment = "Center",
HorizontalAlignment = ElementBase.Justify == "Between" and "Left" or "Center",
}
),
iconImage,
New(
"Frame",
{
Size = UDim2.new(ElementBase.Justify == "Between" and 1 or 0, ElementBase.Justify == "Between" and -config.TextOffset or 0, 0, 0),
AutomaticSize = ElementBase.Justify == "Between" and "Y" or "XY",
BackgroundTransparency = 1,
Name = "TitleFrame",
},
{
New(
"UIListLayout",
{
Padding = UDim.new(0, ElementBase.UIPadding),
FillDirection = "Horizontal",
VerticalAlignment = config.Window.NewElements and (ElementBase.Justify == "Between" and "Top" or "Center") or "Center",
HorizontalAlignment = ElementBase.Justify ~= "Between" and ElementBase.Justify or "Center",
}
),
iconImage2,
New(
"Frame",
{
BackgroundTransparency = 1,
AutomaticSize = ElementBase.Justify == "Between" and "Y" or "XY",
Size = UDim2.new(
ElementBase.Justify == "Between" and 1 or 0,
ElementBase.Justify == "Between" and (iconImage2 and -imageSize2 - ElementBase.UIPadding or -imageSize2) or 0,
1,
0
),
Name = "TitleFrame",
},
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, (config.Window.NewElements and ElementBase.UIPadding / 2 or 0) + descOffset2),
PaddingLeft = UDim.new(0, (config.Window.NewElements and ElementBase.UIPadding / 2 or 0) + descOffset),
PaddingRight = UDim.new(0, (config.Window.NewElements and ElementBase.UIPadding / 2 or 0) + descOffset),
PaddingBottom = UDim.new(0, (config.Window.NewElements and ElementBase.UIPadding / 2 or 0) + descOffset2),
}
),
New("UIListLayout", { Padding = UDim.new(0, 6), FillDirection = "Vertical", VerticalAlignment = "Center", HorizontalAlignment = "Left" }),
New(
"ScrollingFrame",
{
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
LayoutOrder = -99,
BackgroundTransparency = 1,
ScrollingDirection = "X",
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 0,
Visible = false,
},
{
New(
"UIListLayout",
{
FillDirection = "Horizontal",
VerticalAlignment = "Center",
HorizontalAlignment = "Left",
Padding = UDim.new(0, config.Window.UIPadding / 2),
}
),
}
),
New("Frame", { Name = "Space", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, Visible = false }),
titleLabel,
descLabel,
}
),
}
),
}
)
for _, tagData in next, config.Tags or {} do
if not ElementBase.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
ElementBase.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible = true
ElementBase.UIElements.Container.TitleFrame.TitleFrame.Space.Visible = true
end
Tag:New(tagData, ElementBase.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end
Creator.AddSignal(
ElementBase.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"),
function()
ElementBase.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size =
UDim2.new(1, 0, 0, ElementBase.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y / config.ParentConfig.UIScale)
end
)
local iconImage3 = Creator.Image("lock", "lock", 0, config.Window.Folder, "Lock", false)
iconImage3.Size = UDim2.new(0, 20, 0, 20)
iconImage3.ImageLabel.ImageColor3 = Color3.new(1, 1, 1)
iconImage3.ImageLabel.ImageTransparency = 0.4
local lockedLabel = New(
"TextLabel",
{
Text = "Locked",
TextSize = 18,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
AutomaticSize = "XY",
BackgroundTransparency = 1,
TextColor3 = Color3.new(1, 1, 1),
TextTransparency = 0.05,
}
)
local frame = New(
"Frame",
{
Size = UDim2.new(1, ElementBase.UIPadding * 2, 1, ElementBase.UIPadding * 2),
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
ZIndex = 9999999,
}
)
local roundFrame, roundFrame2 = NewRoundFrame(
ElementBase.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.25, ImageColor3 = Color3.new(0, 0, 0), Visible = false, Active = false, Parent = frame },
{ New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Center", Padding = UDim.new(0, 8) }), iconImage3, lockedLabel },
nil,
true
)
local roundFrame3 = NewRoundFrame(
ElementBase.UICorner,
"Squircle-Outline",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1, Active = false, ThemeTag = { ImageColor3 = "Text" }, Parent = frame },
{ New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Center", Padding = UDim.new(0, 8) }) },
nil,
true
)
local roundFrame4, roundFrame5 = NewRoundFrame(
ElementBase.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1, Active = false, ThemeTag = { ImageColor3 = "Text" }, Parent = frame },
{ New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Center", Padding = UDim.new(0, 8) }) },
nil,
true
)
local roundFrame6 = NewRoundFrame(
ElementBase.UICorner,
"Squircle-Outline",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1, Visible = false, Active = false, ThemeTag = { ImageColor3 = "Text" }, Parent = frame },
{
New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Center", Padding = UDim.new(0, 8) }),
New(
"UIGradient",
{
Name = "HoverGradient",
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.25, 0.9),
NumberSequenceKeypoint.new(0.5, 0.3),
NumberSequenceKeypoint.new(0.75, 0.9),
NumberSequenceKeypoint.new(1, 1),
}),
}
),
},
nil,
true
)
local roundFrame7, roundFrame8 = NewRoundFrame(
ElementBase.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1, Active = false, ThemeTag = { ImageColor3 = "Text" }, Parent = frame },
{
New(
"UIGradient",
{
Name = "HoverGradient",
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.25, 0.9),
NumberSequenceKeypoint.new(0.5, 0.3),
NumberSequenceKeypoint.new(0.75, 0.9),
NumberSequenceKeypoint.new(1, 1),
}),
}
),
New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Center", Padding = UDim.new(0, 8) }),
},
nil,
true
)
local roundFrame9, roundFrame10 = NewRoundFrame(
ElementBase.UICorner,
"Squircle",
{
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
ImageTransparency = ElementBase.Color and 0.05 or (not config.Window.NewElements and 0.93 or nil),
Parent = config.Parent,
ThemeTag = {
ImageColor3 = not ElementBase.Color and (config.Window.NewElements and "ElementBackground" or "Text") or nil,
ImageTransparency = not ElementBase.Color and (config.Window.NewElements and "ElementBackgroundTransparency" or nil) or nil,
},
ImageColor3 = ElementBase.Color
and (typeof(ElementBase.Color) == "string" and Color3.fromHex(Creator.Colors[ElementBase.Color]) or typeof(ElementBase.Color) == "Color3" and ElementBase.Color)
or nil,
},
{
ElementBase.UIElements.Container,
frame,
New(
"UIPadding",
{
PaddingTop = UDim.new(0, ElementBase.UIPadding),
PaddingLeft = UDim.new(0, ElementBase.UIPadding),
PaddingRight = UDim.new(0, ElementBase.UIPadding),
PaddingBottom = UDim.new(0, ElementBase.UIPadding),
}
),
},
true,
true
)
ElementBase.UIElements.Main = roundFrame9
ElementBase.UIElements.Locked = roundFrame
if ElementBase.Hover then
local pressScale = New("UIScale", { Parent = roundFrame9 })
Creator.AddSignal(roundFrame9.InputBegan, function(input)
if isHovering and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
Tween(pressScale, 0.08, { Scale = 0.98 }):Play()
end
end)

Creator.AddSignal(roundFrame9.InputEnded, function() Tween(pressScale, 0.18, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play() end)
Creator.AddSignal(roundFrame9.MouseEnter, function()
if isHovering then
Tween(roundFrame7, 0.12, { ImageTransparency = 0.9 }):Play()
Tween(roundFrame6, 0.12, { ImageTransparency = 0.8 }):Play()
Creator.AddSignal(roundFrame9.MouseMoved, function(mouseX, mouseY)
roundFrame7.HoverGradient.Offset = Vector2.new(((mouseX - roundFrame9.AbsolutePosition.X) / roundFrame9.AbsoluteSize.X) - 0.5, 0)
roundFrame6.HoverGradient.Offset = Vector2.new(((mouseX - roundFrame9.AbsolutePosition.X) / roundFrame9.AbsoluteSize.X) - 0.5, 0)
end)
end
end)

Creator.AddSignal(roundFrame9.InputEnded, function()
if isHovering then
Tween(roundFrame7, 0.12, { ImageTransparency = 1 }):Play()
Tween(roundFrame6, 0.12, { ImageTransparency = 1 }):Play()
end
end)
end
function ElementBase.SetTitle(self, title)
ElementBase.Title = title
titleLabel.Text = title
end

function ElementBase.SetDesc(self, desc)
ElementBase.Desc = desc
descLabel.Text = desc or ""
if not desc then
descLabel.Visible = false
elseif not descLabel.Visible then
descLabel.Visible = true
end
end

function ElementBase.Colorize(self, target, propertyName)
if ElementBase.Color then
target[propertyName] = typeof(ElementBase.Color) == "string" and GetTextColorForHSB(Color3.fromHex(Creator.Colors[ElementBase.Color]))
or typeof(ElementBase.Color) == "Color3" and GetTextColorForHSB(ElementBase.Color)
or nil
end
end

if config.ElementTable then
Creator.AddSignal(titleLabel:GetPropertyChangedSignal("Text"), function()
if ElementBase.Title ~= titleLabel.Text then
ElementBase:SetTitle(titleLabel.Text)
config.ElementTable.Title = titleLabel.Text
end
end)

Creator.AddSignal(descLabel:GetPropertyChangedSignal("Text"), function()
if ElementBase.Desc ~= descLabel.Text then
ElementBase:SetDesc(descLabel.Text)
config.ElementTable.Desc = descLabel.Text
end
end)
end
function ElementBase.SetThumbnail(self, thumbnail, thumbnailSize2)
ElementBase.Thumbnail = thumbnail
if thumbnailSize2 then
ElementBase.ThumbnailSize = thumbnailSize2
thumbnailSize = thumbnailSize2
end
if iconImage then
if thumbnail then
iconImage:Destroy()
iconImage = Creator.Image(thumbnail, ElementBase.Title, ElementBase.UICorner - 3, config.Window.Folder, "Thumbnail", false, ElementBase.IconThemed)
if iconImage then
iconImage.Size = UDim2.new(1, 0, 0, thumbnailSize)
iconImage.Parent = ElementBase.UIElements.Container
local uiListLayout = ElementBase.UIElements.Container:FindFirstChild("UIListLayout")
if uiListLayout then iconImage.LayoutOrder = -1 end
end
else
iconImage.Visible = false
end
else
if thumbnail then
iconImage = Creator.Image(thumbnail, ElementBase.Title, ElementBase.UICorner - 3, config.Window.Folder, "Thumbnail", false, ElementBase.IconThemed)
if iconImage then
iconImage.Size = UDim2.new(1, 0, 0, thumbnailSize)
iconImage.Parent = ElementBase.UIElements.Container
local uiListLayout = ElementBase.UIElements.Container:FindFirstChild("UIListLayout")
if uiListLayout then iconImage.LayoutOrder = -1 end
end
end
end
end

function ElementBase.SetImage(self, image, imageSize3)
ElementBase.Image = image
if imageSize3 then
ElementBase.ImageSize = imageSize3
imageSize = imageSize3
end
if image then
local parent = iconImage2 and iconImage2.Parent or ElementBase.UIElements.Container.TitleFrame
if iconImage2 then iconImage2:Destroy() end
iconImage2 = Creator.Image(image, image, ElementBase.UICorner - 3, config.Window.Folder, "Image", not ElementBase.Color and true or false)
if iconImage2 then
if typeof(ElementBase.Color) == "string" and not string.find(ElementBase.Image, "rbxthumb") then
iconImage2.ImageLabel.ImageColor3 = GetTextColorForHSB(Color3.fromHex(Creator.Colors[ElementBase.Color]))
elseif typeof(ElementBase.Color) == "Color3" and not string.find(ElementBase.Image, "rbxthumb") then
iconImage2.ImageLabel.ImageColor3 = GetTextColorForHSB(ElementBase.Color)
end
iconImage2.Visible = true
iconImage2.Parent = parent
iconImage2.LayoutOrder = -99
iconImage2.Size = UDim2.new(0, imageSize, 0, imageSize)
imageSize2 = ElementBase.ImageSize + ElementBase.UIPadding
end
else
if iconImage2 then iconImage2.Visible = true end
imageSize2 = 0
end
ElementBase.UIElements.Container.TitleFrame.TitleFrame.Size = UDim2.new(1, -imageSize2, 1, 0)
end

function ElementBase.Destroy(self) roundFrame9:Destroy() end

function ElementBase.Lock(self, lockedText)
isHovering = false
roundFrame.Active = true
roundFrame.Visible = true
lockedLabel.Text = lockedText or "Locked"
end

function ElementBase.Unlock(self)
isHovering = true
roundFrame.Active = false
roundFrame.Visible = false
end

function ElementBase.Highlight(self)
local uiGradient = New(
"UIGradient",
{
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.1, 0.9),
NumberSequenceKeypoint.new(0.5, 0.3),
NumberSequenceKeypoint.new(0.9, 0.9),
NumberSequenceKeypoint.new(1, 1),
}),
Rotation = 0,
Offset = Vector2.new(-1, 0),
Parent = roundFrame3,
}
)
local uiGradient2 = New(
"UIGradient",
{
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.15, 0.8),
NumberSequenceKeypoint.new(0.5, 0.1),
NumberSequenceKeypoint.new(0.85, 0.8),
NumberSequenceKeypoint.new(1, 1),
}),
Rotation = 0,
Offset = Vector2.new(-1, 0),
Parent = roundFrame4,
}
)
roundFrame3.ImageTransparency = 0.65
roundFrame4.ImageTransparency = 0.88
Tween(uiGradient, 0.75, { Offset = Vector2.new(1, 0) }):Play()
Tween(uiGradient2, 0.75, { Offset = Vector2.new(1, 0) }):Play()
task.spawn(function()
task.wait(0.75)
roundFrame3.ImageTransparency = 1
roundFrame4.ImageTransparency = 1
uiGradient:Destroy()
uiGradient2:Destroy()
end)
end

function ElementBase.UpdateShape(self)
if config.Window.NewElements then
local elementPosition = Creator:GetElementPosition(
self.Elements,
ElementBase.Index,
config.ParentConfig.ParentTable.__type == "HStack" or config.ParentConfig.ParentTable.__type == "Group"
)
if elementPosition and roundFrame9 then
roundFrame10:SetType(elementPosition)
roundFrame2:SetType(elementPosition)
roundFrame5:SetType(elementPosition)
roundFrame8:SetType(elementPosition)
end
end
end

return ElementBase
end
end

function Modules.Paragraph()
local Creator = Modules.load("Creator")
local New = Creator.New
local Paragraph = {}
local NewButtonComponent = Modules.load("ButtonComponent").New
function Paragraph.New(self, config)
config.Hover = false
config.TextOffset = 0
config.ParentConfig = config
config.IsButtons = config.Buttons and #config.Buttons > 0 and true or false
local paragraphElement = { __type = "Paragraph", Title = config.Title or "Paragraph", Desc = config.Desc or nil, Locked = config.Locked or false }
local elementBaseInstance = Modules.load("ElementBase")(config)
paragraphElement.ParagraphFrame = elementBaseInstance
if config.Buttons and #config.Buttons > 0 then
local frame = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, AutomaticSize = "Y", Parent = elementBaseInstance.UIElements.Container },
{ New("UIListLayout", { Padding = UDim.new(0, 10), FillDirection = "Vertical" }) }
)
for _, buttonData in next, config.Buttons do
local buttonFrame = NewButtonComponent(
buttonData.Title,
buttonData.Icon,
buttonData.Callback,
buttonData.Variant or "White",
frame,
nil,
nil,
config.Window.NewElements and 999 or 10
)
buttonFrame.Size = UDim2.new(1, 0, 0, 38)
end
end
return paragraphElement.__type, paragraphElement
end

return Paragraph
end

function Modules.ButtonElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local ButtonElement = {}
function ButtonElement.New(self, config)
local buttonElement = {
__type = "Button",
Title = config.Title or "Button",
Desc = config.Desc or nil,
Icon = config.Icon or "mouse-pointer-click",
IconThemed = config.IconThemed or false,
IconColor = config.IconColor or nil,
Color = config.Color,
Justify = config.Justify or "Between",
IconAlign = config.IconAlign or "Right",
Locked = config.Locked or false,
LockedTitle = config.LockedTitle,
Callback = config.Callback or function() end,
UIElements = {},
}
local canClick = true
buttonElement.ButtonFrame = Modules.load("ElementBase")({
Title = buttonElement.Title,
Desc = buttonElement.Desc,
Parent = config.Parent,
Window = config.Window,
Color = buttonElement.Color,
Justify = buttonElement.Justify,
TextOffset = 20,
Hover = true,
Scalable = true,
Tab = config.Tab,
Index = config.Index,
ElementTable = buttonElement,
ParentConfig = config,
Size = config.Size,
Tags = config.Tags,
})
buttonElement.UIElements.ButtonIcon = Creator.Image(
buttonElement.Icon,
buttonElement.Icon,
0,
config.Window.Folder,
"Button",
not (buttonElement.Color or buttonElement.IconColor) and true or nil,
buttonElement.IconThemed
)
if buttonElement.IconColor then buttonElement.UIElements.ButtonIcon.ImageLabel.ImageColor3 = buttonElement.IconColor end
buttonElement.UIElements.ButtonIcon.Size = UDim2.new(0, 20, 0, 20)
buttonElement.UIElements.ButtonIcon.Parent = buttonElement.Justify == "Between" and buttonElement.ButtonFrame.UIElements.Main
or buttonElement.ButtonFrame.UIElements.Container.TitleFrame
buttonElement.UIElements.ButtonIcon.LayoutOrder = buttonElement.IconAlign == "Left" and -99999 or 99999
buttonElement.UIElements.ButtonIcon.AnchorPoint = Vector2.new(1, 0.5)
buttonElement.UIElements.ButtonIcon.Position = UDim2.new(1, 0, 0.5, 0)
buttonElement.ButtonFrame:Colorize(buttonElement.UIElements.ButtonIcon.ImageLabel, "ImageColor3")
function buttonElement.Lock(self2)
buttonElement.Locked = true
canClick = false
return buttonElement.ButtonFrame:Lock(buttonElement.LockedTitle)
end

function buttonElement.Unlock(self2)
buttonElement.Locked = false
canClick = true
return buttonElement.ButtonFrame:Unlock()
end

if buttonElement.Locked then buttonElement:Lock() end
Creator.AddSignal(buttonElement.ButtonFrame.UIElements.Main.MouseButton1Click, function()
if canClick then task.spawn(function() Creator.SafeCallback(buttonElement.Callback) end) end
end)

return buttonElement.__type, buttonElement
end

return ButtonElement
end

function Modules.ToggleComponent()
local ToggleComponent = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local UserInputService = game:GetService("UserInputService")
function ToggleComponent.New(self, value, icon, parent, parent2, isWide, config)
local ToggleComponent2 =
{ GlassSpritesheet = { Id = "rbxassetid://77297718671545", MirroredId = "rbxassetid://92258969882244", Size = Vector2.new(102, 128), Total = 80, Cols = 10 } }
function ToggleComponent2.GetGlassFrame(self2, cornerRadius: number): (string, Vector2, Vector2)
local glassSpritesheet = ToggleComponent2.GlassSpritesheet
local roundedValue: number
if cornerRadius <= 0.4 then
roundedValue = math.floor((cornerRadius / 0.4) * (glassSpritesheet.Total - 1))
elseif cornerRadius < 0.6 then
roundedValue = glassSpritesheet.Total - 1
else
roundedValue = math.floor(((cornerRadius - 0.6) / 0.4) * (glassSpritesheet.Total - 1))
end
roundedValue = math.clamp(roundedValue, 0, glassSpritesheet.Total - 1)
local isRounded = cornerRadius >= 0.6
if isRounded then roundedValue = (glassSpritesheet.Total - 1) - roundedValue end
local mirroredId = isRounded and glassSpritesheet.MirroredId or glassSpritesheet.Id
return mirroredId,
glassSpritesheet.Size,
Vector2.new((roundedValue % glassSpritesheet.Cols) * glassSpritesheet.Size.X, math.floor(roundedValue / glassSpritesheet.Cols) * glassSpritesheet.Size.Y)
end

local cornerRadius = 12
local imageLabel
local iconFrame = Creator.Icon(value)
if value and value ~= "" and iconFrame then
imageLabel = New(
"ImageLabel",
{
Size = UDim2.new(0, 13, 0, 13),
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Image = iconFrame[1],
ImageRectOffset = iconFrame[2].ImageRectPosition,
ImageRectSize = iconFrame[2].ImageRectSize,
ImageTransparency = 1,
ImageColor3 = Color3.new(0, 0, 0),
}
)
end
local frame = New("Frame", { Size = UDim2.new(0, 2, 0, 26), BackgroundTransparency = 1, Parent = parent })
local toggleFrame = Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{
ImageTransparency = 0.85,
ThemeTag = { ImageColor3 = "Text" },
Parent = frame,
Size = UDim2.new(0, isWide and 52 or 40.8, 0, 24),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Name = "ToggleFrame",
},
{
Creator.NewRoundFrame(cornerRadius, "Squircle", { Size = UDim2.new(1, 0, 1, 0), Name = "Layer", ThemeTag = { ImageColor3 = "Toggle" }, ImageTransparency = 1 }),
Creator.NewRoundFrame(
cornerRadius,
"SquircleOutline",
{ Size = UDim2.new(1, 0, 1, 0), Name = "Stroke", ImageColor3 = Color3.new(1, 1, 1), ImageTransparency = 1 },
{ New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }) }) }
),
Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ Size = UDim2.new(0, isWide and 30 or 20, 0, 20), Position = UDim2.new(0, 2, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), ImageTransparency = 1, Name = "Frame" },
{
Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Name = "Bar" },
{
Creator.New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), Name = "Highlight", BackgroundTransparency = 1 },
{
Creator.NewRoundFrame(
9999,
"SquircleGlass",
{
Size = UDim2.new(1, 1, 1, 1),
ImageColor3 = Color3.new(1, 1, 1),
Name = "SquircleGlass",
ImageTransparency = 0.5,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
}
),
Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), Name = "GlassBackground", ImageTransparency = 0, ThemeTag = { ImageColor3 = "ElementBackground" }, ZIndex = -1 }
),
New(
"ImageLabel",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Name = "Glass", ImageTransparency = 0 },
{ New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
),
Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), Name = "BarOverlay", ThemeTag = { ImageColor3 = "ToggleBar" }, ZIndex = 999 }
),
}
),
imageLabel,
New("UIScale", { Scale = 1 }),
}
),
}
),
New(
"TextButton",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), Name = "Hitbox", Text = "" }
),
}
)
local connection
local connection2
local thumbWidth = isWide and 30 or 20
local offset = toggleFrame.Size.X.Offset
function ToggleComponent2.Set(self2, self3, toggled, skipCallback)
if not skipCallback then
if self3 then
Tween(toggleFrame.Frame, 0.35, { Position = UDim2.new(0, offset - thumbWidth - 2, 0.5, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
Creator.SetThemeTag(toggleFrame.Frame.Bar.Highlight.Glass, { ImageColor3 = "Toggle" }, 0.15)
Tween(toggleFrame.Frame.Bar.Highlight.Glass, 0.15, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
else
Tween(toggleFrame.Frame, 0.35, { Position = UDim2.new(0, 2, 0.5, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
Creator.SetThemeTag(toggleFrame.Frame.Bar.Highlight.Glass, { ImageColor3 = "Text" }, 0.15)
Tween(toggleFrame.Frame.Bar.Highlight.Glass, 0.15, { ImageTransparency = 0.85 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
else
if self3 then
toggleFrame.Frame.Position = UDim2.new(0, offset - thumbWidth - 2, 0.5, 0)
else
toggleFrame.Frame.Position = UDim2.new(0, 2, 0.5, 0)
end
end
if self3 then
Tween(toggleFrame.Layer, 0.1, { ImageTransparency = 0 }):Play()
Creator.SetThemeTag(toggleFrame.Frame.Bar.Highlight.Glass, { ImageColor3 = "Toggle" }, 0.1)
Tween(toggleFrame.Frame.Bar.Highlight.Glass, 0.1, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
if imageLabel then Tween(imageLabel, 0.1, { ImageTransparency = 0 }):Play() end
local glassFrame, glassFrame2, glassFrame3 = ToggleComponent2:GetGlassFrame(1)
toggleFrame.Frame.Bar.Highlight.Glass.Image = glassFrame
toggleFrame.Frame.Bar.Highlight.Glass.ImageRectSize = glassFrame2
toggleFrame.Frame.Bar.Highlight.Glass.ImageRectOffset = glassFrame3
else
Tween(toggleFrame.Layer, 0.1, { ImageTransparency = 1 }):Play()
Creator.SetThemeTag(toggleFrame.Frame.Bar.Highlight.Glass, { ImageColor3 = "Text" }, 0.1)
Tween(toggleFrame.Frame.Bar.Highlight.Glass, 0.1, { ImageTransparency = 0.85 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
if imageLabel then Tween(imageLabel, 0.1, { ImageTransparency = 1 }):Play() end
local glassFrame, glassFrame2, glassFrame3 = ToggleComponent2:GetGlassFrame(0)
toggleFrame.Frame.Bar.Highlight.Glass.Image = glassFrame
toggleFrame.Frame.Bar.Highlight.Glass.ImageRectSize = glassFrame2
toggleFrame.Frame.Bar.Highlight.Glass.ImageRectOffset = glassFrame3
end
toggled = toggled ~= false
task.spawn(function()
if parent2 and toggled then Creator.SafeCallback(parent2, self3) end
end)
end

function ToggleComponent2.Animate(self2, currentX, config2)
if not config.Window.IsToggleDragging then
config.Window.IsToggleDragging = true
local positionX = currentX.Position.X
local positionY = currentX.Position.Y
local offset2 = toggleFrame.Frame.Position.X.Offset
local isDragging = false
local hasMoved = false
Tween(toggleFrame.Frame.Bar.UIScale, 0.28, { Scale = 1.5 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(toggleFrame.Frame.Bar.Highlight.BarOverlay, 0.28, { ImageTransparency = 0.86 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
if connection then connection:Disconnect() end
connection = Creator.AddSignal(UserInputService.InputChanged, function(input)
if not config.Window.IsToggleDragging then return end
if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
if isDragging then return end
local absValue = math.abs(input.Position.X - positionX)
math.abs(input.Position.Y - positionY)
if not hasMoved and absValue > 8 then hasMoved = true end
local positionX2 = input.Position.X - positionX
local maxValue = math.max(2, math.min(offset2 + positionX2, offset - thumbWidth - 2))
local clampValue = math.clamp((maxValue - 2) / (offset - thumbWidth - 4), 0, 1)
local glassFrame, glassFrame2, glassFrame3 = ToggleComponent2:GetGlassFrame(clampValue)
toggleFrame.Frame.Bar.Highlight.Glass.Image = glassFrame
toggleFrame.Frame.Bar.Highlight.Glass.ImageRectSize = glassFrame2
toggleFrame.Frame.Bar.Highlight.Glass.ImageRectOffset = glassFrame3
Tween(toggleFrame.Frame, 0.12, { Position = UDim2.new(0, maxValue, 0.5, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end)

if connection2 then connection2:Disconnect() end
connection2 = Creator.AddSignal(UserInputService.InputEnded, function(input)
if not config.Window.IsToggleDragging then return end
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
config.Window.IsToggleDragging = false
if connection then
connection:Disconnect()
connection = nil
end
if connection2 then
connection2:Disconnect()
connection2 = nil
end
config.WindUI.CurrentInput = nil
if isDragging then return end
if not hasMoved then
config2:Set(not config2.Value, true, false)
else
local offset3 = toggleFrame.Frame.Position.X.Offset
local offset32 = offset3 + thumbWidth / 2
local isPastHalf = offset32 > offset / 2
config2:Set(isPastHalf, true, false)
end
Tween(toggleFrame.Frame.Bar.UIScale, 0.23, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(toggleFrame.Frame.Bar.Highlight.BarOverlay, 0.23, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end)
end
end

return frame, ToggleComponent2
end

return ToggleComponent
end

function Modules.CheckboxComponent()
local CheckboxComponent = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function CheckboxComponent.New(self, icon, parent, parent2, callback, config)
local CheckboxComponent2 = {}
icon = icon or "sfsymbols:checkmark"
local cornerRadius = 9
local iconImage = Creator.Image(icon, icon, 0, (config and config.Window.Folder or "Temp"), "Checkbox", true, false, "CheckboxIcon")
iconImage.Size = UDim2.new(1, -26 + parent, 1, -26 + parent)
iconImage.AnchorPoint = Vector2.new(0.5, 0.5)
iconImage.Position = UDim2.new(0.5, 0, 0.5, 0)
local roundFrame = Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ ImageTransparency = 0.85, ThemeTag = { ImageColor3 = "Text" }, Parent = parent2, Size = UDim2.new(0, 26, 0, 26) },
{
Creator.NewRoundFrame(
cornerRadius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), Name = "Layer", ThemeTag = { ImageColor3 = "Checkbox" }, ImageTransparency = 1 }
),
Creator.NewRoundFrame(
cornerRadius,
"Glass-1.4",
{ Size = UDim2.new(1, 0, 1, 0), Name = "Stroke", ThemeTag = { ImageColor3 = "CheckboxBorder", ImageTransparency = "CheckboxBorderTransparency" } },
{}
),
iconImage,
},
true
)
function CheckboxComponent2.Set(self2, toggled)
if toggled then
Tween(roundFrame.Layer, 0.06, { ImageTransparency = 0 }):Play()
Tween(iconImage.ImageLabel, 0.06, { ImageTransparency = 0 }):Play()
else
Tween(roundFrame.Layer, 0.05, { ImageTransparency = 1 }):Play()
Tween(iconImage.ImageLabel, 0.06, { ImageTransparency = 1 }):Play()
end
task.spawn(function()
if callback then Creator.SafeCallback(callback, toggled) end
end)
end

return roundFrame, CheckboxComponent2
end

return CheckboxComponent
end

function Modules.ToggleElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local NewToggleComponent = Modules.load("ToggleComponent").New
local NewCheckboxComponent = Modules.load("CheckboxComponent").New
local ToggleElement = {}
function ToggleElement.New(self, config)
local toggleElement = {
__type = "Toggle",
Title = config.Title or "Toggle",
Desc = config.Desc or nil,
Locked = config.Locked or false,
LockedTitle = config.LockedTitle,
Value = config.Value,
Icon = config.Icon or nil,
IconSize = config.IconSize or 23,
Type = config.Type or "Toggle",
Callback = config.Callback or function() end,
UIElements = {},
}
toggleElement.ToggleFrame = Modules.load("ElementBase")({
Title = toggleElement.Title,
Desc = toggleElement.Desc,
Window = config.Window,
Parent = config.Parent,
TextOffset = 52,
Hover = false,
Tab = config.Tab,
Index = config.Index,
ElementTable = toggleElement,
ParentConfig = config,
Tags = config.Tags,
})
local canCallback = true
if toggleElement.Value == nil then toggleElement.Value = false end
function toggleElement.Lock(self2)
toggleElement.Locked = true
canCallback = false
return toggleElement.ToggleFrame:Lock(toggleElement.LockedTitle)
end

function toggleElement.Unlock(self2)
toggleElement.Locked = false
canCallback = true
return toggleElement.ToggleFrame:Unlock()
end

if toggleElement.Locked then toggleElement:Lock() end
local initialValue = toggleElement.Value
local toggleFrame, toggleApi
if toggleElement.Type == "Toggle" then
toggleFrame, toggleApi = NewToggleComponent(
initialValue,
toggleElement.Icon,
toggleElement.IconSize,
toggleElement.ToggleFrame.UIElements.Main,
toggleElement.Callback,
config.Window.NewElements,
config
)
elseif toggleElement.Type == "Checkbox" then
toggleFrame, toggleApi =
NewCheckboxComponent(initialValue, toggleElement.Icon, toggleElement.IconSize, toggleElement.ToggleFrame.UIElements.Main, toggleElement.Callback, config)
else
error("Unknown Toggle Type: " .. tostring(toggleElement.Type))
end
toggleFrame.AnchorPoint = Vector2.new(1, config.Window.NewElements and 0 or 0.5)
toggleFrame.Position = UDim2.new(1, 0, config.Window.NewElements and 0 or 0.5, 0)
function toggleElement.Set(self2, toggled, isCallbackSkipped, animate)
if canCallback then
toggleApi:Set(toggled, isCallbackSkipped, animate or false)
initialValue = toggled
toggleElement.Value = toggled
end
end

toggleElement:Set(initialValue, false, config.Window.NewElements)
local guid = config.WindUI.GenerateGUID()
if config.Window.NewElements and toggleApi.Animate then
if toggleElement.Type == "Toggle" then
Creator.AddSignal(toggleFrame.ToggleFrame.Hitbox.InputBegan, function(input)
if not config.Window.IsToggleDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
config.WindUI.CurrentInput = guid
toggleApi:Animate(input, toggleElement)
end
end)
end
else
if toggleElement.Type == "Toggle" then
Creator.AddSignal(toggleFrame.ToggleFrame.Hitbox.MouseButton1Click, function() toggleElement:Set(not toggleElement.Value, nil, config.Window.NewElements) end)
elseif toggleElement.Type == "Checkbox" then
Creator.AddSignal(toggleFrame.MouseButton1Click, function() toggleElement:Set(not toggleElement.Value, nil, config.Window.NewElements) end)
end
end
return toggleElement.__type, toggleElement
end

return ToggleElement
end

function Modules.SliderElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local SliderElement = {}
local isDragging = false
function SliderElement.New(self, config)
local sliderElement = {
__type = "Slider",
Title = config.Title or nil,
Desc = config.Desc or nil,
Locked = config.Locked or nil,
LockedTitle = config.LockedTitle,
Value = config.Value or {},
Icons = config.Icons or nil,
IsTooltip = config.IsTooltip or false,
IsTextbox = config.IsTextbox,
Step = config.Step or 1,
Callback = config.Callback or function() end,
UIElements = {},
IsFocusing = false,
Width = config.Width or 130,
TextBoxWidth = config.Window.NewElements and 40 or 30,
ThumbSize = 13,
IconSize = 26,
}
if sliderElement.Icons == {} then sliderElement.Icons = { From = "sfsymbols:sunMinFill", To = "sfsymbols:sunMaxFill" } end
if sliderElement.IsTextbox == nil and sliderElement.Title == nil then
sliderElement.IsTextbox = false
else
sliderElement.IsTextbox = sliderElement.IsTextbox ~= false
end
local isTouch
local connection
local connection2
local default = sliderElement.Value.Default or sliderElement.Value.Min or 0
local default2 = default
local default3 = (default - (sliderElement.Value.Min or 0)) / ((sliderElement.Value.Max or 100) - (sliderElement.Value.Min or 0))
local canChange = true
local isDecimalStep = sliderElement.Step % 1 ~= 0
local function FormatValue(number)
if isDecimalStep then return tonumber(string.format("%.2f", number)) end
return math.floor(number + 0.5)
end

local function CalculateValue(rawValue)
if isDecimalStep then
return math.floor(rawValue / sliderElement.Step + 0.5) * sliderElement.Step
else
return math.floor(rawValue / sliderElement.Step + 0.5) * sliderElement.Step
end
end

local iconImage, iconImage2
local reservedWidth = 32
if sliderElement.Icons then
if sliderElement.Icons.From then
iconImage = Creator.Image(sliderElement.Icons.From, sliderElement.Icons.From, 0, config.Window.Folder, "SliderIconFrom", true, true, "SliderIconFrom")
iconImage.Size = UDim2.new(0, sliderElement.IconSize, 0, sliderElement.IconSize)
reservedWidth = reservedWidth + sliderElement.IconSize - 2
end
if sliderElement.Icons.To then
iconImage2 = Creator.Image(sliderElement.Icons.To, sliderElement.Icons.To, 0, config.Window.Folder, "SliderIconTo", true, true, "SliderIconTo")
iconImage2.Size = UDim2.new(0, sliderElement.IconSize, 0, sliderElement.IconSize)
reservedWidth = reservedWidth + sliderElement.IconSize - 2
end
end
sliderElement.SliderFrame = Modules.load("ElementBase")({
Title = sliderElement.Title,
Desc = sliderElement.Desc,
Parent = config.Parent,
TextOffset = sliderElement.Width,
Hover = false,
Tab = config.Tab,
Index = config.Index,
Window = config.Window,
ElementTable = sliderElement,
ParentConfig = config,
Tags = config.Tags,
})
sliderElement.UIElements.SliderIcon = Creator.NewRoundFrame(
99,
"Squircle",
{
ImageTransparency = 0.95,
Size = UDim2.new(1, not sliderElement.IsTextbox and -reservedWidth or (-sliderElement.TextBoxWidth - 8), 0, 4),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Name = "Frame",
ThemeTag = { ImageColor3 = "Text" },
},
{
Creator.NewRoundFrame(
99,
"Squircle",
{ Name = "Frame", Size = UDim2.new(default3, 0, 1, 0), ImageTransparency = 0.1, ThemeTag = { ImageColor3 = "Slider" } },
{
Creator.NewRoundFrame(
99,
"Squircle",
{
Size = UDim2.new(
0,
config.Window.NewElements and (sliderElement.ThumbSize * 2) or (sliderElement.ThumbSize + 2),
0,
config.Window.NewElements and (sliderElement.ThumbSize + 4) or (sliderElement.ThumbSize + 2)
),
Position = UDim2.new(1, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
ThemeTag = { ImageColor3 = "SliderThumb" },
Name = "Thumb",
},
{ Creator.NewRoundFrame(
999,
"SquircleGlass",
{ Size = UDim2.new(1, 0, 1, 0), ImageColor3 = Color3.new(1, 1, 1), Name = "Highlight", ImageTransparency = 0.5 }
) }
),
}
),
}
)
sliderElement.UIElements.SliderContainer = New(
"Frame",
{
Size = UDim2.new(sliderElement.Title == nil and 1 or 0, sliderElement.Title == nil and 0 or sliderElement.Width, 0, 0),
AutomaticSize = "Y",
Position = UDim2.new(1, sliderElement.IsTextbox and (config.Window.NewElements and -16 or 0) or 0, 0.5, 0),
AnchorPoint = Vector2.new(1, 0.5),
BackgroundTransparency = 1,
Parent = sliderElement.SliderFrame.UIElements.Main,
},
{
New(
"UIListLayout",
{
Padding = UDim.new(0, sliderElement.Title ~= nil and 8 or 12),
FillDirection = "Horizontal",
VerticalAlignment = "Center",
HorizontalAlignment = sliderElement.Icons
and (sliderElement.Icons.From and (sliderElement.Icons.To and "Center" or "Left") or sliderElement.Icons.To and "Right")
or "Center",
}
),
iconImage,
sliderElement.UIElements.SliderIcon,
iconImage2,
New(
"TextBox",
{
Size = UDim2.new(0, sliderElement.TextBoxWidth, 0, 0),
TextXAlignment = "Left",
Text = FormatValue(default),
ThemeTag = { TextColor3 = "Text" },
TextTransparency = 0.4,
AutomaticSize = "Y",
TextSize = 15,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
BackgroundTransparency = 1,
LayoutOrder = -1,
Visible = sliderElement.IsTextbox,
}
),
}
)
local tooltip
if sliderElement.IsTooltip then
tooltip = Modules.load("ToolTip").New(default, sliderElement.UIElements.SliderIcon.Frame.Thumb, true, "Secondary", "Small", false)
tooltip.Container.AnchorPoint = Vector2.new(0.5, 1)
tooltip.Container.Position = UDim2.new(0.5, 0, 0, -8)
end
function sliderElement.Lock(self2)
sliderElement.Locked = true
canChange = false
return sliderElement.SliderFrame:Lock(sliderElement.LockedTitle)
end

function sliderElement.Unlock(self2)
sliderElement.Locked = false
canChange = true
return sliderElement.SliderFrame:Unlock()
end

if sliderElement.Locked then sliderElement:Lock() end
local containerFrame = config.Tab.UIElements.ContainerFrame
function sliderElement.Set(self2, self3, input)
if canChange then
if
not sliderElement.IsFocusing
and not isDragging
and (not input or (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch))
then
if input then
isTouch = (input.UserInputType == Enum.UserInputType.Touch)
containerFrame.ScrollingEnabled = false
isDragging = true
local positionX = isTouch and input.Position.X or UserInputService:GetMouseLocation().X
local clampValue =
math.clamp((positionX - sliderElement.UIElements.SliderIcon.AbsolutePosition.X) / sliderElement.UIElements.SliderIcon.AbsoluteSize.X, 0, 1)
self3 = CalculateValue(sliderElement.Value.Min + clampValue * (sliderElement.Value.Max - sliderElement.Value.Min))
self3 = math.clamp(self3, sliderElement.Value.Min or 0, sliderElement.Value.Max or 100)
if self3 ~= default2 then
Tween(sliderElement.UIElements.SliderIcon.Frame, 0.05, { Size = UDim2.new(clampValue, 0, 1, 0) }):Play()
sliderElement.UIElements.SliderContainer.TextBox.Text = FormatValue(self3)
if tooltip then tooltip.TitleFrame.Text = FormatValue(self3) end
sliderElement.Value.Default = FormatValue(self3)
default2 = self3
Creator.SafeCallback(sliderElement.Callback, FormatValue(self3))
end
connection = Creator.AddSignal(RunService.RenderStepped, function()
local positionX2 = isTouch and input.Position.X or UserInputService:GetMouseLocation().X
local clampValue2 =
math.clamp((positionX2 - sliderElement.UIElements.SliderIcon.AbsolutePosition.X) / sliderElement.UIElements.SliderIcon.AbsoluteSize.X, 0, 1)
self3 = CalculateValue(sliderElement.Value.Min + clampValue2 * (sliderElement.Value.Max - sliderElement.Value.Min))
if self3 ~= default2 then
Tween(sliderElement.UIElements.SliderIcon.Frame, 0.05, { Size = UDim2.new(clampValue2, 0, 1, 0) }):Play()
sliderElement.UIElements.SliderContainer.TextBox.Text = FormatValue(self3)
if tooltip then tooltip.TitleFrame.Text = FormatValue(self3) end
sliderElement.Value.Default = FormatValue(self3)
default2 = self3
Creator.SafeCallback(sliderElement.Callback, FormatValue(self3))
end
end)

connection2 = Creator.AddSignal(UserInputService.InputEnded, function(input2)
if (input2.UserInputType == Enum.UserInputType.MouseButton1 or input2.UserInputType == Enum.UserInputType.Touch) and input == input2 then
connection:Disconnect()
connection2:Disconnect()
isDragging = false
containerFrame.ScrollingEnabled = true
config.WindUI.CurrentInput = nil
if config.Window.NewElements then
Tween(
sliderElement.UIElements.SliderIcon.Frame.Thumb,
0.2,
{
ImageTransparency = 0,
Size = UDim2.new(
0,
config.Window.NewElements and (sliderElement.ThumbSize * 2) or (sliderElement.ThumbSize + 2),
0,
config.Window.NewElements and (sliderElement.ThumbSize + 4) or (sliderElement.ThumbSize + 2)
),
},
Enum.EasingStyle.Quint,
Enum.EasingDirection.InOut
):Play()
end
if tooltip then tooltip:Close(false) end
end
end)
else
self3 = math.clamp(self3, sliderElement.Value.Min or 0, sliderElement.Value.Max or 100)
local clampValue = math.clamp((self3 - (sliderElement.Value.Min or 0)) / ((sliderElement.Value.Max or 100) - (sliderElement.Value.Min or 0)), 0, 1)
self3 = CalculateValue(sliderElement.Value.Min + clampValue * (sliderElement.Value.Max - sliderElement.Value.Min))
if self3 ~= default2 then
Tween(sliderElement.UIElements.SliderIcon.Frame, 0.05, { Size = UDim2.new(clampValue, 0, 1, 0) }):Play()
sliderElement.UIElements.SliderContainer.TextBox.Text = FormatValue(self3)
if tooltip then tooltip.TitleFrame.Text = FormatValue(self3) end
sliderElement.Value.Default = FormatValue(self3)
default2 = self3
Creator.SafeCallback(sliderElement.Callback, FormatValue(self3))
end
end
end
end
end

function sliderElement.SetMax(self2, max)
sliderElement.Value.Max = max
local number = tonumber(sliderElement.Value.Default) or default2
if number > max then
sliderElement:Set(max)
else
local clampValue = math.clamp((number - (sliderElement.Value.Min or 0)) / (max - (sliderElement.Value.Min or 0)), 0, 1)
Tween(sliderElement.UIElements.SliderIcon.Frame, 0.1, { Size = UDim2.new(clampValue, 0, 1, 0) }):Play()
end
end

function sliderElement.SetMin(self2, min)
sliderElement.Value.Min = min
local number = tonumber(sliderElement.Value.Default) or default2
if number < min then
sliderElement:Set(min)
else
local clampValue = math.clamp((number - min) / ((sliderElement.Value.Max or 100) - min), 0, 1)
Tween(sliderElement.UIElements.SliderIcon.Frame, 0.1, { Size = UDim2.new(clampValue, 0, 1, 0) }):Play()
end
end

Creator.AddSignal(sliderElement.UIElements.SliderContainer.TextBox.FocusLost, function(enterPressed)
local number = tonumber(sliderElement.UIElements.SliderContainer.TextBox.Text)
if number then
sliderElement:Set(number)
else
sliderElement.UIElements.SliderContainer.TextBox.Text = FormatValue(default2)
if tooltip then tooltip.TitleFrame.Text = FormatValue(default2) end
end
end)

local guid = config.WindUI.GenerateGUID()
Creator.AddSignal(sliderElement.UIElements.SliderContainer.InputBegan, function(input)
if sliderElement.Locked or isDragging then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
config.WindUI.CurrentInput = guid
sliderElement:Set(default, input)
if config.Window.NewElements then
Tween(
sliderElement.UIElements.SliderIcon.Frame.Thumb,
0.24,
{
ImageTransparency = 0.85,
Size = UDim2.new(0, (config.Window.NewElements and (sliderElement.ThumbSize * 2) or sliderElement.ThumbSize) + 8, 0, sliderElement.ThumbSize + 8),
},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
if tooltip then tooltip:Open() end
end
end)

return sliderElement.__type, sliderElement
end

return SliderElement
end

function Modules.ProgressBarElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local ProgressBarElement = {}
local function ToFiniteNumber(number)
local number2 = tonumber(number)
if number2 == nil or number2 ~= number2 or math.abs(number2) == math.huge then return nil end
return number2
end

local function FormatNumber(number)
if number % 1 == 0 then return tostring(number) end
return tostring(tonumber(string.format("%.2f", number)))
end

function ProgressBarElement.New(self, config)
local valueConfig = typeof(config.Value) == "table" and config.Value or {}
local minNumber = ToFiniteNumber(valueConfig.Min) or ToFiniteNumber(config.Min) or 0
local maxNumber = ToFiniteNumber(valueConfig.Max) or ToFiniteNumber(config.Max) or 100
if minNumber > maxNumber then
minNumber, maxNumber = maxNumber, minNumber
end
local currentNumber = typeof(config.Value) == "number" and config.Value or ToFiniteNumber(valueConfig.Default) or ToFiniteNumber(config.Default) or minNumber
currentNumber = ToFiniteNumber(currentNumber) or minNumber
local isIndeterminate = config.Indeterminate == true
local showValue = config.ShowValue
if showValue == nil then showValue = not isIndeterminate end
local maxValue = math.max(ToFiniteNumber(config.ValueWidth) or 44, 0)
local progressBarElement = {
__type = "ProgressBar",
Title = config.Title or "Progress",
Desc = config.Desc or nil,
Value = { Min = minNumber, Max = maxNumber, Default = math.clamp(currentNumber, minNumber, maxNumber) },
ShowValue = showValue,
DisplayMode = config.DisplayMode or "Percent",
Format = config.Format,
Animate = config.Animate ~= false,
AnimationDuration = math.max(ToFiniteNumber(config.AnimationDuration) or 0.15, 0),
Indeterminate = isIndeterminate,
IndeterminateText = config.IndeterminateText or "",
Speed = math.max(ToFiniteNumber(config.Speed) or 1, 0.01),
ControlGap = math.max(ToFiniteNumber(config.ControlGap) or 16, 0),
UIElements = {},
Width = math.max(ToFiniteNumber(config.Width) or 160, 0),
ValueWidth = maxValue,
}
local function GetRatio(current)
if progressBarElement.Value.Max == progressBarElement.Value.Min then return current >= progressBarElement.Value.Max and 1 or 0 end
return math.clamp((current - progressBarElement.Value.Min) / (progressBarElement.Value.Max - progressBarElement.Value.Min), 0, 1)
end

local function GetValueText(current, ratio)
if progressBarElement.Indeterminate then return tostring(progressBarElement.IndeterminateText) end
local percent = ratio * 100
if typeof(progressBarElement.Format) == "function" then
local success, success2 = pcall(progressBarElement.Format, current, percent, progressBarElement.Value.Min, progressBarElement.Value.Max)
if success and success2 ~= nil then return tostring(success2) end
end
if progressBarElement.DisplayMode == "Value" then
return FormatNumber(current)
elseif progressBarElement.DisplayMode == "Fraction" then
return FormatNumber(current) .. "/" .. FormatNumber(progressBarElement.Value.Max)
end
return tostring(math.floor(percent + 0.5)) .. "%"
end

progressBarElement.ProgressBarFrame = Modules.load("ElementBase")({
Title = progressBarElement.Title,
Desc = progressBarElement.Desc,
Parent = config.Parent,
TextOffset = progressBarElement.Width + progressBarElement.ControlGap,
Hover = false,
Tab = config.Tab,
Index = config.Index,
Window = config.Window,
ElementTable = progressBarElement,
ParentConfig = config,
Tags = config.Tags,
})
progressBarElement.UIElements.Fill = Creator.NewRoundFrame(
99,
"Squircle",
{
Name = "Fill",
Size = progressBarElement.Indeterminate and UDim2.new(0.3, 0, 1, 0) or UDim2.new(GetRatio(progressBarElement.Value.Default), 0, 1, 0),
Position = progressBarElement.Indeterminate and UDim2.new(-0.3, 0, 0, 0) or UDim2.new(0, 0, 0, 0),
ThemeTag = { ImageColor3 = "ProgressBar" },
}
)
progressBarElement.UIElements.Bar = Creator.NewRoundFrame(
99,
"Squircle",
{
Name = "Bar",
Size = UDim2.new(1, progressBarElement.ShowValue and -(progressBarElement.ValueWidth + 8) or 0, 0, 6),
ClipsDescendants = true,
ImageTransparency = 0.9,
ThemeTag = { ImageColor3 = "ProgressBarTrack", ImageTransparency = "ProgressBarTrackTransparency" },
},
{ progressBarElement.UIElements.Fill }
)
progressBarElement.UIElements.Value = New(
"TextLabel",
{
Name = "Value",
Size = UDim2.new(0, progressBarElement.ValueWidth, 0, 20),
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
Text = GetValueText(progressBarElement.Value.Default, GetRatio(progressBarElement.Value.Default)),
TextSize = 14,
TextTransparency = 0.25,
TextTruncate = "AtEnd",
TextXAlignment = "Right",
Visible = progressBarElement.ShowValue,
ThemeTag = { TextColor3 = "ProgressBarText" },
}
)
progressBarElement.UIElements.Container = New(
"Frame",
{
Name = "ProgressBarContainer",
Size = UDim2.new(0, progressBarElement.Width, 0, 36),
Position = UDim2.new(1, 0, config.Window.NewElements and 0 or 0.5, 0),
AnchorPoint = Vector2.new(1, config.Window.NewElements and 0 or 0.5),
BackgroundTransparency = 1,
Parent = progressBarElement.ProgressBarFrame.UIElements.Main,
},
{
New("UIListLayout", { Padding = UDim.new(0, 8), FillDirection = "Horizontal", HorizontalAlignment = "Right", VerticalAlignment = "Center" }),
progressBarElement.UIElements.Bar,
progressBarElement.UIElements.Value,
}
)
if progressBarElement.Indeterminate then
local activeTween = Tween(
progressBarElement.UIElements.Fill,
1 / progressBarElement.Speed,
{ Position = UDim2.new(1, 0, 0, 0) },
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,
-1
)
Creator.AddSignal(progressBarElement.UIElements.Bar.Destroying, function() activeTween:Cancel() end)
activeTween:Play()
end
local function Update(newValue, skipAnimation)
local number = ToFiniteNumber(newValue)
if number == nil then return progressBarElement.Value.Default end
number = math.clamp(number, progressBarElement.Value.Min, progressBarElement.Value.Max)
progressBarElement.Value.Default = number
local ratio = GetRatio(number)
local size = UDim2.new(ratio, 0, 1, 0)
if progressBarElement.UIElements.Fill and not progressBarElement.Indeterminate then
if skipAnimation or not progressBarElement.Animate or progressBarElement.AnimationDuration <= 0 then
progressBarElement.UIElements.Fill.Size = size
else
Tween(progressBarElement.UIElements.Fill, progressBarElement.AnimationDuration, { Size = size }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end
progressBarElement.UIElements.Value.Text = GetValueText(number, ratio)
return number
end

function progressBarElement.Set(self2, newValue) return Update(newValue, false) end

function progressBarElement.Get(self2) return progressBarElement.Value.Default end

function progressBarElement.GetPercentage(self2) return GetRatio(progressBarElement.Value.Default) * 100 end

function progressBarElement.SetRange(self2, min, max)
min = ToFiniteNumber(min)
max = ToFiniteNumber(max)
if min == nil or max == nil then return progressBarElement.Value.Min, progressBarElement.Value.Max end
if min > max then
min, max = max, min
end
progressBarElement.Value.Min = min
progressBarElement.Value.Max = max
Update(progressBarElement.Value.Default, false)
return min, max
end

function progressBarElement.SetMin(self2, min)
min = ToFiniteNumber(min)
if min == nil then return progressBarElement.Value.Min end
progressBarElement:SetRange(min, math.max(min, progressBarElement.Value.Max))
return progressBarElement.Value.Min
end

function progressBarElement.SetMax(self2, max)
max = ToFiniteNumber(max)
if max == nil then return progressBarElement.Value.Max end
progressBarElement:SetRange(math.min(progressBarElement.Value.Min, max), max)
return progressBarElement.Value.Max
end

Update(progressBarElement.Value.Default, true)
return progressBarElement.__type, progressBarElement
end

return ProgressBarElement
end

function Modules.KeybindElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local KeybindElement = { UICorner = 6, UIPadding = 8 }
local NewLabelComponent = Modules.load("LabelComponent").New
function KeybindElement.New(self, config)
local function NormalizeKeyCode(keyCode)
if typeof(keyCode) == "EnumItem" then
return keyCode.Name
elseif type(keyCode) == "string" then
return keyCode
else
return "F"
end
end

local keybindElement = {
__type = "Keybind",
Title = config.Title or "Keybind",
Desc = config.Desc or nil,
Locked = config.Locked or false,
LockedTitle = config.LockedTitle,
Value = NormalizeKeyCode(config.Value) or "F",
Callback = config.Callback or function() end,
CanChange = config.CanChange ~= false,
Blacklist = config.Blacklist or {},
Picking = false,
UIElements = {},
}
local blacklist = {}
for _, blacklisted in next, keybindElement.Blacklist do
table.insert(blacklist, Enum.KeyCode[NormalizeKeyCode(blacklisted)])
end
table.insert(blacklist, Enum.KeyCode[NormalizeKeyCode("Escape")])
local canPick = true
keybindElement.KeybindFrame = Modules.load("ElementBase")({
Title = keybindElement.Title,
Desc = keybindElement.Desc,
Parent = config.Parent,
TextOffset = 85,
Hover = keybindElement.CanChange,
Tab = config.Tab,
Index = config.Index,
Window = config.Window,
ElementTable = keybindElement,
ParentConfig = config,
Tags = config.Tags,
})
keybindElement.UIElements.Keybind =
NewLabelComponent(keybindElement.Value, nil, keybindElement.KeybindFrame.UIElements.Main, nil, config.Window.NewElements and 12 or 10)
keybindElement.UIElements.Keybind.Size = UDim2.new(0, 24 + keybindElement.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X, 0, 42)
keybindElement.UIElements.Keybind.AnchorPoint = Vector2.new(1, 0.5)
keybindElement.UIElements.Keybind.Position = UDim2.new(1, 0, 0.5, 0)
keybindElement.UIElements.Keybind.Interactable = false
New("UIScale", { Parent = keybindElement.UIElements.Keybind, Scale = 0.85 })
Creator.AddSignal(
keybindElement.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal("TextBounds"),
function() keybindElement.UIElements.Keybind.Size = UDim2.new(0, 24 + keybindElement.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X, 0, 42) end
)
function keybindElement.Lock(self2)
keybindElement.Locked = true
canPick = false
return keybindElement.KeybindFrame:Lock(keybindElement.LockedTitle)
end

function keybindElement.Unlock(self2)
keybindElement.Locked = false
canPick = true
return keybindElement.KeybindFrame:Unlock()
end

function keybindElement.Set(self2, newKey)
local normalizedKey = NormalizeKeyCode(newKey)
keybindElement.Value = normalizedKey
keybindElement.UIElements.Keybind.Frame.Frame.TextLabel.Text = normalizedKey
end

if keybindElement.Locked then keybindElement:Lock() end
local connection
Creator.AddSignal(keybindElement.KeybindFrame.UIElements.Main.MouseButton1Click, function()
if canPick then
if keybindElement.CanChange then
keybindElement.Picking = true
keybindElement.UIElements.Keybind.Frame.Frame.TextLabel.Text = "..."
local connection2
connection2 = Creator.AddSignal(UserInputService.InputBegan, function(input)
local name
if input.UserInputType == Enum.UserInputType.Keyboard then
if table.find(blacklist, input.KeyCode) then
name = nil
return
else
name = input.KeyCode.Name
end
elseif input.UserInputType == Enum.UserInputType.MouseButton1 and not table.find(blacklist, "MouseLeftButton") then
name = "MouseLeftButton"
elseif input.UserInputType == Enum.UserInputType.MouseButton2 and not table.find(blacklist, "MouseRightButton") then
name = "MouseRightButton"
end
if connection then connection:Disconnect() end
connection = Creator.AddSignal(UserInputService.InputEnded, function(input2)
if
name
and (
input2.KeyCode.Name == name
or name == "MouseLeft" and input2.UserInputType == Enum.UserInputType.MouseButton1
or name == "MouseRight" and input2.UserInputType == Enum.UserInputType.MouseButton2
)
then
keybindElement.Picking = false
keybindElement.UIElements.Keybind.Frame.Frame.TextLabel.Text = name
keybindElement.Value = name
connection2:Disconnect()
connection:Disconnect()
end
end)
end)
end
end
end)

Creator.AddSignal(UserInputService.InputBegan, function(input, gameProcessed)
if UserInputService:GetFocusedTextBox() then return end
if not canPick then return end
if keybindElement.Picking then return end
if input.UserInputType == Enum.UserInputType.Keyboard then
if input.KeyCode.Name == keybindElement.Value then Creator.SafeCallback(keybindElement.Callback, input.KeyCode.Name) end
elseif input.UserInputType == Enum.UserInputType.MouseButton1 and keybindElement.Value == "MouseLeft" then
Creator.SafeCallback(keybindElement.Callback, "MouseLeft")
elseif input.UserInputType == Enum.UserInputType.MouseButton2 and keybindElement.Value == "MouseRight" then
Creator.SafeCallback(keybindElement.Callback, "MouseRight")
end
end)

return keybindElement.__type, keybindElement
end

return KeybindElement
end

function Modules.InputElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local InputElement = { UICorner = 8, UIPadding = 8 }
local NewButtonComponent = Modules.load("ButtonComponent").New
local NewInputComponent = Modules.load("InputComponent").New
function InputElement.New(self, config)
local inputElement = {
__type = "Input",
Title = config.Title or "Input",
Desc = config.Desc or nil,
Type = config.Type or "Input",
Locked = config.Locked or false,
LockedTitle = config.LockedTitle,
InputIcon = config.InputIcon or false,
Placeholder = config.Placeholder or "Enter Text...",
Value = config.Value or "",
Callback = config.Callback or function() end,
ClearTextOnFocus = config.ClearTextOnFocus or false,
UIElements = {},
Width = 150,
}
local canCallback = true
inputElement.InputFrame = Modules.load("ElementBase")({
Title = inputElement.Title,
Desc = inputElement.Desc,
Parent = config.Parent,
TextOffset = inputElement.Width,
Hover = false,
Tab = config.Tab,
Index = config.Index,
Window = config.Window,
ElementTable = inputElement,
ParentConfig = config,
Tags = config.Tags,
})
local inputFrame = NewInputComponent(
inputElement.Placeholder,
inputElement.InputIcon,
inputElement.Type == "Textarea" and inputElement.InputFrame.UIElements.Container or inputElement.InputFrame.UIElements.Main,
inputElement.Type,
function(text) inputElement:Set(text, true) end,
nil,
config.Window.NewElements and 12 or 10,
inputElement.ClearTextOnFocus
)
if inputElement.Type ~= "Textarea" then
inputFrame.Size = UDim2.new(0, inputElement.Width, 0, 36)
inputFrame.Position = UDim2.new(1, 0, config.Window.NewElements and 0 or 0.5, 0)
inputFrame.AnchorPoint = Vector2.new(1, config.Window.NewElements and 0 or 0.5)
else
inputFrame.Size = UDim2.new(1, 0, 0, 148)
end
function inputElement.Lock(self2)
inputElement.Locked = true
canCallback = false
return inputElement.InputFrame:Lock(inputElement.LockedTitle)
end

function inputElement.Unlock(self2)
inputElement.Locked = false
canCallback = true
return inputElement.InputFrame:Unlock()
end

function inputElement.Set(self2, newText, skipCallback)
if canCallback then
inputElement.Value = newText
Creator.SafeCallback(inputElement.Callback, newText)
if not skipCallback then inputFrame.Frame.Frame.TextBox.Text = newText end
end
end

function inputElement.SetPlaceholder(self2, placeholderText)
inputFrame.Frame.Frame.TextBox.PlaceholderText = placeholderText
inputElement.Placeholder = placeholderText
end

inputElement:Set(inputElement.Value)
if inputElement.Locked then inputElement:Lock() end
return inputElement.__type, inputElement
end

return InputElement
end

function Modules.DividerElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local DividerElement = {}
function DividerElement.New(self, config)
local frame = New(
"Frame",
{
Size = config.ParentType ~= "Group" and UDim2.new(1, 0, 0, 1) or UDim2.new(0, 1, 1, 0),
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 0.9,
ThemeTag = { BackgroundColor3 = "Text" },
}
)
local frame2 = New(
"Frame",
{ Parent = config.Parent, Size = config.ParentType ~= "Group" and UDim2.new(1, -7, 0, 7) or UDim2.new(0, 7, 1, -7), BackgroundTransparency = 1 },
{ frame }
)
return "Divider", { __type = "Divider", ElementFrame = frame2 }
end

return DividerElement
end

function Modules.DropdownMenu()
local DropdownMenu = {}
local mouse = safeCloneref(game:GetService("Players")).LocalPlayer:GetMouse()
local currentCamera = safeCloneref(game:GetService("Workspace")).CurrentCamera
local currentCamera2 = workspace.CurrentCamera
local NewInputComponent = Modules.load("InputComponent").New
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local imageTransparency = 0.67
function DropdownMenu.New(config, config2, element, dropdownType)
local DropdownMenu2 = {}
if not config2.Callback then dropdownType = "Menu" end
config2.UIElements.UIListLayout = New("UIListLayout", { Padding = UDim.new(0, element.MenuPadding / 1.5), FillDirection = "Vertical", HorizontalAlignment = "Center" })
config2.UIElements.Menu = Creator.NewRoundFrame(
element.MenuCorner,
"Squircle",
{ ThemeTag = { ImageColor3 = "DropdownBackground" }, ImageTransparency = 1, Size = UDim2.new(1, 0, 1, 0), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(
1,
0,
0,
0
) },
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, element.MenuPadding),
PaddingLeft = UDim.new(0, element.MenuPadding),
PaddingRight = UDim.new(0, element.MenuPadding),
PaddingBottom = UDim.new(0, element.MenuPadding),
}
),
New("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, element.MenuPadding) }),
New(
"Frame",
{
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, config2.SearchBarEnabled and -element.MenuPadding - element.SearchBarHeight),
ClipsDescendants = true,
LayoutOrder = 999,
Name = "Frame",
},
{
New("UICorner", { CornerRadius = UDim.new(0, element.MenuCorner - element.MenuPadding) }),
New(
"ScrollingFrame",
{
Size = UDim2.new(1, 0, 1, 0),
ScrollBarThickness = 0,
ScrollingDirection = "Y",
AutomaticCanvasSize = "Y",
CanvasSize = UDim2.new(0, 0, 0, 0),
BackgroundTransparency = 1,
ScrollBarImageTransparency = 1,
},
{ config2.UIElements.UIListLayout }
),
}
),
}
)
config2.UIElements.MenuCanvas = New(
"Frame",
{
Size = UDim2.new(0, config2.MenuWidth, 0, 300),
BackgroundTransparency = 1,
Position = UDim2.new(-10, 0, -10, 0),
Visible = false,
Active = false,
Parent = config.WindUI.DropdownGui,
AnchorPoint = Vector2.new(1, 0),
},
{ config2.UIElements.Menu, New("UISizeConstraint", { MinSize = Vector2.new(170, 0), MaxSize = Vector2.new(300, 400) }) }
)
local function RecalculateCanvasSize()
config2.UIElements.Menu.Frame.ScrollingFrame.CanvasSize = UDim2.fromOffset(0, config2.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function RecalculateListSize()
local absoluteSizeY = config.WindUI.DropdownGui.AbsoluteSize.Y
local absoluteContentSizeY = config2.UIElements.UIListLayout.AbsoluteContentSize.Y / config.UIScale
local searchBarHeight = config2.SearchBarEnabled and (element.SearchBarHeight + (element.MenuPadding * 3)) or (element.MenuPadding * 2)
local absoluteContentSizeY2 = absoluteContentSizeY + searchBarHeight
if absoluteContentSizeY2 > absoluteSizeY then
config2.UIElements.MenuCanvas.Size = UDim2.fromOffset(config2.UIElements.MenuCanvas.AbsoluteSize.X, absoluteSizeY)
else
config2.UIElements.MenuCanvas.Size = UDim2.fromOffset(config2.UIElements.MenuCanvas.AbsoluteSize.X, absoluteContentSizeY2)
end
end

local function UpdatePosition()
if not config2.UIElements.MenuCanvas.Visible then return end
local dropdown = config2.UIElements.Dropdown or config2.DropdownFrame.UIElements.Main
local menuCanvas = config2.UIElements.MenuCanvas
local viewportSizeY = currentCamera.ViewportSize.Y - (dropdown.AbsolutePosition.Y + dropdown.AbsoluteSize.Y) - element.MenuPadding - 54
local absoluteSizeY = menuCanvas.AbsoluteSize.Y + element.MenuPadding
local absoluteSizeY2 = -54
if viewportSizeY < absoluteSizeY then absoluteSizeY2 = absoluteSizeY - viewportSizeY - 54 end
menuCanvas.Position = UDim2.new(
0,
dropdown.AbsolutePosition.X + dropdown.AbsoluteSize.X,
0,
dropdown.AbsolutePosition.Y + dropdown.AbsoluteSize.Y - absoluteSizeY2 + (element.MenuPadding * 2)
)
end

local menuResult
function DropdownMenu2.Display(self)
local values = config2.Values
local displayText = ""
if config2.Multi then
local selectedLookup = {}
if typeof(config2.Value) == "table" then
for index, selectedItem in ipairs(config2.Value) do
local title = typeof(selectedItem) == "table" and selectedItem.Title or selectedItem
selectedLookup[title] = true
end
end
for index, optionItem in ipairs(values) do
local title = typeof(optionItem) == "table" and optionItem.Title or optionItem
if selectedLookup[title] then displayText = displayText .. title .. ", " end
end
if #displayText > 0 then displayText = displayText:sub(1, #displayText - 2) end
else
displayText = typeof(config2.Value) == "table" and (config2.Value.Title or config2.Value[1]) or config2.Value or ""
end
if config2.UIElements.Dropdown then config2.UIElements.Dropdown.Frame.Frame.TextLabel.Text = (displayText == "" and "--" or displayText) end
end

local function Callback(selection)
DropdownMenu2:Display()
if config2.Locked then return end
if config2.Callback then
task.spawn(function()
if config2.Locked then return end
Creator.SafeCallback(config2.Callback, config2.Value)
end)
else
task.spawn(function()
if config2.Locked then return end
Creator.SafeCallback(selection)
end)
end
end

function DropdownMenu2.LockValues(self, lockedValues)
if not lockedValues then return end
for _, tab in next, config2.Tabs do
if tab and tab.UIElements and tab.UIElements.TabItem then
local name = tab.Name
local isLocked = false
for _, lockedValue in next, lockedValues do
if name == lockedValue then
isLocked = true
break
end
end
if isLocked then
Tween(tab.UIElements.TabItem, 0.1, { ImageTransparency = 1 }):Play()
Tween(tab.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = 0.6 }):Play()
if tab.UIElements.TabIcon then Tween(tab.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = 0.6 }):Play() end
tab.UIElements.TabItem.Active = false
tab.Locked = true
else
if tab.Selected then
Tween(tab.UIElements.TabItem, 0.1, { ImageTransparency = imageTransparency }):Play()
Tween(tab.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = 0 }):Play()
if tab.UIElements.TabIcon then Tween(tab.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = 0 }):Play() end
else
Tween(tab.UIElements.TabItem, 0.1, { ImageTransparency = 1 }):Play()
Tween(tab.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = dropdownType == "Dropdown" and 0.4 or 0.05 }):Play()
if tab.UIElements.TabIcon then
Tween(tab.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = dropdownType == "Dropdown" and 0.2 or 0 }):Play()
end
end
tab.UIElements.TabItem.Active = true
tab.Locked = false
end
end
end
end

function DropdownMenu2.Refresh(self, values)
if config.Window.Destroyed then return end
local pool = {}
local keep = {}
local canReuse = dropdownType == "Dropdown"
if canReuse then
for _, option in next, values do
if typeof(option) == "table" and option.Type == "Divider" then
canReuse = false
break
end
end
end
if canReuse then
for _, tab in next, config2.Tabs or {} do
local tabItem = tab.UIElements and tab.UIElements.TabItem
if tabItem and tabItem.Parent and tab.Name ~= nil then
local poolItem = pool[tab.Name]
if not poolItem then
poolItem = {}
pool[tab.Name] = poolItem
end
table.insert(poolItem, tab)
end
end
config2.UIElements.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
else
for _, menuChild in next, config2.UIElements.Menu.Frame.ScrollingFrame:GetChildren() do
if not menuChild:IsA("UIListLayout") then menuChild:Destroy() end
end
end
config2.Tabs = {}
if config2.Multi and typeof(config2.Value) == "string" then
for _, option in next, values do
if (typeof(option) == "table" and option.Title or option) == config2.Value then
config2.Value = { option }
break
end
end
end
local function IsSel(name)
if config2.Multi then
if typeof(config2.Value) == "table" then
for index, selectedItem in ipairs(config2.Value) do
if (typeof(selectedItem) == "table" and selectedItem.Title or selectedItem) == name then return true end
end
end
return false
end
return (typeof(config2.Value) == "table" and config2.Value.Title or config2.Value) == name
end

if config2.SearchBarEnabled then
if not menuResult then
menuResult = NewInputComponent("Search...", "search", config2.UIElements.Menu, nil, function(query)
local lowerText = string.lower(query)
for _, tab in next, config2.Tabs do
tab.UIElements.TabItem.Visible = string.find(string.lower(tab.Name), lowerText, 1, true) ~= nil
end
RecalculateListSize()
RecalculateCanvasSize()
end, true)

menuResult.Size = UDim2.new(1, 0, 0, element.SearchBarHeight)
menuResult.Position = UDim2.new(0, 0, 0, 0)
menuResult.Name = "SearchBar"
end
end
for key, option in next, values do
local reusedItem
if canReuse and option.Type ~= "Divider" then
local poolItem = pool[typeof(option) == "table" and option.Title or option]
local poolItemItem = poolItem and poolItem[1]
if
poolItemItem
and poolItemItem.Desc == (typeof(option) == "table" and option.Desc or nil)
and poolItemItem.Icon == (typeof(option) == "table" and option.Icon or nil)
and poolItemItem.IconSize == (typeof(option) == "table" and option.IconSize or nil)
and poolItemItem.Locked == (typeof(option) == "table" and option.Locked or false)
then
reusedItem = table.remove(poolItem, 1)
end
end
if reusedItem then
local tabItem = reusedItem.UIElements.TabItem
reusedItem.Original = option
reusedItem.Selected = IsSel(reusedItem.Name)
tabItem.LayoutOrder = key
tabItem.Visible = true
if not reusedItem.Locked then
local selected = reusedItem.Selected
tabItem.ImageTransparency = selected and imageTransparency or 1
tabItem.Frame.Title.TextLabel.TextTransparency = selected and 0 or 0.4
if reusedItem.UIElements.TabIcon then reusedItem.UIElements.TabIcon.ImageLabel.ImageTransparency = selected and 0 or 0.2 end
end
config2.Tabs[key] = reusedItem
keep[tabItem] = true
elseif option.Type ~= "Divider" then
local tabData = {
Name = typeof(option) == "table" and option.Title or option,
Desc = typeof(option) == "table" and option.Desc or nil,
Icon = typeof(option) == "table" and option.Icon or nil,
IconSize = typeof(option) == "table" and option.IconSize or nil,
Original = option,
Selected = false,
Locked = typeof(option) == "table" and option.Locked or false,
UIElements = {},
}
local iconImage
if tabData.Icon then
iconImage = Creator.Image(tabData.Icon, tabData.Icon, 0, config.Window.Folder, "Dropdown", true)
iconImage.Size = UDim2.new(0, tabData.IconSize or element.TabIcon, 0, tabData.IconSize or element.TabIcon)
iconImage.ImageLabel.ImageTransparency = dropdownType == "Dropdown" and 0.2 or 0
tabData.UIElements.TabIcon = iconImage
end
tabData.UIElements.TabItem = Creator.NewRoundFrame(
element.MenuCorner - element.MenuPadding,
"Squircle",
{
Size = UDim2.new(1, 0, 0, 36),
AutomaticSize = tabData.Desc and "Y",
ImageTransparency = 1,
Parent = config2.UIElements.Menu.Frame.ScrollingFrame,
ThemeTag = { ImageColor3 = "DropdownTabBackground" },
Active = not tabData.Locked,
},
{
Creator.NewRoundFrame(
element.MenuCorner - element.MenuPadding,
"Glass-1.4",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "DropdownTabBorder" }, ImageTransparency = 1, Name = "Highlight" },
{}
),
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
New("UIListLayout", { Padding = UDim.new(0, element.TabPadding), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
New(
"UIPadding",
{
PaddingTop = UDim.new(0, element.TabPadding),
PaddingLeft = UDim.new(0, element.TabPadding),
PaddingRight = UDim.new(0, element.TabPadding),
PaddingBottom = UDim.new(0, element.TabPadding),
}
),
New("UICorner", { CornerRadius = UDim.new(0, element.MenuCorner - element.MenuPadding) }),
iconImage,
New(
"Frame",
{
Size = UDim2.new(1, iconImage and -element.TabPadding - element.TabIcon or 0, 0, 0),
BackgroundTransparency = 1,
AutomaticSize = "Y",
Name = "Title",
},
{
New(
"TextLabel",
{
Text = tabData.Name,
TextXAlignment = "Left",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
ThemeTag = { TextColor3 = "Text", BackgroundColor3 = "Text" },
TextSize = 15,
BackgroundTransparency = 1,
TextTransparency = dropdownType == "Dropdown" and 0.4 or 0.05,
LayoutOrder = 999,
AutomaticSize = "Y",
Size = UDim2.new(1, 0, 0, 0),
}
),
New(
"TextLabel",
{
Text = tabData.Desc or "",
TextXAlignment = "Left",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
ThemeTag = { TextColor3 = "Text", BackgroundColor3 = "Text" },
TextSize = 15,
BackgroundTransparency = 1,
TextTransparency = dropdownType == "Dropdown" and 0.6 or 0.35,
LayoutOrder = 999,
AutomaticSize = "Y",
TextWrapped = true,
Size = UDim2.new(1, 0, 0, 0),
Visible = tabData.Desc and true or false,
Name = "Desc",
}
),
New("UIListLayout", { Padding = UDim.new(0, element.TabPadding / 3), FillDirection = "Vertical" }),
}
),
}
),
},
true
)
if tabData.Locked then
tabData.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency = 0.6
if tabData.UIElements.TabIcon then tabData.UIElements.TabIcon.ImageLabel.ImageTransparency = 0.6 end
end
if config2.Multi and typeof(config2.Value) == "string" then
for _, optionValue in next, config2.Values do
if typeof(optionValue) == "table" then
if optionValue.Title == config2.Value then config2.Value = { optionValue } end
else
if optionValue == config2.Value then config2.Value = { config2.Value } end
end
end
end
if config2.Multi then
local selected = false
if typeof(config2.Value) == "table" then
for index, selectedItem in ipairs(config2.Value) do
local title = typeof(selectedItem) == "table" and selectedItem.Title or selectedItem
if title == tabData.Name then
selected = true
break
end
end
end
tabData.Selected = selected
else
local title = typeof(config2.Value) == "table" and config2.Value.Title or config2.Value
tabData.Selected = title == tabData.Name
end
if tabData.Selected and not tabData.Locked then
tabData.UIElements.TabItem.ImageTransparency = imageTransparency
tabData.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency = 0
if tabData.UIElements.TabIcon then tabData.UIElements.TabIcon.ImageLabel.ImageTransparency = 0 end
end
config2.Tabs[key] = tabData
tabData.UIElements.TabItem.LayoutOrder = key
keep[tabData.UIElements.TabItem] = true
DropdownMenu2:Display()
if dropdownType == "Dropdown" then
Creator.AddSignal(tabData.UIElements.TabItem.MouseButton1Click, function()
if config2.Locked or tabData.Locked then return end
if config2.Multi then
if not tabData.Selected then
tabData.Selected = true
Tween(tabData.UIElements.TabItem, 0.1, { ImageTransparency = imageTransparency }):Play()
Tween(tabData.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = 0 }):Play()
if tabData.UIElements.TabIcon then Tween(tabData.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = 0 }):Play() end
table.insert(config2.Value, tabData.Original)
else
if not config2.AllowNone and #config2.Value == 1 then return end
tabData.Selected = false
Tween(tabData.UIElements.TabItem, 0.1, { ImageTransparency = 1 }):Play()
Tween(tabData.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = 0.4 }):Play()
if tabData.UIElements.TabIcon then Tween(tabData.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = 0.2 }):Play() end
for key2, selectedItem in next, config2.Value do
if typeof(selectedItem) == "table" and (selectedItem.Title == tabData.Name) or (selectedItem == tabData.Name) then
table.remove(config2.Value, key2)
break
end
end
end
else
for _, tab in next, config2.Tabs do
Tween(tab.UIElements.TabItem, 0.1, { ImageTransparency = 1 }):Play()
Tween(tab.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = 0.4 }):Play()
if tab.UIElements.TabIcon then Tween(tab.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = 0.2 }):Play() end
tab.Selected = false
end
tabData.Selected = true
Tween(tabData.UIElements.TabItem, 0.1, { ImageTransparency = imageTransparency }):Play()
Tween(tabData.UIElements.TabItem.Frame.Title.TextLabel, 0.1, { TextTransparency = 0 }):Play()
if tabData.UIElements.TabIcon then Tween(tabData.UIElements.TabIcon.ImageLabel, 0.1, { ImageTransparency = 0 }):Play() end
config2.Value = tabData.Original
end
Callback()
end)
elseif dropdownType == "Menu" then
if not tabData.Locked then
Creator.AddSignal(
tabData.UIElements.TabItem.MouseEnter,
function() Tween(tabData.UIElements.TabItem, 0.08, { ImageTransparency = imageTransparency }):Play() end
)
Creator.AddSignal(tabData.UIElements.TabItem.InputEnded, function() Tween(tabData.UIElements.TabItem, 0.08, { ImageTransparency = 1 }):Play() end)
end
Creator.AddSignal(tabData.UIElements.TabItem.MouseButton1Click, function()
if config2.Locked or tabData.Locked then return end
Callback(option.Callback or function() end)
end)
end
else
Modules.load("DividerElement"):New({ Parent = config2.UIElements.Menu.Frame.ScrollingFrame })
end
end
if canReuse then
for _, menuChild in next, config2.UIElements.Menu.Frame.ScrollingFrame:GetChildren() do
if not menuChild:IsA("UIListLayout") and not keep[menuChild] then menuChild:Destroy() end
end
end
DropdownMenu2:Display()
RecalculateCanvasSize()
RecalculateListSize()
task.defer(function()
RecalculateCanvasSize()
RecalculateListSize()
end)

config2.UIElements.MenuCanvas.Size =
UDim2.new(0, config2.MenuWidth + 6 + 6 + 5 + 5 + 18 + 6 + 6, config2.UIElements.MenuCanvas.Size.Y.Scale, config2.UIElements.MenuCanvas.Size.Y.Offset)
Callback()
config2.Values = values
end

DropdownMenu2:Refresh(config2.Values)
function DropdownMenu2.Select(self, items)
if items then
config2.Value = items
else
if config2.Multi then
config2.Value = {}
else
config2.Value = nil
end
end
DropdownMenu2:Refresh(config2.Values)
end

RecalculateListSize()
RecalculateCanvasSize()
function DropdownMenu2.Open(self)
if not config2.Locked then
config2.UIElements.Menu.Visible = true
config2.UIElements.MenuCanvas.Visible = true
config2.UIElements.MenuCanvas.Active = true
config2.UIElements.Menu.Size = UDim2.new(1, 0, 0, 0)
Tween(config2.UIElements.Menu, 0.1, { Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out):Play()
task.spawn(function()
task.wait(0.1)
if config2.Locked then return end
config2.Opened = true
end)

UpdatePosition()
end
end

function DropdownMenu2.Close(self)
config2.Opened = false
Tween(config2.UIElements.Menu, 0.25, { Size = UDim2.new(1, 0, 0, 0), ImageTransparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out):Play()
task.spawn(function()
task.wait(0.1)
config2.UIElements.Menu.Visible = false
end)

task.spawn(function()
task.wait(0.25)
config2.UIElements.MenuCanvas.Visible = false
config2.UIElements.MenuCanvas.Active = false
end)
end

Creator.AddSignal(
(config2.UIElements.Dropdown and config2.UIElements.Dropdown.MouseButton1Click or config2.DropdownFrame.UIElements.Main.MouseButton1Click),
function() DropdownMenu2:Open() end
)
Creator.AddSignal(UserInputService.InputBegan, function(input)
if not config2.Opened then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local menuCanvas = config2.UIElements.MenuCanvas
local absolutePosition, absoluteSize = menuCanvas.AbsolutePosition, menuCanvas.AbsoluteSize
local dropdown = config2.UIElements.Dropdown or config2.DropdownFrame.UIElements.Main
local absolutePosition2 = dropdown.AbsolutePosition
local absoluteSize2 = dropdown.AbsoluteSize
local isRightSide = mouse.X >= absolutePosition2.X
and mouse.X <= absolutePosition2.X + absoluteSize2.X
and mouse.Y >= absolutePosition2.Y
and mouse.Y <= absolutePosition2.Y + absoluteSize2.Y
local isRightSide2 = mouse.X >= absolutePosition.X
and mouse.X <= absolutePosition.X + absoluteSize.X
and mouse.Y >= absolutePosition.Y
and mouse.Y <= absolutePosition.Y + absoluteSize.Y
if config.Window.CanDropdown and config2.Opened and not isRightSide and not isRightSide2 then DropdownMenu2:Close() end
end
end)

Creator.AddSignal(
config2.UIElements.Dropdown and config2.UIElements.Dropdown:GetPropertyChangedSignal("AbsolutePosition")
or config2.DropdownFrame.UIElements.Main:GetPropertyChangedSignal("AbsolutePosition"),
UpdatePosition
)
return DropdownMenu2
end

return DropdownMenu
end

function Modules.DropdownElement()
safeCloneref(game:GetService("Players")).LocalPlayer:GetMouse()
local currentCamera = safeCloneref(game:GetService("Workspace")).CurrentCamera
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local NewLabelComponent = Modules.load("LabelComponent").New
local NewInputComponent = Modules.load("InputComponent").New
local NewDropdownMenu = Modules.load("DropdownMenu").New
local currentCamera2 = workspace.CurrentCamera
local DropdownElement = { UICorner = 10, UIPadding = 12, MenuCorner = 15, MenuPadding = 5, TabPadding = 10, SearchBarHeight = 39, TabIcon = 18 }
function DropdownElement.New(self, config)
local dropdownElement = {
__type = "Dropdown",
Title = config.Title or "Dropdown",
Desc = config.Desc or nil,
Locked = config.Locked or false,
LockedTitle = config.LockedTitle,
Values = config.Values or {},
MenuWidth = config.MenuWidth or 180,
Value = config.Value,
AllowNone = config.AllowNone,
SearchBarEnabled = config.SearchBarEnabled or false,
Multi = config.Multi,
Callback = config.Callback or nil,
UIElements = {},
Opened = false,
Tabs = {},
Width = 150,
}
if dropdownElement.Multi and not dropdownElement.Value then dropdownElement.Value = {} end
if dropdownElement.Values and typeof(dropdownElement.Value) == "number" then dropdownElement.Value = dropdownElement.Values[dropdownElement.Value] end
dropdownElement.DropdownFrame = Modules.load("ElementBase")({
Title = dropdownElement.Title,
Desc = dropdownElement.Desc,
Parent = config.Parent,
TextOffset = dropdownElement.Callback and dropdownElement.Width or 20,
Hover = not dropdownElement.Callback and true or false,
Tab = config.Tab,
Index = config.Index,
Window = config.Window,
ElementTable = dropdownElement,
ParentConfig = config,
Tags = config.Tags,
})
if dropdownElement.Callback then
dropdownElement.UIElements.Dropdown = NewLabelComponent("", nil, dropdownElement.DropdownFrame.UIElements.Main, nil, config.Window.NewElements and 12 or 10)
dropdownElement.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate = "AtEnd"
dropdownElement.UIElements.Dropdown.Frame.Frame.TextLabel.Size =
UDim2.new(1, dropdownElement.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset - 18 - 12 - 12, 0, 0)
dropdownElement.UIElements.Dropdown.Size = UDim2.new(0, dropdownElement.Width, 0, 36)
dropdownElement.UIElements.Dropdown.Position = UDim2.new(1, 0, config.Window.NewElements and 0 or 0.5, 0)
dropdownElement.UIElements.Dropdown.AnchorPoint = Vector2.new(1, config.Window.NewElements and 0 or 0.5)
end
dropdownElement.DropdownMenu = NewDropdownMenu(config, dropdownElement, DropdownElement, "Dropdown")
dropdownElement.Display = dropdownElement.DropdownMenu.Display
dropdownElement.Refresh = dropdownElement.DropdownMenu.Refresh
dropdownElement.Select = dropdownElement.DropdownMenu.Select
dropdownElement.Open = dropdownElement.DropdownMenu.Open
dropdownElement.Close = dropdownElement.DropdownMenu.Close
local chevronIcon = Creator.Icon("chevrons-up-down")
New(
"ImageLabel",
{
Image = chevronIcon and chevronIcon[1],
ImageRectOffset = chevronIcon and chevronIcon[2] and chevronIcon[2].ImageRectPosition,
ImageRectSize = chevronIcon and chevronIcon[2] and chevronIcon[2].ImageRectSize,
Size = UDim2.new(0, 18, 0, 18),
Position = UDim2.new(1, dropdownElement.UIElements.Dropdown and -12 or 0, 0.5, 0),
ThemeTag = { ImageColor3 = "Icon" },
AnchorPoint = Vector2.new(1, 0.5),
Parent = dropdownElement.UIElements.Dropdown and dropdownElement.UIElements.Dropdown.Frame or dropdownElement.DropdownFrame.UIElements.Main,
}
)
function dropdownElement.Lock(self2)
dropdownElement.Locked = true
if dropdownElement.Opened or dropdownElement.UIElements.MenuCanvas.Visible then dropdownElement:Close() end
return dropdownElement.DropdownFrame:Lock(dropdownElement.LockedTitle)
end

function dropdownElement.Unlock(self2)
dropdownElement.Locked = false
return dropdownElement.DropdownFrame:Unlock()
end

if dropdownElement.Locked then dropdownElement:Lock() end
return dropdownElement.__type, dropdownElement
end

return DropdownElement
end

function Modules.Highlighter()
local Highlighter = {}
local languages = {
lua = { "and", "break", "or", "else", "elseif", "if", "then", "until", "repeat", "while", "do", "for", "in", "end", "local", "return", "function", "export" },
rbx = {
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators = { "#", "+", "-", "*", "%", "/", "^", "=", "~", "=", "<", ">" },
}
local theme = {
numbers = Color3.fromHex("#FAB387"),
boolean = Color3.fromHex("#FAB387"),
operator = Color3.fromHex("#94E2D5"),
lua = Color3.fromHex("#CBA6F7"),
rbx = Color3.fromHex("#F38BA8"),
str = Color3.fromHex("#A6E3A1"),
comment = Color3.fromHex("#9399B2"),
null = Color3.fromHex("#F38BA8"),
call = Color3.fromHex("#89B4FA"),
self_call = Color3.fromHex("#89B4FA"),
local_property = Color3.fromHex("#CBA6F7"),
}
local function createKeywordSet(words)
local highlighterData = {}
for index, word in ipairs(words) do
highlighterData[word] = true
end
return highlighterData
end

local keywordSet = createKeywordSet(languages.lua)
local keywordSet2 = createKeywordSet(languages.rbx)
local keywordSet3 = createKeywordSet(languages.operators)
local function getHighlight(highlightRules, token)
local highlightRule = highlightRules[token]
if theme[highlightRule .. "_color"] then return theme[highlightRule .. "_color"] end
if tonumber(highlightRule) then
return theme.numbers
elseif highlightRule == "nil" then
return theme.null
elseif highlightRule:sub(1, 2) == "--" then
return theme.comment
elseif keywordSet3[highlightRule] then
return theme.operator
elseif keywordSet[highlightRule] then
return theme.lua
elseif keywordSet2[highlightRule] then
return theme.rbx
elseif highlightRule:sub(1, 1) == '"' or highlightRule:sub(1, 1) == "'" then
return theme.str
elseif highlightRule == "true" or highlightRule == "false" then
return theme.boolean
end
if highlightRules[token + 1] == "(" then
if highlightRules[token - 1] == ":" then return theme.self_call end
return theme.call
end
if highlightRules[token - 1] == "." then
if highlightRules[token - 2] == "Enum" then return theme.rbx end
return theme.local_property
end
end

function Highlighter.run(code, customTheme)
if customTheme ~= nil then
for key, themeColor in next, customTheme do
theme[key] = themeColor
end
end
local output = {}
local buffer = ""
local inString = false
local inComment = false
local isLongString = false
for index = 1, #code do
local substring = code:sub(index, index)
if inComment then
if substring == "\n" and not isLongString then
table.insert(output, buffer)
table.insert(output, substring)
buffer = ""
inComment = false
elseif code:sub(index - 1, index) == "]]" and isLongString then
buffer = buffer .. "]"
table.insert(output, buffer)
buffer = ""
inComment = false
isLongString = false
else
buffer = buffer .. substring
end
elseif inString then
if substring == inString and code:sub(index - 1, index - 1) ~= "\\" or substring == "\n" then
buffer = buffer .. substring
inString = false
else
buffer = buffer .. substring
end
else
if code:sub(index, index + 1) == "--" then
table.insert(output, buffer)
buffer = "-"
inComment = true
isLongString = code:sub(index + 2, index + 3) == "[["
elseif substring == '"' or substring == "'" then
table.insert(output, buffer)
buffer = substring
inString = substring
elseif keywordSet3[substring] then
table.insert(output, buffer)
table.insert(output, substring)
buffer = ""
elseif substring:match("[%w_]") then
buffer = buffer .. substring
else
table.insert(output, buffer)
table.insert(output, substring)
buffer = ""
end
end
end
table.insert(output, buffer)
local parts = {}
for index, outputItem in ipairs(output) do
local highlight = getHighlight(output, index)
if highlight then
local formattedText = string.format('<font color = "#%s">%s</font>', highlight:ToHex(), outputItem:gsub("<", "&lt;"):gsub(">", "&gt;"))
table.insert(parts, formattedText)
else
table.insert(parts, outputItem)
end
end
return table.concat(parts)
end

return Highlighter
end

function Modules.CodeComponent()
local CodeComponent = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local highlighter = Modules.load("Highlighter")
function CodeComponent.New(config, config2, parent, isVisible, lineHeight)
local CodeComponent2 = {
Radius = config2.ElementConfig.UICorner,
Padding = config2.NewElements and config2.ElementConfig.UIPadding + 4 or config2.ElementConfig.UIPadding,
CodeFrame = nil,
}
local textLabel = New(
"TextLabel",
{
Text = "",
TextColor3 = Color3.fromHex("#CDD6F4"),
TextTransparency = 0,
TextSize = config.CodeSize,
TextWrapped = false,
LineHeight = 1.15,
RichText = true,
TextXAlignment = "Left",
Size = UDim2.new(0, 0, 0, 0),
BackgroundTransparency = 1,
AutomaticSize = "XY",
},
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, CodeComponent2.Padding + 3),
PaddingLeft = UDim.new(0, CodeComponent2.Padding + 3),
PaddingRight = UDim.new(0, CodeComponent2.Padding + 3),
PaddingBottom = UDim.new(0, CodeComponent2.Padding + 3),
}
),
}
)
textLabel.Font = "Code"
local scrollingFrame = New(
"ScrollingFrame",
{
Size = UDim2.new(1, 0, 0, 0),
BackgroundTransparency = 1,
AutomaticCanvasSize = config.Height ~= nil and "XY" or "X",
ScrollingDirection = config.Height ~= nil and "XY" or "X",
ElasticBehavior = "Never",
CanvasSize = UDim2.new(0, 0, 0, 0),
ScrollBarThickness = 0,
},
{ textLabel }
)
local copyIcon = Creator.Icon("copy")
local textButton = config.CanCopied
and New(
"TextButton",
{
BackgroundTransparency = 1,
Size = UDim2.new(0, 35, 0, 35),
Position = UDim2.new(1, -CodeComponent2.Padding / 2, 0, CodeComponent2.Padding / 2),
AnchorPoint = Vector2.new(1, 0),
Visible = isVisible and true or false,
},
{
Creator.NewRoundFrame(
CodeComponent2.Radius - 4,
"Squircle",
{
ImageColor3 = Color3.fromHex("#ffffff"),
ImageTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Name = "Button",
},
{
New("UIScale", { Scale = 1 }),
New(
"ImageLabel",
{
Image = copyIcon and copyIcon[1],
ImageRectSize = copyIcon and copyIcon[2] and copyIcon[2].ImageRectSize,
ImageRectOffset = copyIcon and copyIcon[2] and copyIcon[2].ImageRectPosition,
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 12, 0, 12),
ImageColor3 = Color3.fromHex("#ffffff"),
ImageTransparency = 0.1,
}
),
}
),
}
)
or nil
local roundFrame, roundFrame2 = Creator.NewRoundFrame(
CodeComponent2.Radius,
"SquircleOutline",
{ Size = UDim2.new(1, 0, 1, 0), ImageColor3 = Color3.fromHex("#ffffff"), ImageTransparency = 0.955, Visible = false }
)
local roundFrame3, roundFrame4 = Creator.NewRoundFrame(
CodeComponent2.Radius,
"Squircle-TL-TR",
{ ImageColor3 = Color3.fromHex("#ffffff"), ImageTransparency = 0.96, Size = UDim2.new(1, 0, 0, 20 + (CodeComponent2.Padding * 2)), Visible = config.Title and true
or false },
{
New(
"TextLabel",
{
Text = config.Title,
TextColor3 = Color3.fromHex("#ffffff"),
TextTransparency = 0.2,
TextSize = 18,
AutomaticSize = "Y",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
TextXAlignment = "Left",
BackgroundTransparency = 1,
TextTruncate = "AtEnd",
Size = UDim2.new(1, textButton and -20 - (CodeComponent2.Padding * 2), 0, 0),
}
),
New("UIPadding", { PaddingLeft = UDim.new(0, CodeComponent2.Padding + 3), PaddingRight = UDim.new(0, CodeComponent2.Padding + 3) }),
New("UIListLayout", { Padding = UDim.new(0, CodeComponent2.Padding), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
}
)
local roundFrame5, roundFrame6 = Creator.NewRoundFrame(
CodeComponent2.Radius,
"Squircle",
{
ImageColor3 = Color3.fromHex("#212121"),
ImageTransparency = 0.035,
Size = config.Height ~= nil and UDim2.new(1, 0, config.Height.Scale, config.Height.Offset == 0 and -40 or config.Height.Offset)
or UDim2.new(1, 0, 0, 20 + (CodeComponent2.Padding * 2)),
AutomaticSize = config.Height ~= nil and "None" or "Y",
Parent = parent,
},
{
roundFrame,
New(
"Frame",
{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, config.Height ~= nil and 1 or 0, 0), AutomaticSize = config.Height ~= nil and "None" or "Y" },
{ roundFrame3, scrollingFrame, New("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = "Vertical" }) }
),
textButton,
},
nil,
true
)
CodeComponent2.CodeFrame = roundFrame5
CodeComponent2.CodeFrameModule = roundFrame6
CodeComponent2.OutlineFrame = roundFrame
CodeComponent2.OutlineFrameModule = roundFrame2
CodeComponent2.TopbarFrame = roundFrame3
CodeComponent2.TopbarFrameModule = roundFrame4
Creator.AddSignal(textLabel:GetPropertyChangedSignal("TextBounds"), function()
if config.Height ~= nil then
scrollingFrame.Size = UDim2.new(1, 0, 1, config.Title ~= nil and -(20 + (CodeComponent2.Padding * 2)) or nil)
else
scrollingFrame.Size = UDim2.new(1, 0, 0, (textLabel.TextBounds.Y / (lineHeight or 1)) + ((CodeComponent2.Padding + 3) * 2))
end
end)

function CodeComponent2.Set(newCode) textLabel.Text = highlighter.run(newCode, config.CodeTheme) end

function CodeComponent2.Destroy()
roundFrame5:Destroy()
CodeComponent2 = nil
end

CodeComponent2.Set(config.Code)
if textButton then
Creator.AddSignal(textButton.InputBegan, function(input: InputObject)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
Tween(textButton.Button, 0.05, { ImageTransparency = 0.95 }):Play()
Tween(textButton.Button.UIScale, 0.05, { Scale = 0.9 }):Play()
end
end)

Creator.AddSignal(textButton.InputEnded, function()
Tween(textButton.Button, 0.08, { ImageTransparency = 1 }):Play()
Tween(textButton.Button.UIScale, 0.08, { Scale = 1 }):Play()
end)

Creator.AddSignal(textButton.MouseButton1Click, function()
if isVisible then
isVisible()
local checkIcon = Creator.Icon("check")
if checkIcon then
textButton.Button.ImageLabel.Image = checkIcon[1]
textButton.Button.ImageLabel.ImageRectSize = checkIcon[2].ImageRectSize
textButton.Button.ImageLabel.ImageRectOffset = checkIcon[2].ImageRectPosition
end
task.delay(1, function()
local copyIcon2 = Creator.Icon("copy")
if copyIcon2 then
textButton.Button.ImageLabel.Image = copyIcon2[1]
textButton.Button.ImageLabel.ImageRectSize = copyIcon2[2].ImageRectSize
textButton.Button.ImageLabel.ImageRectOffset = copyIcon2[2].ImageRectPosition
end
end)
end
end)
end
return CodeComponent2
end

return CodeComponent
end

function Modules.CodeElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local CodeComponent = Modules.load("CodeComponent")
local CodeElement = {}
function CodeElement.New(self, config)
local codeElement = {
__type = "Code",
Title = config.Title,
Code = config.Code,
CodeSize = config.CodeSize or 18,
Height = config.Height,
CodeTheme = config.CodeTheme,
Locked = false,
CanCopied = config.CanCopied ~= false,
OnCopy = config.OnCopy,
Index = config.Index,
}
local isNotLocked = not codeElement.Locked
local codeComponent = CodeComponent.New(codeElement, config.Window, config.Parent, function()
if isNotLocked then
local title = codeElement.Title or "code"
local success, success2 = pcall(function()
if toclipboard then toclipboard(codeElement.Code) end
if setclipboard then setclipboard(codeElement.Code) end
if codeElement.OnCopy then codeElement.OnCopy() end
end)

if not success then config.WindUI:Notify({ Title = "Error", Content = "The " .. title .. " is not copied. Error: " .. success2, Icon = "x", Duration = 5 }) end
end
end, config.WindUI.UIScale)

function codeElement.SetCode(self2, code)
codeComponent.Set(code)
codeElement.Code = code
end

function codeElement.Set(self2, newCode) return codeElement.SetCode(newCode) end

function codeElement.Destroy(self2)
codeComponent.Destroy()
codeElement = nil
end

function codeElement.UpdateShape(self2)
if config.Window.NewElements then
local elementPosition = Creator:GetElementPosition(self2.Elements, codeElement.Index, config.ParentType == "HStack" or config.ParentType == "Group")
if elementPosition and codeComponent.CodeFrameModule then
codeComponent.CodeFrameModule:SetType(elementPosition)
print(elementPosition)
codeComponent.TopbarFrameModule:SetType(table.find({ "Squircle-BL-BR", "SquircleH-BL-BR" }, elementPosition) ~= nil and "Square" or elementPosition)
end
end
end

codeElement.UIElements = { Main = codeComponent.CodeFrame }
codeElement.ElementFrame = codeComponent.CodeFrame
return codeElement.__type, codeElement
end

return CodeElement
end

function Modules.ColorpickerElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local renderStepped = RunService.RenderStepped
local localPlayer = Players.LocalPlayer
local mouse = localPlayer:GetMouse()
local NewButtonComponent = Modules.load("ButtonComponent").New
local NewInputComponent = Modules.load("InputComponent").New
local ColorpickerElement = { UICorner = 9 }
local pickerType
function ColorpickerElement.Colorpicker(self, config, element, window, onApply)
local colorpickerElement = {
__type = "Colorpicker",
Title = config.Title,
Desc = config.Desc,
Default = config.Value or config.Default,
Callback = config.Callback,
Transparency = config.Transparency,
UIElements = config.UIElements,
TextPadding = 10,
}
local signals = {}
local transparency = colorpickerElement.Transparency ~= nil
function colorpickerElement.SetHSVFromRGB(self2, hsvFromRGB)
local hue, saturation, brightness = Color3.toHSV(hsvFromRGB)
colorpickerElement.Hue = hue
colorpickerElement.Sat = saturation
colorpickerElement.Vib = brightness
end

colorpickerElement:SetHSVFromRGB(colorpickerElement.Default)
local dialogWindow = Modules.load("DialogWindow")
local colorDialog = dialogWindow.Create(nil, "Dialog", element, window, element.UIElements.Main.Main)
colorpickerElement.ColorpickerFrame = colorDialog
colorDialog.UIElements.Main.Size = UDim2.new(1, 0, 0, 0)
local hue, sat, vib = colorpickerElement.Hue, colorpickerElement.Sat, colorpickerElement.Vib
colorpickerElement.UIElements.Title = New(
"TextLabel",
{
Text = colorpickerElement.Title,
TextSize = 20,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
TextXAlignment = "Left",
Size = UDim2.new(0, 0, 0, 0),
AutomaticSize = "Y",
ThemeTag = { TextColor3 = "Text" },
BackgroundTransparency = 1,
Parent = colorDialog.UIElements.Main,
},
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, colorpickerElement.TextPadding / 2),
PaddingLeft = UDim.new(0, colorpickerElement.TextPadding / 2),
PaddingRight = UDim.new(0, colorpickerElement.TextPadding / 2),
PaddingBottom = UDim.new(0, colorpickerElement.TextPadding / 2),
}
),
}
)
local frame = New("Frame", { Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1 })
local frame2 = New(
"Frame",
{ Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), Parent = frame, BackgroundColor3 = colorpickerElement.Default },
{ New("UIStroke", { Thickness = 2, Transparency = 0.1, ThemeTag = { Color = "Text" } }), New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
)
colorpickerElement.UIElements.SatVibMap = New(
"ImageLabel",
{
Size = UDim2.fromOffset(160, 158),
Position = UDim2.fromOffset(0, 40 + colorpickerElement.TextPadding),
Image = "rbxassetid://4155801252",
BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
BackgroundTransparency = 0,
Parent = colorDialog.UIElements.Main,
},
{
New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.NewRoundFrame(
8,
"SquircleOutline",
{ ThemeTag = { ImageColor3 = "Outline" }, Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.85, ZIndex = 99999 },
{
New(
"UIGradient",
{
Rotation = 45,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.0, 0.1),
NumberSequenceKeypoint.new(0.5, 1),
NumberSequenceKeypoint.new(1.0, 0.1),
}),
}
),
}
),
frame2,
}
)
colorpickerElement.UIElements.Inputs = New(
"Frame",
{
AutomaticSize = "XY",
Size = UDim2.new(0, 0, 0, 0),
Position = UDim2.fromOffset(transparency and 240 or 210, 40 + colorpickerElement.TextPadding),
BackgroundTransparency = 1,
Parent = colorDialog.UIElements.Main,
},
{ New("UIListLayout", { Padding = UDim.new(0, 4), FillDirection = "Vertical" }) }
)
local frame3 = New(
"Frame",
{ BackgroundColor3 = colorpickerElement.Default, Size = UDim2.fromScale(1, 1), BackgroundTransparency = colorpickerElement.Transparency },
{ New("UICorner", { CornerRadius = UDim.new(0, 8) }) }
)
New(
"ImageLabel",
{
Image = "http://www.roblox.com/asset/?id=14204231522",
ImageTransparency = 0.45,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(40, 40),
BackgroundTransparency = 1,
Position = UDim2.fromOffset(85, 208 + colorpickerElement.TextPadding),
Size = UDim2.fromOffset(75, 24),
Parent = colorDialog.UIElements.Main,
},
{
New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.NewRoundFrame(
8,
"SquircleOutline",
{ ThemeTag = { ImageColor3 = "Outline" }, Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.85, ZIndex = 99999 },
{
New(
"UIGradient",
{
Rotation = 60,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.0, 0.1),
NumberSequenceKeypoint.new(0.5, 1),
NumberSequenceKeypoint.new(1.0, 0.1),
}),
}
),
}
),
frame3,
}
)
local frame4 = New(
"Frame",
{ BackgroundColor3 = colorpickerElement.Default, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, ZIndex = 9 },
{ New("UICorner", { CornerRadius = UDim.new(0, 8) }) }
)
New(
"ImageLabel",
{
Image = "http://www.roblox.com/asset/?id=14204231522",
ImageTransparency = 0.45,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(40, 40),
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, 208 + colorpickerElement.TextPadding),
Size = UDim2.fromOffset(75, 24),
Parent = colorDialog.UIElements.Main,
},
{
New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.NewRoundFrame(
8,
"SquircleOutline",
{ ThemeTag = { ImageColor3 = "Outline" }, Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.85, ZIndex = 99999 },
{
New(
"UIGradient",
{
Rotation = 60,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.0, 0.1),
NumberSequenceKeypoint.new(0.5, 1),
NumberSequenceKeypoint.new(1.0, 0.1),
}),
}
),
}
),
frame4,
}
)
local rainbowKeypoints = {}
for index = 0, 1, 0.1 do
table.insert(rainbowKeypoints, ColorSequenceKeypoint.new(index, Color3.fromHSV(index, 1, 1)))
end
local uiGradient = New("UIGradient", { Color = ColorSequence.new(rainbowKeypoints), Rotation = 90 })
local frame5 = New(
"Frame",
{ Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), Parent = frame, BackgroundColor3 = colorpickerElement.Default },
{ New("UIStroke", { Thickness = 2, Transparency = 0.1, ThemeTag = { Color = "Text" } }), New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
)
local frame6 = New(
"Frame",
{ Size = UDim2.fromOffset(6, 192), Position = UDim2.fromOffset(180, 40 + colorpickerElement.TextPadding), Parent = colorDialog.UIElements.Main },
{ New("UICorner", { CornerRadius = UDim.new(1, 0) }), uiGradient, frame }
)
local function CreateNewInput(labelText, defaultText)
local inputFrame = NewInputComponent(labelText, nil, colorpickerElement.UIElements.Inputs, nil, nil, nil, nil, nil, true)
New(
"TextLabel",
{
BackgroundTransparency = 1,
TextTransparency = 0.4,
TextSize = 17,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
AutomaticSize = "XY",
ThemeTag = { TextColor3 = "Placeholder" },
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -12, 0.5, 0),
Parent = inputFrame.Frame,
Text = labelText,
}
)
New("UIScale", { Parent = inputFrame, Scale = 0.85 })
inputFrame.Frame.Frame.TextBox.Text = defaultText
inputFrame.Size = UDim2.new(0, 150, 0, 42)
return inputFrame
end

local function ToRGB(color) return { R = math.floor(color.R * 255), G = math.floor(color.G * 255), B = math.floor(color.B * 255) } end

local newInput = CreateNewInput("Hex", "#" .. colorpickerElement.Default:ToHex())
local newInput2 = CreateNewInput("Red", ToRGB(colorpickerElement.Default).R)
local newInput3 = CreateNewInput("Green", ToRGB(colorpickerElement.Default).G)
local newInput4 = CreateNewInput("Blue", ToRGB(colorpickerElement.Default).B)
local newInput5
if transparency then newInput5 = CreateNewInput("Alpha", ((1 - colorpickerElement.Transparency) * 100) .. "%") end
local frame7 = New(
"Frame",
{
Size = UDim2.new(0, 0, 0, 40),
AutomaticSize = "Y",
Position = UDim2.new(0, 0, 0, 254 + colorpickerElement.TextPadding),
BackgroundTransparency = 1,
Parent = colorDialog.UIElements.Main,
LayoutOrder = 4,
},
{ New("UIListLayout", { Padding = UDim.new(0, 6), FillDirection = "Horizontal", HorizontalAlignment = "Right" }) }
)
Creator.AddSignal(colorDialog.UIElements.Main:GetPropertyChangedSignal("AbsoluteSize"), function()
colorpickerElement.UIElements.Title.Size = UDim2.new(0, colorDialog.UIElements.Main.AbsoluteSize.X / config.UIScale - (colorDialog.UIPadding * 2), 0, 0)
frame7.Size = UDim2.new(0, colorDialog.UIElements.Main.AbsoluteSize.X / config.UIScale - colorDialog.UIPadding * 2, 0, 40)
end)

local buttonList = {
{
Title = "Cancel",
Variant = "Secondary",
Callback = function()
config.IsShowed = false
for _, connection in next, signals do
connection:Disconnect()
end
signals = {}
end,
},
{
Title = "Apply",
Variant = "Primary",
Callback = function()
config.IsShowed = false
for _, connection in next, signals do
connection:Disconnect()
end
signals = {}
onApply(Color3.fromHSV(colorpickerElement.Hue, colorpickerElement.Sat, colorpickerElement.Vib), colorpickerElement.Transparency)
end,
},
}
for _, buttonData in next, buttonList do
local dialogButton = NewButtonComponent(buttonData.Title, buttonData.Icon, buttonData.Callback, buttonData.Variant, frame7, colorDialog, true)
dialogButton.Size = UDim2.new(0.5, -3, 0, 40)
dialogButton.AutomaticSize = "None"
end
local frame8, imageLabel, frame9
if transparency then
local frame10 = New("Frame", { Size = UDim2.new(1, 0, 1, 0), Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 1 })
imageLabel = New(
"ImageLabel",
{ Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0), ThemeTag = { BackgroundColor3 = "Text" }, Parent = frame10 },
{ New("UIStroke", { Thickness = 2, Transparency = 0.1, ThemeTag = { Color = "Text" } }), New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
)
frame9 = New(
"Frame",
{ Size = UDim2.fromScale(1, 1) },
{
New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }), Rotation = 270 }),
New("UICorner", { CornerRadius = UDim.new(0, 6) }),
}
)
frame8 = New(
"Frame",
{ Size = UDim2.fromOffset(6, 192), Position = UDim2.fromOffset(210, 40 + colorpickerElement.TextPadding), Parent = colorDialog.UIElements.Main, BackgroundTransparency = 1 },
{
New("UICorner", { CornerRadius = UDim.new(1, 0) }),
New(
"ImageLabel",
{
Image = "rbxassetid://14204231522",
ImageTransparency = 0.45,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(40, 40),
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
},
{ New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
),
frame9,
frame10,
}
)
end
function colorpickerElement.Round(self2, number, decimals)
if decimals == 0 then return math.floor(number) end
number = tostring(number)
return number:find("%.") and tonumber(number:sub(1, number:find("%.") + decimals)) or number
end

function colorpickerElement.Update(self2, newColor, newTransparency)
if newColor then
hue, sat, vib = Color3.toHSV(newColor)
else
hue, sat, vib = colorpickerElement.Hue, colorpickerElement.Sat, colorpickerElement.Vib
end
colorpickerElement.UIElements.SatVibMap.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
frame2.Position = UDim2.new(sat, 0, 1 - vib, 0)
frame2.BackgroundColor3 = Color3.fromHSV(hue, sat, vib)
frame4.BackgroundColor3 = Color3.fromHSV(hue, sat, vib)
frame5.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
frame5.Position = UDim2.new(0.5, 0, hue, 0)
newInput.Frame.Frame.TextBox.Text = "#" .. Color3.fromHSV(hue, sat, vib):ToHex()
newInput2.Frame.Frame.TextBox.Text = ToRGB(Color3.fromHSV(hue, sat, vib)).R
newInput3.Frame.Frame.TextBox.Text = ToRGB(Color3.fromHSV(hue, sat, vib)).G
newInput4.Frame.Frame.TextBox.Text = ToRGB(Color3.fromHSV(hue, sat, vib)).B
if newTransparency or transparency then
frame4.BackgroundTransparency = colorpickerElement.Transparency or newTransparency
frame9.BackgroundColor3 = Color3.fromHSV(hue, sat, vib)
imageLabel.BackgroundColor3 = Color3.fromHSV(hue, sat, vib)
imageLabel.BackgroundTransparency = colorpickerElement.Transparency or newTransparency
imageLabel.Position = UDim2.new(0.5, 0, 1 - colorpickerElement.Transparency or newTransparency, 0)
newInput5.Frame.Frame.TextBox.Text = colorpickerElement:Round((1 - colorpickerElement.Transparency or newTransparency) * 100, 0) .. "%"
end
end

colorpickerElement:Update(colorpickerElement.Default, colorpickerElement.Transparency)
local function GetRGB()
local color = Color3.fromHSV(colorpickerElement.Hue, colorpickerElement.Sat, colorpickerElement.Vib)
return { R = math.floor(color.r * 255), G = math.floor(color.g * 255), B = math.floor(color.b * 255) }
end

local function clamp(number, minimum, maximum) return math.clamp(tonumber(number) or 0, minimum, maximum) end

table.insert(
signals,
Creator.AddSignal(newInput.Frame.Frame.TextBox.FocusLost, function(enterPressed)
if enterPressed then
local replacedText = newInput.Frame.Frame.TextBox.Text:gsub("#", "")
local success, success2 = pcall(Color3.fromHex, replacedText)
if success and typeof(success2) == "Color3" then
colorpickerElement.Hue, colorpickerElement.Sat, colorpickerElement.Vib = Color3.toHSV(success2)
colorpickerElement:Update()
colorpickerElement.Default = success2
end
end
end)
)
local function updateColorFromInput(inputObject, channel)
Creator.AddSignal(inputObject.Frame.Frame.TextBox.FocusLost, function(enterPressed)
if enterPressed then
local textBox = inputObject.Frame.Frame.TextBox
local rgb = GetRGB()
local channelValue = clamp(textBox.Text, 0, 255)
textBox.Text = tostring(channelValue)
rgb[channel] = channelValue
local color = Color3.fromRGB(rgb.R, rgb.G, rgb.B)
colorpickerElement.Hue, colorpickerElement.Sat, colorpickerElement.Vib = Color3.toHSV(color)
colorpickerElement:Update()
end
end)
end

updateColorFromInput(newInput2, "R")
updateColorFromInput(newInput3, "G")
updateColorFromInput(newInput4, "B")
if transparency then
Creator.AddSignal(newInput5.Frame.Frame.TextBox.FocusLost, function(enterPressed)
if enterPressed then
local textBox = newInput5.Frame.Frame.TextBox
local percentValue = clamp(textBox.Text, 0, 100)
textBox.Text = tostring(percentValue)
colorpickerElement.Transparency = 1 - percentValue * 0.01
colorpickerElement:Update(nil, colorpickerElement.Transparency)
end
end)
end
local function UpdateSatVib(satVibMap, picker)
local absolutePositionX = satVibMap.AbsolutePosition.X
local absolutePositionX2 = absolutePositionX + satVibMap.AbsoluteSize.X
local absolutePositionY = satVibMap.AbsolutePosition.Y
local absolutePositionY2 = absolutePositionY + satVibMap.AbsoluteSize.Y
local clampValue = math.clamp(mouse.X, absolutePositionX, absolutePositionX2)
local clampValue2 = math.clamp(mouse.Y, absolutePositionY, absolutePositionY2)
picker.Sat = (clampValue - absolutePositionX) / (absolutePositionX2 - absolutePositionX)
picker.Vib = 1 - ((clampValue2 - absolutePositionY) / (absolutePositionY2 - absolutePositionY))
picker:Update()
end

local function UpdateHue(hueBar, picker)
local absolutePositionY = hueBar.AbsolutePosition.Y
local absolutePositionY2 = absolutePositionY + hueBar.AbsoluteSize.Y
local clampValue = math.clamp(mouse.Y, absolutePositionY, absolutePositionY2)
picker.Hue = (clampValue - absolutePositionY) / (absolutePositionY2 - absolutePositionY)
picker:Update()
end

local function UpdateTransparency(transparencyBar, picker)
local absolutePositionY = transparencyBar.AbsolutePosition.Y
local absolutePositionY2 = absolutePositionY + transparencyBar.AbsoluteSize.Y
local clampValue = math.clamp(mouse.Y, absolutePositionY, absolutePositionY2)
picker.Transparency = 1 - ((clampValue - absolutePositionY) / (absolutePositionY2 - absolutePositionY))
picker:Update()
end

local guid = window.GenerateGUID()
table.insert(
signals,
Creator.AddSignal(UserInputService.InputChanged, function(input)
if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
if pickerType == "SatVib" then
UpdateSatVib(colorpickerElement.UIElements.SatVibMap, colorpickerElement)
elseif pickerType == "Hue" then
UpdateHue(frame6, colorpickerElement)
elseif pickerType == "Transparency" then
UpdateTransparency(frame8, colorpickerElement)
end
end)
)
table.insert(
signals,
colorpickerElement.UIElements.SatVibMap.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if window.CurrentInput and window.CurrentInput ~= guid then return end
window.CurrentInput = guid
if pickerType and pickerType ~= "SatVib" then return end
pickerType = "SatVib"
UpdateSatVib(colorpickerElement.UIElements.SatVibMap, colorpickerElement)
end)
)
table.insert(
signals,
frame6.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if window.CurrentInput and window.CurrentInput ~= guid then return end
window.CurrentInput = guid
if pickerType and pickerType ~= "Hue" then return end
pickerType = "Hue"
UpdateHue(frame6, colorpickerElement)
end)
)
if frame8 then
table.insert(
signals,
frame8.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if window.CurrentInput and window.CurrentInput ~= guid then return end
window.CurrentInput = guid
if pickerType and pickerType ~= "Transparency" then return end
pickerType = "Transparency"
UpdateTransparency(frame8, colorpickerElement)
end)
)
end
table.insert(
signals,
Creator.AddSignal(UserInputService.InputEnded, function(input)
pickerType = nil
if window.CurrentInput and window.CurrentInput ~= guid then return end
window.CurrentInput = nil
end)
)
return colorpickerElement
end

function ColorpickerElement.New(self, config)
local colorpickerElement = {
__type = "Colorpicker",
Title = config.Title or "Colorpicker",
Desc = config.Desc or nil,
Locked = config.Locked or false,
LockedTitle = config.LockedTitle,
Default = config.Default or Color3.new(1, 1, 1),
Callback = config.Callback or function() end,
UIScale = config.UIScale,
Transparency = config.Transparency,
UIElements = {},
IsShowed = false,
}
local canCallback = true
colorpickerElement.ColorpickerFrame = Modules.load("ElementBase")({
Title = colorpickerElement.Title,
Desc = colorpickerElement.Desc,
Parent = config.Parent,
TextOffset = 40,
Hover = false,
Tab = config.Tab,
Index = config.Index,
Window = config.Window,
ElementTable = colorpickerElement,
ParentConfig = config,
Tags = config.Tags,
})
colorpickerElement.UIElements.Colorpicker = Creator.NewRoundFrame(
ColorpickerElement.UICorner,
"Squircle",
{
ImageTransparency = 0,
Active = true,
ImageColor3 = colorpickerElement.Default,
Parent = colorpickerElement.ColorpickerFrame.UIElements.Main,
Size = UDim2.new(0, 26, 0, 26),
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
ZIndex = 2,
},
{ Creator.NewRoundFrame(
ColorpickerElement.UICorner,
"SquircleGlass",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "Outline" }, ImageTransparency = 0.55 }
) },
true
)
function colorpickerElement.Lock(self2)
colorpickerElement.Locked = true
canCallback = false
return colorpickerElement.ColorpickerFrame:Lock(colorpickerElement.LockedTitle)
end

function colorpickerElement.Unlock(self2)
colorpickerElement.Locked = false
canCallback = true
return colorpickerElement.ColorpickerFrame:Unlock()
end

if colorpickerElement.Locked then colorpickerElement:Lock() end
function colorpickerElement.Update(self2, imageColor3, transparency)
colorpickerElement.UIElements.Colorpicker.ImageTransparency = transparency or 0
colorpickerElement.UIElements.Colorpicker.ImageColor3 = imageColor3
colorpickerElement.Default = imageColor3
if transparency then colorpickerElement.Transparency = transparency end
end

function colorpickerElement.Set(self2, self3, newTransparency) return colorpickerElement:Update(self3, newTransparency) end

Creator.AddSignal(colorpickerElement.UIElements.Colorpicker.MouseButton1Click, function()
if canCallback and not colorpickerElement.IsShowed then
colorpickerElement.IsShowed = true
ColorpickerElement:Colorpicker(colorpickerElement, config.Window, config.WindUI, function(default, transparency)
colorpickerElement:Update(default, transparency)
colorpickerElement.Default = default
colorpickerElement.Transparency = transparency
Creator.SafeCallback(colorpickerElement.Callback, default, transparency)
end).ColorpickerFrame

:Open()
end
end)

return colorpickerElement.__type, colorpickerElement
end

return ColorpickerElement
end

function Modules.SectionElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local SectionElement = {}
function SectionElement.New(self, config)
local sectionElement = {
__type = "Section",
Title = config.Title or "Section",
Desc = config.Desc,
Icon = config.Icon,
IconThemed = config.IconThemed,
TextXAlignment = config.TextXAlignment or "Left",
TextSize = config.TextSize or 19,
DescTextSize = config.DescTextSize or 16,
Box = config.Box or false,
BoxBorder = config.BoxBorder or false,
FontWeight = config.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight = config.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency = config.TextTransparency or 0.05,
DescTextTransparency = config.DescTextTransparency or 0.4,
Opened = config.Opened or false,
UIElements = {},
HeaderSize = 48,
IconSize = 20,
Padding = 10,
Elements = {},
Expandable = false,
}
local iconImage
function sectionElement.SetIcon(self2, icon)
sectionElement.Icon = icon or nil
if iconImage then iconImage:Destroy() end
if icon then
iconImage =
Creator.Image(icon, icon .. ":" .. sectionElement.Title, 0, config.Window.Folder, sectionElement.__type, true, sectionElement.IconThemed, "SectionIcon")
iconImage.Size = UDim2.new(0, sectionElement.IconSize, 0, sectionElement.IconSize)
end
end

local chevronIcon = Creator.Icon("chevron-down")
local frame = New(
"Frame",
{ Size = UDim2.new(0, sectionElement.IconSize, 0, sectionElement.IconSize), BackgroundTransparency = 1, Visible = false },
{
New(
"ImageLabel",
{
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Image = chevronIcon and chevronIcon[1],
ImageRectSize = chevronIcon and chevronIcon[2] and chevronIcon[2].ImageRectSize,
ImageRectOffset = chevronIcon and chevronIcon[2] and chevronIcon[2].ImageRectPosition,
ThemeTag = { ImageTransparency = "SectionExpandIconTransparency", ImageColor3 = "SectionExpandIcon" },
}
),
}
)
if sectionElement.Icon then sectionElement:SetIcon(sectionElement.Icon) end
local frame2 = New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{ New("UIListLayout", { FillDirection = "Vertical", HorizontalAlignment = sectionElement.TextXAlignment, VerticalAlignment = "Center", Padding = UDim.new(0, 4) }) }
)
local title, title2
local function createTitle(text, textType)
return New(
"TextLabel",
{
BackgroundTransparency = 1,
TextXAlignment = sectionElement.TextXAlignment,
AutomaticSize = "Y",
TextSize = textType == "Title" and sectionElement.TextSize or sectionElement.DescTextSize,
TextTransparency = textType == "Title" and sectionElement.TextTransparency or sectionElement.DescTextTransparency,
ThemeTag = { TextColor3 = "Text" },
FontFace = Font.new(Creator.Font, textType == "Title" and sectionElement.FontWeight or sectionElement.DescFontWeight),
Text = text,
Size = UDim2.new(1, 0, 0, 0),
TextWrapped = true,
Parent = frame2,
}
)
end

title = createTitle(sectionElement.Title, "Title")
if sectionElement.Desc then title2 = createTitle(sectionElement.Desc, "Desc") end
local function UpdateTitleSize()
local reservedWidth = 0
if iconImage then reservedWidth = reservedWidth - (sectionElement.IconSize + 8) end
if frame.Visible then reservedWidth = reservedWidth - (sectionElement.IconSize + 8) end
frame2.Size = UDim2.new(1, reservedWidth, 0, 0)
end

local roundFrame = Creator.NewRoundFrame(
config.Window.ElementConfig.UICorner,
"Squircle",
{
Size = UDim2.new(1, 0, 0, 0),
BackgroundTransparency = 1,
Parent = config.Parent,
AutomaticSize = "Y",
ThemeTag = { ImageTransparency = sectionElement.Box and "SectionBoxBackgroundTransparency" or nil, ImageColor3 = "SectionBoxBackground" },
ImageTransparency = not sectionElement.Box and 1 or nil,
},
{
Creator.NewRoundFrame(
config.Window.ElementConfig.UICorner - 1,
"SquircleOutline",
{
Size = UDim2.new(1, 0, 1, 0),
ThemeTag = { ImageColor3 = "SectionBoxBorder" },
ImageTransparency = sectionElement.Box and sectionElement.BoxBorder and 0.92 or 1,
Name = "Outline",
ClipsDescendants = true,
},
{
New(
"TextButton",
{
Size = UDim2.new(1, 0, 0, sectionElement.Expandable and 0 or (not title2 and sectionElement.HeaderSize or 0)),
BackgroundTransparency = 1,
AutomaticSize = (not sectionElement.Expandable or title2) and "Y" or nil,
Text = "",
Name = "Top",
},
{
sectionElement.Box and New(
"UIPadding",
{
PaddingTop = UDim.new(0, config.Window.ElementConfig.UIPadding + (config.Window.NewElements and 4 or 0)),
PaddingLeft = UDim.new(0, config.Window.ElementConfig.UIPadding + (config.Window.NewElements and 4 or 0)),
PaddingRight = UDim.new(0, config.Window.ElementConfig.UIPadding + (config.Window.NewElements and 4 or 0)),
PaddingBottom = UDim.new(0, config.Window.ElementConfig.UIPadding + (config.Window.NewElements and 4 or 0)),
}
) or nil,
iconImage,
frame2,
New("UIListLayout", { Padding = UDim.new(0, 8), FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Left" }),
frame,
}
),
New(
"Frame",
{
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
Name = "Content",
Visible = false,
Position = UDim2.new(0, 0, 0, sectionElement.HeaderSize + 10),
},
{
sectionElement.Box and New(
"UIPadding",
{
PaddingLeft = UDim.new(0, config.Window.ElementConfig.UIPadding / 1.5),
PaddingRight = UDim.new(0, config.Window.ElementConfig.UIPadding / 1.5),
PaddingBottom = UDim.new(0, config.Window.ElementConfig.UIPadding / 1.5),
}
) or nil,
New("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, config.Tab.Gap), VerticalAlignment = "Top" }),
}
),
}
),
}
)
sectionElement.ElementFrame = roundFrame
roundFrame.Outline.Top:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
roundFrame.Outline.Content.Position = UDim2.new(0, 0, 0, (roundFrame.Outline.Top.AbsoluteSize.Y / config.UIScale) + 10)
if sectionElement.Opened then
sectionElement:Open(true)
else
sectionElement.Close(true)
end
end)

local elementsModule = config.ElementsModule
elementsModule.Load(sectionElement, roundFrame.Outline.Content, elementsModule.Elements, config.Window, config.WindUI, function()
if not sectionElement.Expandable then
sectionElement.Expandable = true
frame.Visible = true
UpdateTitleSize()
end
end, elementsModule, config.UIScale, config.Tab)

UpdateTitleSize()
function sectionElement.SetTitle(self2, title3)
sectionElement.Title = title3
title.Text = title3
end

function sectionElement.SetDesc(self2, desc)
sectionElement.Desc = desc
if not title2 then title2 = createTitle(desc, "Desc") end
title2.Text = desc
end

function sectionElement.Destroy(self2)
for _, element in next, sectionElement.Elements do
element:Destroy()
end
roundFrame:Destroy()
end

function sectionElement.Open(self2, isAnimated)
if sectionElement.Expandable then
sectionElement.Opened = true
if isAnimated then
roundFrame.Size = UDim2.new(
roundFrame.Size.X.Scale,
roundFrame.Size.X.Offset,
0,
roundFrame.Outline.Top.AbsoluteSize.Y / config.UIScale + (roundFrame.Outline.Content.AbsoluteSize.Y / config.UIScale) + 10
)
frame.ImageLabel.Rotation = 180
else
Tween(
roundFrame,
0.33,
{
Size = UDim2.new(
roundFrame.Size.X.Scale,
roundFrame.Size.X.Offset,
0,
roundFrame.Outline.Top.AbsoluteSize.Y / config.UIScale + (roundFrame.Outline.Content.AbsoluteSize.Y / config.UIScale) + 10
),
},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
Tween(frame.ImageLabel, 0.2, { Rotation = 180 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end
end

function sectionElement.Close(self2, isAnimated)
if sectionElement.Expandable then
sectionElement.Opened = false
if isAnimated then
roundFrame.Size = UDim2.new(roundFrame.Size.X.Scale, roundFrame.Size.X.Offset, 0, (roundFrame.Outline.Top.AbsoluteSize.Y / config.UIScale))
frame.ImageLabel.Rotation = 0
else
Tween(
roundFrame,
0.26,
{ Size = UDim2.new(roundFrame.Size.X.Scale, roundFrame.Size.X.Offset, 0, (roundFrame.Outline.Top.AbsoluteSize.Y / config.UIScale)) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
Tween(frame.ImageLabel, 0.2, { Rotation = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end
end

Creator.AddSignal(roundFrame.Outline.Top.MouseButton1Click, function()
if sectionElement.Expandable then
if sectionElement.Opened then
sectionElement:Close()
else
sectionElement:Open()
end
end
end)

Creator.AddSignal(roundFrame.Outline.Content.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
if sectionElement.Opened then
sectionElement:Open(true)
else
sectionElement:Close(true)
end
end)

task.defer(function()
if sectionElement.Expandable then
roundFrame.Size = UDim2.new(roundFrame.Size.X.Scale, roundFrame.Size.X.Offset, 0, roundFrame.Outline.Top.AbsoluteSize.Y / config.UIScale)
roundFrame.AutomaticSize = "None"
roundFrame.Outline.Top.Size = UDim2.new(1, 0, 0, (not title2 and sectionElement.HeaderSize or 0))
roundFrame.Outline.Top.AutomaticSize = (not sectionElement.Expandable or title2) and "Y" or "None"
roundFrame.Outline.Content.Visible = true
end
if sectionElement.Opened then
sectionElement:Open()
else
sectionElement:Close(true)
end
end)

return sectionElement.__type, sectionElement
end

return SectionElement
end

function Modules.SpaceElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local SpaceElement = {}
function SpaceElement.New(self, config)
local frame = New(
"Frame",
{
Parent = config.Parent,
Size = not table.find({ "Group", "HStack" }, config.ParentType) and UDim2.new(1, -7, 0, 7 * (config.Columns or 1))
or UDim2.new(0, 7 * (config.Columns or 1), 0, 0),
BackgroundTransparency = 1,
}
)
return "Space", { __type = "Space", ElementFrame = frame }
end

return SpaceElement
end

function Modules.ImageElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local ImageElement = {}
local function ParseAspectRatio(ratio)
if type(ratio) == "string" then
local matched, matched2 = ratio:match("(%d+):(%d+)")
if matched and matched2 then return tonumber(matched) / tonumber(matched2) end
elseif type(ratio) == "number" then
return ratio
end
return nil
end

function ImageElement.New(self, config)
local imageElement = { __type = "Image", Image = config.Image or "", AspectRatio = config.AspectRatio or "16:9", Radius = config.Radius
or config.Window.ElementConfig.UICorner }
local iconImage = Creator.Image(imageElement.Image, imageElement.Image, imageElement.Radius, config.Window.Folder, "Image", false)
if iconImage and iconImage.Parent then
iconImage.Parent = config.Parent
iconImage.Size = UDim2.new(1, 0, 0, 0)
iconImage.BackgroundTransparency = 1
local aspectRatio = ParseAspectRatio(imageElement.AspectRatio)
local uiAspectRatioConstraint
if aspectRatio then
uiAspectRatioConstraint =
New("UIAspectRatioConstraint", { Parent = iconImage, AspectRatio = aspectRatio, AspectType = "ScaleWithParentSize", DominantAxis = "Width" })
end
function imageElement.Destroy(self2) iconImage:Destroy() end
end
return imageElement.__type, imageElement
end

return ImageElement
end

function Modules.GroupElement()
local HStackElement = Modules.load("HStackElement")
local GroupElement = {}
function GroupElement.New(self, config) return HStackElement.CreateRow(config, "Group", false) end

return GroupElement
end

function Modules.HStackElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local HStackElement = {}
local function CreateRow(config, typeName, autoSpace)
local hStackElement = { __type = typeName, AutoSpace = autoSpace, Elements = {}, ElementFrame = nil }
local frame = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = "Y", Parent = config.Parent },
{
New(
"UIListLayout",
{ FillDirection = "Horizontal", HorizontalAlignment = "Center", Padding = UDim.new(
0,
config.Tab and config.Tab.Gap or (config.Window.NewElements and 1 or 6)
) }
),
}
)
hStackElement.ElementFrame = frame
local elementsModule = config.ElementsModule
elementsModule.Load(hStackElement, frame, elementsModule.Elements, config.Window, config.WindUI, function(parent, elements)
local gap = config.Tab and config.Tab.Gap or (config.Window.NewElements and 1 or 6)
local fixedElements = {}
local usedWidth = 0
for _, element in next, elements do
if element.__type == "Space" then
usedWidth = usedWidth + (element.ElementFrame.Size.X.Offset or 6)
elseif element.__type == "Divider" then
usedWidth = usedWidth + (element.ElementFrame.Size.X.Offset or 1)
else
table.insert(fixedElements, element)
end
end
local count = #fixedElements
if count == 0 then return end
local widthScale = 1 / count
local gap2 = gap * (count - 1)
local gap22 = -(gap2 + usedWidth)
local roundedValue = math.floor(gap22 / count)
local gap222 = gap22 - (roundedValue * count)
for key, element in next, fixedElements do
local roundedValue2 = roundedValue
if key <= math.abs(gap222) then roundedValue2 = roundedValue2 - 1 end
if element.ElementFrame then element.ElementFrame.Size = UDim2.new(widthScale, roundedValue2, 1, 0) end
end
end, elementsModule, config.UIScale, config.Tab)

if hStackElement.AutoSpace then
for key in next, elementsModule.Elements do
if key ~= "Space" and key ~= "Divider" then
local hStackElementItem = hStackElement[key]
hStackElement[key] = function(self2, elementConfig)
if #hStackElement.Elements > 0 then hStackElement:Space() end
return hStackElementItem(self2, elementConfig)
end
end
end
end
return hStackElement.__type, hStackElement
end

HStackElement.CreateRow = CreateRow
function HStackElement.New(self, config) return CreateRow(config, "HStack", config.AutoSpace or false) end

return HStackElement
end

function Modules.VStackElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local VStackElement = {}
function VStackElement.New(self, config)
local vStackElement = { __type = "VStack", Elements = {}, ElementFrame = nil }
local frame = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = "Y", Parent = config.Parent },
{
New(
"UIListLayout",
{ FillDirection = "Vertical", HorizontalAlignment = "Center", Padding = UDim.new(0, config.Tab and config.Tab.Gap or (config.Window.NewElements and 1 or 6)) }
),
}
)
vStackElement.ElementFrame = frame
local elementsModule = config.ElementsModule
elementsModule.Load(vStackElement, frame, elementsModule.Elements, config.Window, config.WindUI, nil, elementsModule, config.UIScale, config.Tab)
return vStackElement.__type, vStackElement
end

return VStackElement
end

function Modules.ViewportElement()
local Creator = Modules.load("Creator")
local New = Creator.New
local ViewportElement = {}
function ViewportElement.New(self, config)
local viewportElement = {
__type = "Viewport",
Object = config.Object,
Camera = config.Camera or Instance.new("Camera"),
Interactive = config.Interactive or false,
Height = config.Height or 200,
Focused = config.Focused ~= false,
}
local isDragging = false
local isPinching = false
local magnitude, lastPosition = 0
local roundFrame = Creator.NewRoundFrame(
config.Window.ElementConfig.UICorner,
"Squircle",
{
Size = UDim2.new(1, 0, 0, viewportElement.Height),
Parent = config.Parent,
ThemeTag = { ImageColor3 = "ViewportBackground", ImageTransparency = "ViewportBackgroundTransparency" },
},
{
New(
"CanvasGroup",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
New("UICorner", { CornerRadius = UDim.new(0, config.Window.ElementConfig.UICorner) }),
New(
"ViewportFrame",
{ Name = "Viewport", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, CurrentCamera = viewportElement.Camera, Active = viewportElement.Interactive },
{ viewportElement.Object }
),
}
),
}
)
local function IsTouchInsideViewport(position)
local absolutePosition = roundFrame.CanvasGroup.Viewport.AbsolutePosition
local absoluteSize = roundFrame.CanvasGroup.Viewport.AbsoluteSize
return position.X >= absolutePosition.X
and position.X <= absolutePosition.X + absoluteSize.X
and position.Y >= absolutePosition.Y
and position.Y <= absolutePosition.Y + absoluteSize.Y
end

local guid = config.WindUI.GenerateGUID()
Creator.AddSignal(roundFrame.CanvasGroup.Viewport.MouseEnter, function()
if viewportElement.Interactive then config.Tab.UIElements.ContainerFrame.ScrollingEnabled = false end
end)

Creator.AddSignal(roundFrame.CanvasGroup.Viewport.InputEnded, function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
config.Tab.UIElements.ContainerFrame.ScrollingEnabled = true
end
end)

Creator.AddSignal(roundFrame.CanvasGroup.Viewport.InputBegan, function(input)
if viewportElement.Interactive then
if (input.UserInputType == Enum.UserInputType.MouseButton1) or (input.UserInputType == Enum.UserInputType.Touch and not isPinching) then
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
config.WindUI.CurrentInput = guid
isDragging = true
lastPosition = input.Position
end
end
end)

Creator.AddSignal(UserInputService.InputEnded, function(input)
if viewportElement.Interactive then
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
config.WindUI.CurrentInput = nil
isDragging = false
end
end
end)

Creator.AddSignal(UserInputService.InputChanged, function(input)
if viewportElement.Interactive and isDragging and not isPinching then
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
local delta = input.Position - lastPosition
lastPosition = input.Position
local pivot = viewportElement.Object:GetPivot().Position
local camera = viewportElement.Camera
local yawRotation = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), -delta.X * 0.02)
camera.CFrame = CFrame.new(pivot) * yawRotation * CFrame.new(-pivot) * camera.CFrame
local pitchRotation = CFrame.fromAxisAngle(camera.CFrame.RightVector, -delta.Y * 0.02)
local cframe = CFrame.new(pivot) * pitchRotation * CFrame.new(-pivot) * camera.CFrame
if cframe.UpVector.Y > 0.1 then camera.CFrame = cframe end
end
end
end)

Creator.AddSignal(roundFrame.CanvasGroup.Viewport.InputChanged, function(input)
if viewportElement.Interactive then
if input.UserInputType == Enum.UserInputType.MouseWheel then
local positionZ = input.Position.Z * 2
viewportElement.Camera.CFrame += viewportElement.Camera.CFrame.LookVector * positionZ
end
end
end)

Creator.AddSignal(UserInputService.TouchPinch, function(touchPositions, scale, velocity, state)
if not IsTouchInsideViewport(touchPositions[1]) or not IsTouchInsideViewport(touchPositions[2]) then return end
if viewportElement.Interactive then
if state == Enum.UserInputState.Begin then
isPinching = true
isDragging = false
magnitude = (touchPositions[1] - touchPositions[2]).Magnitude
elseif state == Enum.UserInputState.Change then
if isPinching then
local magnitude2 = (touchPositions[1] - touchPositions[2]).Magnitude
local magnitude22 = (magnitude2 - magnitude) * 0.03
magnitude = magnitude2
viewportElement.Camera.CFrame += viewportElement.Camera.CFrame.LookVector * magnitude22
end
elseif state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then
isPinching = false
end
end
end)

local function FocusCamera()
local size = viewportElement.Object:IsA("BasePart") and viewportElement.Object.Size or select(2, viewportElement.Object:GetBoundingBox(0))
local maxValue = math.max(size.X, size.Y, size.Z)
local maxValue2 = maxValue * 2
local pivot = viewportElement.Object:GetPivot().Position
viewportElement.Camera.CFrame = CFrame.new(pivot + Vector3.new(0, maxValue / 2, maxValue2), pivot)
end

if viewportElement.Focused then FocusCamera() end
function viewportElement.SetObject(self2, newObject, refocus)
if refocus then newObject = newObject:Clone() end
if viewportElement.Object then viewportElement.Object:Destroy() end
viewportElement.Object = newObject
viewportElement.Object.Parent = roundFrame.CanvasGroup.Viewport
end

function viewportElement.SetHeight(self2, height) roundFrame.Size = UDim2.new(1, 0, 0, height) end

function viewportElement.Focus(self2)
if viewportElement.Object then FocusCamera() end
end

function viewportElement.SetCamera(self2, camera)
viewportElement.Camera = camera
roundFrame.CanvasGroup.Viewport.CurrentCamera = camera
end

function viewportElement.SetInteractive(self2, interactive)
viewportElement.Interactive = interactive
roundFrame.CanvasGroup.Viewport.Active = interactive
end

viewportElement.Main = roundFrame
return viewportElement.__type, viewportElement
end

return ViewportElement
end

function Modules.ElementRegistry()
return {
Elements = {
Paragraph = Modules.load("Paragraph"),
Button = Modules.load("ButtonElement"),
Toggle = Modules.load("ToggleElement"),
Slider = Modules.load("SliderElement"),
ProgressBar = Modules.load("ProgressBarElement"),
Keybind = Modules.load("KeybindElement"),
Input = Modules.load("InputElement"),
Dropdown = Modules.load("DropdownElement"),
Code = Modules.load("CodeElement"),
Colorpicker = Modules.load("ColorpickerElement"),
Section = Modules.load("SectionElement"),
Divider = Modules.load("DividerElement"),
Space = Modules.load("SpaceElement"),
Image = Modules.load("ImageElement"),
Group = Modules.load("GroupElement"),
HStack = Modules.load("HStackElement"),
VStack = Modules.load("VStackElement"),
Viewport = Modules.load("ViewportElement"),
},
Load = function(parentTable, parent, elements, window, windUI, elementCallback, elementsModule, uiScale, parentTab)
for key, elementModule in next, elements do
parentTable[key] = function(self, config)
config = config or {}
config.Tab = parentTab or parentTable
config.ParentType = parentTable.__type
config.ParentTable = parentTable
config.Index = #parentTable.Elements + 1
config.GlobalIndex = #window.AllElements + 1
config.Parent = parent
config.Window = window
config.WindUI = windUI
config.UIScale = uiScale
config.ElementsModule = elementsModule
local elementFrame, elementData = elementModule:New(config)
if config.Flag and typeof(config.Flag) == "string" then
if window.CurrentConfig then
window.CurrentConfig:Register(config.Flag, elementData)
if window.PendingConfigData and window.PendingConfigData[config.Flag] then
local pendingConfigDataItem = window.PendingConfigData[config.Flag]
local configManager = window.ConfigManager
if configManager.Parser[pendingConfigDataItem.__type] then
task.defer(function()
local success, success2 = pcall(
function() configManager.Parser[pendingConfigDataItem.__type].Load(elementData, pendingConfigDataItem) end
)
if success then
window.PendingConfigData[config.Flag] = nil
else
warn("[ WindUI ] Failed to apply pending config for '" .. config.Flag .. "': " .. tostring(success2))
end
end)
end
end
else
window.PendingFlags = window.PendingFlags or {}
window.PendingFlags[config.Flag] = elementData
end
end
local returnedElement
for key2, methodValue in next, elementData do
if typeof(methodValue) == "table" and key2 ~= "ElementFrame" and key2:match("Frame$") then
returnedElement = methodValue
break
end
end
if returnedElement then
elementData.ElementFrame = returnedElement.UIElements.Main
function elementData.SetTitle(self2, title) return returnedElement.SetTitle and returnedElement:SetTitle(title) end

function elementData.SetDesc(self2, desc) return returnedElement.SetDesc and returnedElement:SetDesc(desc) end

function elementData.SetImage(self2, image1, image) return returnedElement.SetImage and returnedElement:SetImage(image1, image) end

function elementData.SetThumbnail(self2, thumbnail1, thumbnail)
return returnedElement.SetThumbnail and returnedElement:SetThumbnail(thumbnail1, thumbnail)
end

function elementData.Highlight(self2) returnedElement:Highlight() end

function elementData.Destroy(self2)
returnedElement:Destroy()
local found = table.find(window.AllElements, elementData)
if found then table.remove(window.AllElements, found) end
table.remove(parentTable.Elements, config.Index)
table.remove(parentTab.Elements, config.Index)
parentTable:UpdateAllElementShapes(parentTable)
end
end
if elementData.__type == "Slider" then elementData.InitialValue = elementData.Value.Default end
table.insert(window.AllElements, elementData)
parentTable.Elements[config.Index] = elementData
if parentTab then parentTab.Elements[config.Index] = elementData end
if window.NewElements then parentTable:UpdateAllElementShapes(parentTable) end
if elementCallback then elementCallback(elementData, parentTable.Elements) end
return elementData
end
end
function parentTable.UpdateAllElementShapes(self, elements2)
for key, element in next, elements2.Elements do
local newElement
for key2, uiElement in pairs(element) do
if typeof(uiElement) == "table" and key2:match("Frame$") then
newElement = uiElement
break
end
end
if not newElement and element.UpdateShape then newElement = element end
if newElement then
newElement.Index = key
if newElement.UpdateShape then newElement.UpdateShape(elements2) end
end
end
end
end,
}
end

function Modules.TabManager()
local Window, WindUI
local Players = game:GetService("Players")
local mouse = Players.LocalPlayer:GetMouse()
local Creator = Modules.load("Creator")
local New = Creator.New
local NewToolTip = Modules.load("ToolTip").New
local NewScrollSlider = Modules.load("ScrollSlider").New
local TabManager = { Tabs = {}, Containers = {}, SelectedTab = nil, TabCount = 0, ToolTipParent = nil, TabHighlight = nil, OnChangeFunc = function(newTab) end }
function TabManager.Init(window, windUI, toolTipParent, tabHighlight)
Window = window
WindUI = windUI
TabManager.ToolTipParent = toolTipParent
TabManager.TabHighlight = tabHighlight
return TabManager
end

function TabManager.New(config, tabConfig)
local tabElement = {
__type = "Tab",
Title = config.Title or "Tab",
Desc = config.Desc,
Icon = config.Icon,
IconColor = config.IconColor,
IconShape = config.IconShape,
IconThemed = config.IconThemed,
Locked = config.Locked,
ShowTabTitle = config.ShowTabTitle,
TabTitleAlign = config.TabTitleAlign or "Left",
CustomEmptyPage = (config.CustomEmptyPage and next(config.CustomEmptyPage) ~= nil) and config.CustomEmptyPage
or { Icon = "lucide:frown", IconSize = 48, Title = "This tab is Empty", Desc = nil },
Border = config.Border,
Selected = false,
Index = nil,
Parent = config.Parent,
UIElements = {},
Elements = {},
ContainerFrame = nil,
UICorner = Window.UICorner - (Window.UIPadding / 2),
Gap = Window.NewElements and 1 or 6,
TabPaddingX = 4 + (Window.UIPadding / 2),
TabPaddingY = 3 + (Window.UIPadding / 2),
TitlePaddingY = 0,
}
if tabElement.IconShape then
tabElement.TabPaddingX = 2 + (Window.UIPadding / 4)
tabElement.TabPaddingY = 2 + (Window.UIPadding / 4)
tabElement.TitlePaddingY = 2 + (Window.UIPadding / 4)
end
TabManager.TabCount = TabManager.TabCount + 1
local tabCount = TabManager.TabCount
tabElement.Index = tabCount
tabElement.UIElements.Main = Creator.NewRoundFrame(
tabElement.UICorner,
"Squircle",
{ BackgroundTransparency = 1, Size = UDim2.new(1, -7, 0, 0), AutomaticSize = "Y", Parent = config.Parent, ThemeTag = { ImageColor3 = "TabBackground" }, ImageTransparency = 1 },
{
Creator.NewRoundFrame(
tabElement.UICorner - 1,
"Glass-1.4",
{
Size = UDim2.new(1, 1, 1, 1),
ThemeTag = { ImageColor3 = "TabBorder" },
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
ImageTransparency = 1,
Name = "Outline",
},
{}
),
Creator.NewRoundFrame(
tabElement.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = "Y", ThemeTag = { ImageColor3 = "Text" }, ImageTransparency = 1, Name = "Frame" },
{
New(
"UIListLayout",
{ SortOrder = "LayoutOrder", Padding = UDim.new(0, 2 + (Window.UIPadding / 2)), FillDirection = "Horizontal", VerticalAlignment = "Center" }
),
New(
"TextLabel",
{
Text = tabElement.Title,
ThemeTag = { TextColor3 = "TabTitle" },
TextTransparency = not tabElement.Locked and 0.4 or 0.7,
TextSize = 15,
Size = UDim2.new(1, 0, 0, 0),
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
TextWrapped = true,
RichText = true,
AutomaticSize = "Y",
LayoutOrder = 2,
TextXAlignment = "Left",
BackgroundTransparency = 1,
},
{ New("UIPadding", { PaddingTop = UDim.new(0, tabElement.TitlePaddingY), PaddingBottom = UDim.new(0, tabElement.TitlePaddingY) }) }
),
New(
"UIPadding",
{
PaddingTop = UDim.new(0, tabElement.TabPaddingY),
PaddingLeft = UDim.new(0, tabElement.TabPaddingX),
PaddingRight = UDim.new(0, tabElement.TabPaddingX),
PaddingBottom = UDim.new(0, tabElement.TabPaddingY),
}
),
}
),
},
true
)
Creator.BindRipple(tabElement.UIElements.Main, tabElement.UICorner, function() return not tabElement.Locked end)
tabElement.UIElements.Indicator = Creator.NewRoundFrame(
99,
"Squircle",
{
Name = "Indicator",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Size = UDim2.fromOffset(3, 0),
ZIndex = 5,
ThemeTag = { ImageColor3 = "Primary" },
Parent = tabElement.UIElements.Main,
}
)
local textOffset = 0
local iconImage
local iconImage2
if tabElement.Icon then
iconImage = Creator.Image(
tabElement.Icon,
tabElement.Icon .. ":" .. tabElement.Title,
0,
Window.Folder,
tabElement.__type,
not tabElement.IconColor,
tabElement.IconThemed,
"TabIcon"
)
iconImage.Size = UDim2.new(0, 16, 0, 16)
if tabElement.IconColor then iconImage.ImageLabel.ImageColor3 = tabElement.IconColor end
if not tabElement.IconShape then
iconImage.Parent = tabElement.UIElements.Main.Frame
tabElement.UIElements.Icon = iconImage
iconImage.ImageLabel.ImageTransparency = not tabElement.Locked and 0 or 0.7
textOffset = -18 - (Window.UIPadding / 2)
tabElement.UIElements.Main.Frame.TextLabel.Size = UDim2.new(1, textOffset, 0, 0)
elseif tabElement.IconColor then
Creator.NewRoundFrame(
tabElement.IconShape ~= "Circle" and (tabElement.UICorner + 5 - (2 + (Window.UIPadding / 4))) or 9999,
"Squircle",
{ Size = UDim2.new(0, 26, 0, 26), ImageColor3 = tabElement.IconColor, Parent = tabElement.UIElements.Main.Frame },
{
iconImage,
Creator.NewRoundFrame(
tabElement.IconShape ~= "Circle" and (tabElement.UICorner + 5 - (2 + (Window.UIPadding / 4))) or 9999,
"Glass-1.4",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "White" }, ImageTransparency = 0, Name = "Outline" },
{}
),
}
)
iconImage.AnchorPoint = Vector2.new(0.5, 0.5)
iconImage.Position = UDim2.new(0.5, 0, 0.5, 0)
iconImage.ImageLabel.ImageTransparency = 0
iconImage.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(tabElement.IconColor, 0.68)
textOffset = -28 - (Window.UIPadding / 2)
tabElement.UIElements.Main.Frame.TextLabel.Size = UDim2.new(1, textOffset, 0, 0)
end
iconImage2 = Creator.Image(tabElement.Icon, tabElement.Icon .. ":" .. tabElement.Title, 0, Window.Folder, tabElement.__type, true, tabElement.IconThemed)
iconImage2.Size = UDim2.new(0, 16, 0, 16)
iconImage2.ImageLabel.ImageTransparency = not tabElement.Locked and 0 or 0.7
textOffset = -30
end
tabElement.UIElements.ContainerFrame = New(
"ScrollingFrame",
{
Size = UDim2.new(1, 0, 1, tabElement.ShowTabTitle and -((Window.UIPadding * 2.4) + 12) or 0),
BackgroundTransparency = 1,
ScrollBarThickness = 0,
ElasticBehavior = "Never",
CanvasSize = UDim2.new(0, 0, 0, 0),
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
AutomaticCanvasSize = "Y",
ScrollingDirection = "Y",
},
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, not Window.HidePanelBackground and 20 or 10),
PaddingLeft = UDim.new(0, not Window.HidePanelBackground and 20 or 10),
PaddingRight = UDim.new(0, not Window.HidePanelBackground and 20 or 10),
PaddingBottom = UDim.new(0, not Window.HidePanelBackground and 20 or 10),
}
),
New("UIListLayout", { SortOrder = "LayoutOrder", Padding = UDim.new(0, tabElement.Gap), HorizontalAlignment = "Center" }),
}
)
tabElement.UIElements.ContainerFrameCanvas = New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Parent = Window.UIElements.MainBar, ZIndex = 5 },
{
tabElement.UIElements.ContainerFrame,
New(
"Frame",
{ Size = UDim2.new(1, -14, 1, -14), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Name = "ScrollSliderHolder" }
),
New(
"Frame",
{ Size = UDim2.new(1, 0, 0, ((Window.UIPadding * 2.4) + 12)), BackgroundTransparency = 1, Visible = tabElement.ShowTabTitle or false, Name = "TabTitle" },
{
iconImage2,
New(
"TextLabel",
{
Text = tabElement.Title,
ThemeTag = { TextColor3 = "Text" },
TextSize = 20,
TextTransparency = 0.1,
Size = UDim2.new(0, 0, 1, 0),
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
RichText = true,
LayoutOrder = 2,
TextXAlignment = "Left",
BackgroundTransparency = 1,
AutomaticSize = "X",
}
),
New("UIPadding", { PaddingTop = UDim.new(0, 20), PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20), PaddingBottom = UDim.new(0, 20) }),
New(
"UIListLayout",
{
SortOrder = "LayoutOrder",
Padding = UDim.new(0, 10),
FillDirection = "Horizontal",
VerticalAlignment = "Center",
HorizontalAlignment = tabElement.TabTitleAlign,
}
),
}
),
New(
"Frame",
{
Size = UDim2.new(1, 0, 0, 1),
BackgroundTransparency = 0.9,
ThemeTag = { BackgroundColor3 = "Text" },
Position = UDim2.new(0, 0, 0, ((Window.UIPadding * 2.4) + 12)),
Visible = tabElement.ShowTabTitle or false,
}
),
}
)
TabManager.Containers[tabCount] = tabElement.UIElements.ContainerFrameCanvas
TabManager.Tabs[tabCount] = tabElement
tabElement.ContainerFrame = tabElement.UIElements.ContainerFrameCanvas
Creator.AddSignal(tabElement.UIElements.Main.MouseButton1Click, function()
if not tabElement.Locked then TabManager:SelectTab(tabCount) end
end)

if Window.ScrollBarEnabled then
NewScrollSlider(tabElement.UIElements.ContainerFrame, tabElement.UIElements.ContainerFrameCanvas.ScrollSliderHolder, Window, 3, WindUI)
end
local descLabel
local thread
local connection
local isScrolling = false
if tabElement.Desc then
Creator.AddSignal(tabElement.UIElements.Main.InputBegan, function()
isScrolling = true
thread = task.spawn(function()
task.wait(0.35)
if isScrolling and not descLabel then
descLabel = NewToolTip(tabElement.Desc, TabManager.ToolTipParent, true)
descLabel.Container.AnchorPoint = Vector2.new(0.5, 0.5)
local function updatePosition()
if descLabel then descLabel.Container.Position = UDim2.new(0, mouse.X, 0, mouse.Y - 4) end
end

updatePosition()
connection = mouse.Move:Connect(updatePosition)
descLabel:Open()
end
end)
end)
end
Creator.AddSignal(tabElement.UIElements.Main.MouseEnter, function()
if not tabElement.Locked then
Creator.SetThemeTag(tabElement.UIElements.Main.Frame, { ImageTransparency = "TabBackgroundHoverTransparency", ImageColor3 = "TabBackgroundHover" }, 0.1)
end
end)

Creator.AddSignal(tabElement.UIElements.Main.InputEnded, function()
if tabElement.Desc then
isScrolling = false
if thread then
task.cancel(thread)
thread = nil
end
if connection then
connection:Disconnect()
connection = nil
end
if descLabel then
descLabel:Close()
descLabel = nil
end
end
if not tabElement.Locked then Creator.SetThemeTag(tabElement.UIElements.Main.Frame, { ImageTransparency = "TabBorderTransparency" }, 0.1) end
end)

function tabElement.ScrollToTheElement(self, elementIndex)
tabElement.UIElements.ContainerFrame.ScrollingEnabled = false
Creator.Tween(
tabElement.UIElements.ContainerFrame,
0.45,
{
CanvasPosition = Vector2.new(
0,
tabElement.Elements[elementIndex].ElementFrame.AbsolutePosition.Y
- tabElement.UIElements.ContainerFrame.AbsolutePosition.Y
- tabElement.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
task.spawn(function()
task.wait(0.48)
if tabElement.Elements[elementIndex].Highlight then tabElement.Elements[elementIndex]:Highlight() end
tabElement.UIElements.ContainerFrame.ScrollingEnabled = true
end)

return tabElement
end

local elementRegistry = Modules.load("ElementRegistry")
elementRegistry.Load(tabElement, tabElement.UIElements.ContainerFrame, elementRegistry.Elements, Window, WindUI, nil, elementRegistry, tabConfig, tabElement)
function tabElement.LockAll(self)
for _, element in next, Window.AllElements do
if element.Tab and element.Tab.Index and element.Tab.Index == tabElement.Index and element.Lock then element:Lock() end
end
end

function tabElement.UnlockAll(self)
for _, element in next, Window.AllElements do
if element.Tab and element.Tab.Index and element.Tab.Index == tabElement.Index and element.Unlock then element:Unlock() end
end
end

function tabElement.GetLocked(self)
local tabManagerData = {}
for _, element in next, Window.AllElements do
if element.Tab and element.Tab.Index and element.Tab.Index == tabElement.Index and element.Locked == true then table.insert(tabManagerData, element) end
end
return tabManagerData
end

function tabElement.GetUnlocked(self)
local tabManagerData = {}
for _, element in next, Window.AllElements do
if element.Tab and element.Tab.Index and element.Tab.Index == tabElement.Index and element.Locked == false then table.insert(tabManagerData, element) end
end
return tabManagerData
end

function tabElement.Select(self) return TabManager:SelectTab(tabElement.Index) end

task.spawn(function()
local iconImage3
if tabElement.CustomEmptyPage.Icon then
iconImage3 = Creator.Image(tabElement.CustomEmptyPage.Icon, tabElement.CustomEmptyPage.Icon, 0, "Temp", "EmptyPage", true)
iconImage3.Size = UDim2.fromOffset(tabElement.CustomEmptyPage.IconSize or 48, tabElement.CustomEmptyPage.IconSize or 48)
end
local frame = New(
"Frame",
{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y), Parent = tabElement.UIElements.ContainerFrame },
{
New(
"UIListLayout",
{ Padding = UDim.new(0, 8), SortOrder = "LayoutOrder", VerticalAlignment = "Center", HorizontalAlignment = "Center", FillDirection = "Vertical" }
),
iconImage3,
tabElement.CustomEmptyPage.Title and New(
"TextLabel",
{
AutomaticSize = "XY",
Text = tabElement.CustomEmptyPage.Title,
ThemeTag = { TextColor3 = "Text" },
TextSize = 18,
TextTransparency = 0.5,
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
}
) or nil,
tabElement.CustomEmptyPage.Desc and New(
"TextLabel",
{
AutomaticSize = "XY",
Text = tabElement.CustomEmptyPage.Desc,
ThemeTag = { TextColor3 = "Text" },
TextSize = 15,
TextTransparency = 0.65,
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
}
) or nil,
}
)
local dragConnection
dragConnection = Creator.AddSignal(tabElement.UIElements.ContainerFrame.ChildAdded, function()
frame.Visible = false
dragConnection:Disconnect()
end)
end)

return tabElement
end

function TabManager.OnChange(self, onChangeFunc) TabManager.OnChangeFunc = onChangeFunc end

function TabManager.SelectTab(self, selectedTab)
if not TabManager.Tabs[selectedTab].Locked then
TabManager.SelectedTab = selectedTab
for _, tab in next, TabManager.Tabs do
if not tab.Locked then
Creator.SetThemeTag(tab.UIElements.Main, { ImageTransparency = "TabBorderTransparency" }, 0.15)
if tab.Border then Creator.SetThemeTag(tab.UIElements.Main.Outline, { ImageTransparency = "TabBorderTransparency" }, 0.15) end
Creator.SetThemeTag(tab.UIElements.Main.Frame.TextLabel, { TextTransparency = "TabTextTransparency" }, 0.15)
if tab.UIElements.Icon and not tab.IconColor then
Creator.SetThemeTag(tab.UIElements.Icon.ImageLabel, { ImageTransparency = "TabIconTransparency" }, 0.15)
end
tab.Selected = false
Creator.Tween(tab.UIElements.Indicator, 0.25, { Size = UDim2.fromOffset(3, 0) }):Play()
end
end
Creator.SetThemeTag(
TabManager.Tabs[selectedTab].UIElements.Main,
{ ImageColor3 = "TabBackgroundActive", ImageTransparency = "TabBackgroundActiveTransparency" },
0.15
)
if TabManager.Tabs[selectedTab].Border then
Creator.SetThemeTag(TabManager.Tabs[selectedTab].UIElements.Main.Outline, { ImageTransparency = "TabBorderTransparencyActive" }, 0.15)
end
Creator.SetThemeTag(TabManager.Tabs[selectedTab].UIElements.Main.Frame.TextLabel, { TextTransparency = "TabTextTransparencyActive" }, 0.15)
if TabManager.Tabs[selectedTab].UIElements.Icon and not TabManager.Tabs[selectedTab].IconColor then
Creator.SetThemeTag(TabManager.Tabs[selectedTab].UIElements.Icon.ImageLabel, { ImageTransparency = "TabIconTransparencyActive" }, 0.15)
end
TabManager.Tabs[selectedTab].Selected = true
Creator.Tween(TabManager.Tabs[selectedTab].UIElements.Indicator, 0.4, { Size = UDim2.fromOffset(3, 18) }, Enum.EasingStyle.Back):Play()
task.spawn(function()
for _, container in next, TabManager.Containers do
container.AnchorPoint = Vector2.new(0, 0.06)
container.Visible = false
end
TabManager.Containers[selectedTab].Visible = true
local TweenService = game:GetService("TweenService")
local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local tween = TweenService:Create(TabManager.Containers[selectedTab], tweenInfo, { AnchorPoint = Vector2.new(0, 0) })
tween:Play()
end)

TabManager.OnChangeFunc(selectedTab)
end
end

return TabManager
end

function Modules.SidebarSection()
local SidebarSection = {}
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local TabManager = Modules.load("TabManager")
function SidebarSection.New(config, parent, config2, properties, window)
local SidebarSection2 = {
Title = config.Title or "Section",
Icon = config.Icon,
IconThemed = config.IconThemed,
Opened = config.Opened or false,
HeaderSize = 42,
IconSize = 18,
Expandable = false,
}
local iconImage
if SidebarSection2.Icon then
iconImage = Creator.Image(SidebarSection2.Icon, SidebarSection2.Icon, 0, config2, "Section", true, SidebarSection2.IconThemed, "TabSectionIcon")
iconImage.Size = UDim2.new(0, SidebarSection2.IconSize, 0, SidebarSection2.IconSize)
iconImage.ImageLabel.ImageTransparency = 0.25
end
local chevronIcon = Creator.Icon("chevron-down")
local frame = New(
"Frame",
{ Size = UDim2.new(0, SidebarSection2.IconSize, 0, SidebarSection2.IconSize), BackgroundTransparency = 1, Visible = false },
{
New(
"ImageLabel",
{
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Image = chevronIcon and chevronIcon[1],
ImageRectSize = chevronIcon and chevronIcon[2] and chevronIcon[2].ImageRectSize,
ImageRectOffset = chevronIcon and chevronIcon[2] and chevronIcon[2].ImageRectPosition,
ThemeTag = { ImageColor3 = "Icon" },
ImageTransparency = 0.7,
}
),
}
)
local frame2 = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, SidebarSection2.HeaderSize), BackgroundTransparency = 1, Parent = parent, ClipsDescendants = true },
{
New(
"TextButton",
{ Size = UDim2.new(1, 0, 0, SidebarSection2.HeaderSize), BackgroundTransparency = 1, Text = "" },
{
iconImage,
New(
"TextLabel",
{
Text = SidebarSection2.Title,
TextXAlignment = "Left",
Size = UDim2.new(1, iconImage and (-SidebarSection2.IconSize - 10) * 2 or (-SidebarSection2.IconSize - 10), 1, 0),
ThemeTag = { TextColor3 = "Text" },
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
TextSize = 14,
BackgroundTransparency = 1,
TextTransparency = 0.7,
TextWrapped = true,
}
),
New("UIListLayout", { FillDirection = "Horizontal", VerticalAlignment = "Center", Padding = UDim.new(0, 10) }),
frame,
New("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11) }),
}
),
New(
"Frame",
{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = "Y", Name = "Content", Visible = true, Position = UDim2.new(
0,
0,
0,
SidebarSection2.HeaderSize
) },
{ New("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, window.Gap), VerticalAlignment = "Bottom" }) }
),
}
)
function SidebarSection2.Tab(self, tabConfig)
if not SidebarSection2.Expandable then
SidebarSection2.Expandable = true
frame.Visible = true
end
tabConfig.Parent = frame2.Content
return TabManager.New(tabConfig, properties)
end

function SidebarSection2.Open(self)
if SidebarSection2.Expandable then
SidebarSection2.Opened = true
Tween(
frame2,
0.33,
{ Size = UDim2.new(1, 0, 0, SidebarSection2.HeaderSize + (frame2.Content.AbsoluteSize.Y / properties)) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
Tween(frame.ImageLabel, 0.1, { Rotation = 180 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end

function SidebarSection2.Close(self)
if SidebarSection2.Expandable then
SidebarSection2.Opened = false
Tween(frame2, 0.26, { Size = UDim2.new(1, 0, 0, SidebarSection2.HeaderSize) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(frame.ImageLabel, 0.1, { Rotation = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end

Creator.AddSignal(frame2.TextButton.MouseButton1Click, function()
if SidebarSection2.Expandable then
if SidebarSection2.Opened then
SidebarSection2:Close()
else
SidebarSection2:Open()
end
end
end)

Creator.AddSignal(frame2.Content.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
if SidebarSection2.Opened then SidebarSection2:Open() end
end)

if SidebarSection2.Opened then task.spawn(function()
task.wait()
SidebarSection2:Open()
end) end

return SidebarSection2
end

return SidebarSection
end

function Modules.TabIcons()
return {
Tab = "table-of-contents",
Paragraph = "type",
Button = "square-mouse-pointer",
Toggle = "toggle-right",
Slider = "sliders-horizontal",
Keybind = "command",
Input = "text-cursor-input",
Dropdown = "chevrons-up-down",
Code = "terminal",
Colorpicker = "palette",
ProgressBar = "chart-bar",
}
end

function Modules.SearchBar()
local SearchBar = { Margin = 8, Padding = 9 }
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
function SearchBar.new(tabModule, parent, onClose)
local SearchBar2 = { IconSize = 18, Padding = 14, Radius = 22, Width = 400, MaxHeight = 380, Icons = Modules.load("TabIcons") }
local textBox = New(
"TextBox",
{
Text = "",
PlaceholderText = "Search...",
ThemeTag = { PlaceholderColor3 = "Placeholder", TextColor3 = "Text" },
Size = UDim2.new(1, -((SearchBar2.IconSize * 2) + (SearchBar2.Padding * 2)), 0, 0),
AutomaticSize = "Y",
ClipsDescendants = true,
ClearTextOnFocus = false,
BackgroundTransparency = 1,
TextXAlignment = "Left",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Regular),
TextSize = 18,
}
)
local closeIcon = Creator.Icon("x")
local imageLabel = New(
"ImageLabel",
{
Image = closeIcon and closeIcon[1],
ImageRectSize = closeIcon and closeIcon[2] and closeIcon[2].ImageRectSize,
ImageRectOffset = closeIcon and closeIcon[2] and closeIcon[2].ImageRectPosition,
BackgroundTransparency = 1,
ThemeTag = { ImageColor3 = "Icon" },
ImageTransparency = 0.1,
Size = UDim2.new(0, SearchBar2.IconSize, 0, SearchBar2.IconSize),
},
{
New(
"TextButton",
{
Size = UDim2.new(1, 8, 1, 8),
BackgroundTransparency = 1,
Active = true,
ZIndex = 999999999,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Text = "",
}
),
}
)
local scrollingFrame = New(
"ScrollingFrame",
{
Size = UDim2.new(1, 0, 0, 0),
AutomaticCanvasSize = "Y",
ScrollingDirection = "Y",
ElasticBehavior = "Never",
ScrollBarThickness = 0,
CanvasSize = UDim2.new(0, 0, 0, 0),
BackgroundTransparency = 1,
Visible = false,
},
{
New("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = "Vertical" }),
New(
"UIPadding",
{
PaddingTop = UDim.new(0, SearchBar2.Padding),
PaddingLeft = UDim.new(0, SearchBar2.Padding),
PaddingRight = UDim.new(0, SearchBar2.Padding),
PaddingBottom = UDim.new(0, SearchBar2.Padding),
}
),
}
)
local searchIcon = Creator.Icon("search")
local roundFrame = Creator.NewRoundFrame(
SearchBar2.Radius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "WindowSearchBarBackground" }, ImageTransparency = 0 },
{
Creator.NewRoundFrame(
SearchBar2.Radius,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, ThemeTag = { ImageColor3 = "White" }, ImageTransparency = 1, Name = "Frame" },
{
New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1 },
{
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
{
New(
"ImageLabel",
{
Image = searchIcon and searchIcon[1],
ImageRectSize = searchIcon and searchIcon[2] and searchIcon[2].ImageRectSize,
ImageRectOffset = searchIcon and searchIcon[2] and searchIcon[2].ImageRectPosition,
BackgroundTransparency = 1,
ThemeTag = { ImageColor3 = "Icon" },
ImageTransparency = 0.1,
Size = UDim2.new(0, SearchBar2.IconSize, 0, SearchBar2.IconSize),
}
),
textBox,
imageLabel,
New("UIListLayout", { Padding = UDim.new(0, SearchBar2.Padding), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
New("UIPadding", { PaddingLeft = UDim.new(0, SearchBar2.Padding), PaddingRight = UDim.new(0, SearchBar2.Padding) }),
}
),
}
),
New(
"Frame",
{ BackgroundTransparency = 1, AutomaticSize = "Y", Size = UDim2.new(1, 0, 0, 0), Name = "Results" },
{
New("Frame", { Size = UDim2.new(1, 0, 0, 1), ThemeTag = { BackgroundColor3 = "Outline" }, BackgroundTransparency = 0.9, Visible = false }),
scrollingFrame,
New("UISizeConstraint", { MaxSize = Vector2.new(SearchBar2.Width, SearchBar2.MaxHeight) }),
}
),
New("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = "Vertical" }),
}
),
}
)
local frame = New(
"Frame",
{
Size = UDim2.new(0, SearchBar2.Width, 0, 0),
AutomaticSize = "Y",
Parent = parent,
BackgroundTransparency = 1,
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
Visible = false,
ZIndex = 99999999,
},
{ New("UIScale", { Scale = 0.9 }), roundFrame }
)
local function CreateSearchTab(title, desc, icon, parent2, visible, callback)
local iconData = Creator.Icon(icon)
local textButton = New(
"TextButton",
{ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = "Y", BackgroundTransparency = 1, Parent = parent2 or nil },
{
Creator.NewRoundFrame(
SearchBar2.Radius - 11,
"Squircle",
{
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
ThemeTag = { ImageColor3 = "Text" },
ImageTransparency = 1,
Name = "Main",
},
{
Creator.NewRoundFrame(
SearchBar2.Radius - 11,
"Glass-1",
{
Size = UDim2.new(1, 0, 1, 0),
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
ThemeTag = { ImageColor3 = "White" },
ImageTransparency = 1,
Name = "Outline",
},
{
New(
"UIPadding",
{
PaddingTop = UDim.new(0, SearchBar2.Padding - 2),
PaddingLeft = UDim.new(0, SearchBar2.Padding),
PaddingRight = UDim.new(0, SearchBar2.Padding),
PaddingBottom = UDim.new(0, SearchBar2.Padding - 2),
}
),
New(
"ImageLabel",
{
Image = iconData and iconData[1],
ImageRectSize = iconData and iconData[2] and iconData[2].ImageRectSize,
ImageRectOffset = iconData and iconData[2] and iconData[2].ImageRectPosition,
BackgroundTransparency = 1,
ThemeTag = { ImageColor3 = "Icon" },
ImageTransparency = 0.1,
Size = UDim2.new(0, SearchBar2.IconSize, 0, SearchBar2.IconSize),
}
),
New(
"Frame",
{ Size = UDim2.new(1, -SearchBar2.IconSize - SearchBar2.Padding, 0, 0), BackgroundTransparency = 1 },
{
New(
"TextLabel",
{
Text = title,
ThemeTag = { TextColor3 = "Text" },
TextSize = 17,
BackgroundTransparency = 1,
TextXAlignment = "Left",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
Size = UDim2.new(1, 0, 0, 0),
TextTruncate = "AtEnd",
AutomaticSize = "Y",
Name = "Title",
}
),
New(
"TextLabel",
{
Text = desc or "",
Visible = desc and true or false,
ThemeTag = { TextColor3 = "Text" },
TextSize = 15,
TextTransparency = 0.3,
BackgroundTransparency = 1,
TextXAlignment = "Left",
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
Size = UDim2.new(1, 0, 0, 0),
TextTruncate = "AtEnd",
AutomaticSize = "Y",
Name = "Desc",
}
) or nil,
New("UIListLayout", { Padding = UDim.new(0, 6), FillDirection = "Vertical" }),
}
),
New("UIListLayout", { Padding = UDim.new(0, SearchBar2.Padding), FillDirection = "Horizontal" }),
}
),
},
true
),
New(
"Frame",
{ Name = "ParentContainer", Size = UDim2.new(1, -SearchBar2.Padding, 0, 0), AutomaticSize = "Y", BackgroundTransparency = 1, Visible = visible },
{
Creator.NewRoundFrame(
99,
"Squircle",
{ Size = UDim2.new(0, 2, 1, 0), BackgroundTransparency = 1, ThemeTag = { ImageColor3 = "Text" }, ImageTransparency = 0.9 }
),
New(
"Frame",
{ Size = UDim2.new(1, -SearchBar2.Padding - 2, 0, 0), Position = UDim2.new(0, SearchBar2.Padding + 2, 0, 0), BackgroundTransparency = 1 },
{ New("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = "Vertical" }) }
),
}
),
New("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = "Vertical", HorizontalAlignment = "Right" }),
}
)
textButton.Main.Size = UDim2.new(
1,
0,
0,
textButton.Main.Outline.Frame.Desc.Visible
and (((SearchBar2.Padding - 2) * 2) + textButton.Main.Outline.Frame.Title.TextBounds.Y + 6 + textButton.Main.Outline.Frame.Desc.TextBounds.Y)
or (((SearchBar2.Padding - 2) * 2) + textButton.Main.Outline.Frame.Title.TextBounds.Y)
)
Creator.AddSignal(textButton.Main.MouseEnter, function() Tween(textButton.Main, 0.04, { ImageTransparency = 0.95 }):Play() end)
Creator.AddSignal(textButton.Main.InputEnded, function() Tween(textButton.Main, 0.08, { ImageTransparency = 1 }):Play() end)
Creator.AddSignal(textButton.Main.MouseButton1Click, function()
if callback then callback() end
end)

return textButton
end

local function ContainsText(source, query)
if not query or query == "" then return false end
if not source or source == "" then return false end
local lowerText = string.lower(source)
local lowerText2 = string.lower(query)
return string.find(lowerText, lowerText2, 1, true) ~= nil
end

local function Search(query)
if not query or query == "" then return {} end
local searchBarData = {}
for key, tab in next, tabModule.Tabs do
local isTabMatch = ContainsText(tab.Title or "", query)
local elements = {}
for key2, element in next, tab.Elements do
if element.__type ~= "Section" then
local isTitleMatch = ContainsText(element.Title or "", query)
local isDescMatch = ContainsText(element.Desc or "", query)
if isTitleMatch or isDescMatch then
elements[key2] = { Title = element.Title, Desc = element.Desc, Original = element, __type = element.__type, Index = key2 }
end
end
end
if isTabMatch or next(elements) ~= nil then searchBarData[key] = { Tab = tab, Title = tab.Title, Icon = tab.Icon, Elements = elements } end
end
return searchBarData
end

Creator.AddSignal(
scrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"),
function()
Tween(
scrollingFrame,
0.06,
{ Size = UDim2.new(1, 0, 0, math.clamp(scrollingFrame.UIListLayout.AbsoluteContentSize.Y + (SearchBar2.Padding * 2), 0, SearchBar2.MaxHeight)) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.InOut
):Play()
end
)
function SearchBar2.Open(self)
task.spawn(function()
roundFrame.Frame.Visible = true
frame.Visible = true
Tween(frame.UIScale, 0.12, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end)
end

function SearchBar2.Close(self, isDestroy)
task.spawn(function()
onClose()
roundFrame.Frame.Visible = false
Tween(frame.UIScale, 0.12, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
task.wait(0.12)
frame.Visible = false
if isDestroy then frame:Destroy() end
end)
end

Creator.AddSignal(imageLabel.TextButton.MouseButton1Click, function() SearchBar2:Close(true) end)
SearchBar2:Open()
function SearchBar2.Search(self, query)
query = query or ""
local searchResults = Search(query)
scrollingFrame.Visible = true
roundFrame.Frame.Results.Frame.Visible = true
for _, child in next, scrollingFrame:GetChildren() do
if child.ClassName ~= "UIListLayout" and child.ClassName ~= "UIPadding" then child:Destroy() end
end
if searchResults and next(searchResults) ~= nil then
for key, searchItem in next, searchResults do
local tab = SearchBar2.Icons.Tab
local searchTab = CreateSearchTab(searchItem.Title, nil, tab, scrollingFrame, true, function()
SearchBar2:Close()
tabModule:SelectTab(key)
end)

if searchItem.Elements and next(searchItem.Elements) ~= nil then
for _, element in next, searchItem.Elements do
local icon = SearchBar2.Icons[element.__type]
CreateSearchTab(
element.Title,
element.Desc,
icon,
searchTab:FindFirstChild("ParentContainer") and searchTab.ParentContainer.Frame or nil,
false,
function()
SearchBar2:Close()
tabModule:SelectTab(key)
if searchItem.Tab.ScrollToTheElement then searchItem.Tab:ScrollToTheElement(element.Index) end
end
)
end
end
end
elseif query ~= "" then
New(
"TextLabel",
{
Size = UDim2.new(1, 0, 0, 70),
Text = "No results found",
TextSize = 16,
ThemeTag = { TextColor3 = "Text" },
TextTransparency = 0.2,
BackgroundTransparency = 1,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
Parent = scrollingFrame,
Name = "NotFound",
}
)
else
scrollingFrame.Visible = false
roundFrame.Frame.Results.Frame.Visible = false
end
end

Creator.AddSignal(textBox:GetPropertyChangedSignal("Text"), function() SearchBar2:Search(textBox.Text) end)
return SearchBar2
end

return SearchBar
end

function Modules.Window()
local createAuthor, isResizing, initialSize, initialInputPosition, onDoubleClick
local currentCamera = workspace.CurrentCamera
local acrylic = Modules.load("Acrylic")
local Creator = Modules.load("Creator")
local New = Creator.New
local Tween = Creator.Tween
local NewLabelComponent = Modules.load("LabelComponent").New
local NewButtonComponent = Modules.load("ButtonComponent").New
local NewScrollSlider = Modules.load("ScrollSlider").New
local Tag = Modules.load("Tag")
local configManager = Modules.load("ConfigManager")
return function(config)
local window = {
Title = config.Title or "UI Library",
Author = config.Author,
Icon = config.Icon,
IconSize = config.IconSize or 22,
IconThemed = config.IconThemed,
IconRadius = config.IconRadius or 0,
Folder = config.Folder,
Resizable = config.Resizable ~= false,
Background = config.Background,
BackgroundImageTransparency = config.BackgroundImageTransparency or 0,
ShadowTransparency = config.ShadowTransparency or 0.6,
User = config.User or {},
Footer = config.Footer or {},
Topbar = config.Topbar or { Height = 52, ButtonsType = "Default" },
Size = config.Size,
MinSize = config.MinSize or Vector2.new(560, 350),
MaxSize = config.MaxSize or Vector2.new(850, 560),
TopBarButtonIconSize = config.TopBarButtonIconSize,
ToggleKey = config.ToggleKey,
ElementsRadius = config.ElementsRadius,
Radius = config.Radius or 16,
Transparent = config.Transparent or false,
HideSearchBar = config.HideSearchBar ~= false,
ScrollBarEnabled = config.ScrollBarEnabled ~= false,
SideBarWidth = config.SideBarWidth or 200,
Acrylic = config.Acrylic or false,
NewElements = config.NewElements or false,
IgnoreAlerts = config.IgnoreAlerts or false,
HidePanelBackground = config.HidePanelBackground or false,
AutoScale = config.AutoScale ~= false,
OpenButton = config.OpenButton,
DragFrameSize = 160,
Position = UDim2.new(0.5, 0, 0.5, 0),
UICorner = 16,
UIPadding = 14,
UIElements = {},
CanDropdown = true,
Closed = false,
Parent = config.Parent,
Destroyed = false,
IsFullscreen = false,
CanResize = config.Resizable ~= false,
IsOpenButtonEnabled = true,
CurrentConfig = nil,
ConfigManager = nil,
AcrylicPaint = nil,
CurrentTab = nil,
TabModule = nil,
OnOpenCallback = nil,
OnCloseCallback = nil,
OnDestroyCallback = nil,
IsPC = false,
Gap = 5,
TopBarButtons = {},
AllElements = {},
CleanupItems = {},
ElementConfig = {},
PendingFlags = {},
IsToggleDragging = false,
}
window.UICorner = window.Radius
window.TopBarButtonIconSize = window.TopBarButtonIconSize or (window.Topbar.ButtonsType == "Mac" and 11 or 16)
window.ElementConfig = { UIPadding = (window.NewElements and 10 or 13), UICorner = window.ElementsRadius or (window.NewElements and 23 or 16) }
local size = window.Size or UDim2.new(0, 580, 0, 460)
window.Size =
UDim2.new(size.X.Scale, math.clamp(size.X.Offset, window.MinSize.X, window.MaxSize.X), size.Y.Scale, math.clamp(size.Y.Offset, window.MinSize.Y, window.MaxSize.Y))
if window.Topbar == {} then window.Topbar = { Height = 52, ButtonsType = "Default" } end
if not RunService:IsStudio() and window.Folder and writefile then
if not isfolder("WindUI/" .. window.Folder) then makefolder("WindUI/" .. window.Folder) end
if not isfolder("WindUI/" .. window.Folder .. "/assets") then makefolder("WindUI/" .. window.Folder .. "/assets") end
if not isfolder(window.Folder) then makefolder(window.Folder) end
if not isfolder(window.Folder .. "/assets") then makefolder(window.Folder .. "/assets") end
end
local uiCorner = New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) })
if window.Folder then window.ConfigManager = configManager:Init(window) end
if window.Acrylic then
local acrylicPaint = acrylic.AcrylicPaint({ UseAcrylic = window.Acrylic })
window.AcrylicPaint = acrylicPaint
end
local frame = New(
"Frame",
{ Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(1, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 99, Active = true },
{
New(
"ImageLabel",
{
Size = UDim2.new(0, 96, 0, 96),
BackgroundTransparency = 1,
Image = "rbxassetid://120997033468887",
Position = UDim2.new(0.5, -16, 0.5, -16),
AnchorPoint = Vector2.new(0.5, 0.5),
ImageTransparency = 1,
}
),
}
)
local expandIcon = Creator.Icon("expand")
local roundFrame = Creator.NewRoundFrame(
window.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1, ImageColor3 = Color3.new(0, 0, 0), ZIndex = 98, Active = false },
{
New(
"ImageLabel",
{
Size = UDim2.new(0, 70, 0, 70),
Image = expandIcon and expandIcon[1],
ImageRectOffset = expandIcon and expandIcon[2] and expandIcon[2].ImageRectPosition,
ImageRectSize = expandIcon and expandIcon[2] and expandIcon[2].ImageRectSize,
BackgroundTransparency = 1,
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
ImageTransparency = 1,
}
),
}
)
local roundFrame2 = Creator.NewRoundFrame(
window.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 1, ImageColor3 = Color3.new(0, 0, 0), ZIndex = 999, Active = false }
)
window.UIElements.SideBar = New(
"ScrollingFrame",
{
Size = UDim2.new(1, window.ScrollBarEnabled and -3 - (window.UIPadding / 2) or 0, 1, not window.HideSearchBar and -45 or 0),
Position = UDim2.new(0, 0, 1, 0),
AnchorPoint = Vector2.new(0, 1),
BackgroundTransparency = 1,
ScrollBarThickness = 0,
ElasticBehavior = "Never",
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = "Y",
ScrollingDirection = "Y",
ClipsDescendants = true,
VerticalScrollBarPosition = "Left",
},
{
New(
"Frame",
{ BackgroundTransparency = 1, AutomaticSize = "Y", Size = UDim2.new(1, 0, 0, 0), Name = "Frame" },
{ New("UIPadding", { PaddingBottom = UDim.new(0, window.UIPadding / 2) }), New(
"UIListLayout",
{ SortOrder = "LayoutOrder", Padding = UDim.new(0, window.Gap) }
) }
),
New(
"UIPadding",
{ PaddingLeft = UDim.new(0, window.UIPadding / 2), PaddingRight = UDim.new(0, window.UIPadding / 2), PaddingBottom = UDim.new(0, window.UIPadding / 2) }
),
}
)
window.UIElements.SideBarContainer = New(
"Frame",
{
Size = UDim2.new(0, window.SideBarWidth, 1, window.User.Enabled and -window.Topbar.Height - 42 - (window.UIPadding * 2) or -window.Topbar.Height),
Position = UDim2.new(0, 0, 0, window.Topbar.Height),
BackgroundTransparency = 1,
Visible = true,
},
{
New(
"Frame",
{
Name = "Content",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, not window.HideSearchBar and -45 - window.UIPadding or -window.UIPadding / 2),
Position = UDim2.new(0, 0, 1, -window.UIPadding / 2),
AnchorPoint = Vector2.new(0, 1),
}
),
window.UIElements.SideBar,
}
)
if window.ScrollBarEnabled then NewScrollSlider(window.UIElements.SideBar, window.UIElements.SideBarContainer.Content, window, 2, config.WindUI) end
window.UIElements.MainBar = New(
"Frame",
{
Size = UDim2.new(1, -window.UIElements.SideBarContainer.AbsoluteSize.X, 1, -window.Topbar.Height),
Position = UDim2.new(1, 0, 1, 0),
AnchorPoint = Vector2.new(1, 1),
BackgroundTransparency = 1,
},
{
Creator.NewRoundFrame(
window.UICorner - (window.UIPadding / 2),
"Squircle",
{
Size = UDim2.new(1, 0, 1, 0),
ThemeTag = { ImageColor3 = "PanelBackground", ImageTransparency = "PanelBackgroundTransparency" },
ZIndex = 3,
Name = "Background",
Visible = not window.HidePanelBackground,
}
),
New(
"UIPadding",
{ PaddingLeft = UDim.new(0, window.UIPadding / 2), PaddingRight = UDim.new(0, window.UIPadding / 2), PaddingBottom = UDim.new(0, window.UIPadding / 2) }
),
}
)
local blurFrame = New(
"ImageLabel",
{
Image = "rbxassetid://8992230677",
ThemeTag = { ImageColor3 = "WindowShadow" },
ImageTransparency = 1,
Size = UDim2.new(1, 100, 1, 100),
Position = UDim2.new(0, -50, 0, -50),
ScaleType = "Slice",
SliceCenter = Rect.new(99, 99, 99, 99),
BackgroundTransparency = 1,
ZIndex = -999999999999999,
Name = "Blur",
}
)
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
window.IsPC = false
elseif UserInputService.KeyboardEnabled then
window.IsPC = true
else
window.IsPC = nil
end
local textButton
if window.User then
local function GetUserThumb()
local userThumbnailAsync =
Players:GetUserThumbnailAsync(window.User.Anonymous and 1 or Players.LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
return userThumbnailAsync
end

textButton = New(
"TextButton",
{
Size = UDim2.new(0, window.UIElements.SideBarContainer.AbsoluteSize.X - (window.UIPadding / 2), 0, 42 + window.UIPadding),
Position = UDim2.new(0, window.UIPadding / 2, 1, -(window.UIPadding / 2)),
AnchorPoint = Vector2.new(0, 1),
BackgroundTransparency = 1,
Visible = window.User.Enabled or false,
},
{
Creator.NewRoundFrame(
window.UICorner - (window.UIPadding / 2),
"SquircleOutline",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "Text" }, ImageTransparency = 1, Name = "Outline" },
{
New(
"UIGradient",
{
Rotation = 78,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.0, 0.1),
NumberSequenceKeypoint.new(0.5, 1),
NumberSequenceKeypoint.new(1.0, 0.1),
}),
}
),
}
),
Creator.NewRoundFrame(
window.UICorner - (window.UIPadding / 2),
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), ThemeTag = { ImageColor3 = "Text" }, ImageTransparency = 1, Name = "UserIcon" },
{
New(
"ImageLabel",
{
Image = GetUserThumb(),
BackgroundTransparency = 1,
Size = UDim2.new(0, 42, 0, 42),
ThemeTag = { BackgroundColor3 = "Text" },
BackgroundTransparency = 0.93,
},
{ New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
),
New(
"Frame",
{ AutomaticSize = "XY", BackgroundTransparency = 1 },
{
New(
"TextLabel",
{
Text = window.User.Anonymous and "Anonymous" or Players.LocalPlayer.DisplayName,
TextSize = 17,
ThemeTag = { TextColor3 = "Text" },
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
AutomaticSize = "Y",
BackgroundTransparency = 1,
Size = UDim2.new(1, -27, 0, 0),
TextTruncate = "AtEnd",
TextXAlignment = "Left",
Name = "DisplayName",
}
),
New(
"TextLabel",
{
Text = window.User.Anonymous and "anonymous" or Players.LocalPlayer.Name,
TextSize = 15,
TextTransparency = 0.6,
ThemeTag = { TextColor3 = "Text" },
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
AutomaticSize = "Y",
BackgroundTransparency = 1,
Size = UDim2.new(1, -27, 0, 0),
TextTruncate = "AtEnd",
TextXAlignment = "Left",
Name = "UserName",
}
),
New("UIListLayout", { Padding = UDim.new(0, 4), HorizontalAlignment = "Left" }),
}
),
New("UIListLayout", { Padding = UDim.new(0, window.UIPadding), FillDirection = "Horizontal", VerticalAlignment = "Center" }),
New("UIPadding", { PaddingLeft = UDim.new(0, window.UIPadding / 2), PaddingRight = UDim.new(0, window.UIPadding / 2) }),
}
),
}
)
function window.User.Enable(self)
window.User.Enabled = true
Tween(
window.UIElements.SideBarContainer,
0.25,
{ Size = UDim2.new(0, window.SideBarWidth, 1, -window.Topbar.Height - 42 - (window.UIPadding * 2)) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
textButton.Visible = true
end

function window.User.Disable(self)
window.User.Enabled = false
Tween(
window.UIElements.SideBarContainer,
0.25,
{ Size = UDim2.new(0, window.SideBarWidth, 1, -window.Topbar.Height) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
textButton.Visible = false
end

function window.User.SetAnonymous(self, anonymous)
if anonymous ~= false then anonymous = true end
window.User.Anonymous = anonymous
textButton.UserIcon.ImageLabel.Image = GetUserThumb()
textButton.UserIcon.Frame.DisplayName.Text = anonymous and "Anonymous" or Players.LocalPlayer.DisplayName
textButton.UserIcon.Frame.UserName.Text = anonymous and "anonymous" or Players.LocalPlayer.Name
end

if window.User.Enabled then
window.User:Enable()
else
window.User:Disable()
end
if window.User.Callback then
Creator.AddSignal(textButton.MouseButton1Click, function() window.User.Callback() end)
Creator.AddSignal(textButton.MouseEnter, function()
Tween(textButton.UserIcon, 0.04, { ImageTransparency = 0.95 }):Play()
Tween(textButton.Outline, 0.04, { ImageTransparency = 0.85 }):Play()
end)

Creator.AddSignal(textButton.InputEnded, function()
Tween(textButton.UserIcon, 0.04, { ImageTransparency = 1 }):Play()
Tween(textButton.Outline, 0.04, { ImageTransparency = 1 }):Play()
end)
end
end
local backgroundVideo
local backgroundImage
local isVideo = false
local videoFrame
local matched = typeof(window.Background) == "string" and string.match(window.Background, "^video:(.+)") or nil
local matched2 = typeof(window.Background) == "string" and not matched and string.match(window.Background, "^https?://.+") or nil
local matched3 = typeof(window.Background) == "string" and not matched and string.match(window.Background, "^rbxassetid://%d+") or nil
local function GetImageExtension(url)
if not url or typeof(url) ~= "string" then return ".png" end
local matched4 = url:match("^([^?#]+)") or url
local matched5 = matched4:match("%.(%w+)$")
if matched5 then
matched5 = matched5:lower()
if matched5 == "jpg" or matched5 == "jpeg" or matched5 == "png" or matched5 == "webp" then return "." .. matched5 end
end
return ".png"
end

if typeof(window.Background) == "string" and matched then
isVideo = true
if string.find(matched, "http") then
local filePath = (window.Folder or "Temp") .. "/assets/." .. Creator.SanitizeFilename(matched) .. ".webm"
if not isfile(filePath) then
local success, success2 = pcall(function()
local response = game.HttpGet and game:HttpGet(matched)
or Creator.Request({ Url = matched, Method = "GET", Headers = { ["User-Agent"] = "Roblox/Exploit" } }).Body
writefile(filePath, response)
end)

if not success then warn("[ WindUI.Window.Background ] Failed to download video: " .. tostring(success2)) end
end
local success, success2 = pcall(function() return getcustomasset(filePath) end)
if not success then warn("[ WindUI.Window.Background ] Failed to load custom asset: " .. tostring(success2)) end
warn("[ WindUI.Window.Background ] VideoFrame may not work with custom video")
matched = success2
end
videoFrame = New(
"VideoFrame",
{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Video = matched, Looped = true, Volume = 0 },
{ New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) }) }
)
videoFrame:Play()
elseif matched2 then
local filePath = (window.Folder or "Temp") .. "/assets/." .. Creator.SanitizeFilename(matched2) .. GetImageExtension(matched2)
if isfile and not isfile(filePath) then
local success, success2 = pcall(function()
local response = game.HttpGet and game:HttpGet(matched2)
or Creator.Request({ Url = matched2, Method = "GET", Headers = { ["User-Agent"] = "Roblox/Exploit" } }).Body
writefile(filePath, response)
end)

if not success then warn("[ Window.Background ] Failed to download image: " .. tostring(success2)) end
end
local success, success2 = pcall(function() return getcustomasset(filePath) end)
if not success then warn("[ Window.Background ] Failed to load custom asset: " .. tostring(success2)) end
videoFrame = New(
"ImageLabel",
{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Image = success2, ImageTransparency = 0, ScaleType = "Crop" },
{ New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) }) }
)
elseif matched3 then
videoFrame = New(
"ImageLabel",
{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Image = matched3, ImageTransparency = 0, ScaleType = "Crop" },
{ New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) }) }
)
elseif window.Background then
videoFrame = New(
"ImageLabel",
{
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
Image = typeof(window.Background) == "string" and window.Background or "",
ImageTransparency = 1,
ScaleType = "Crop",
},
{ New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) }) }
)
end
local roundFrame3 = Creator.NewRoundFrame(
99,
"Squircle",
{ ImageTransparency = 0.8, ImageColor3 = Color3.new(1, 1, 1), Size = UDim2.new(0, 0, 0, 4), Position = UDim2.new(0.5, 0, 1, 4), AnchorPoint = Vector2.new(0.5, 0) },
{
New(
"TextButton",
{
Size = UDim2.new(1, 12, 1, 12),
BackgroundTransparency = 1,
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
Active = true,
ZIndex = 99,
Name = "Frame",
}
),
}
)
function createAuthor(text)
return New(
"TextLabel",
{
Text = text,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
BackgroundTransparency = 1,
TextTransparency = 0.35,
AutomaticSize = "XY",
Parent = window.UIElements.Main and window.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment = "Left",
TextSize = 13,
LayoutOrder = 2,
ThemeTag = { TextColor3 = "WindowTopbarAuthor" },
Name = "Author",
}
)
end

local authorLabel
local iconImage
if window.Author then authorLabel = createAuthor(window.Author) end
local titleFrame = New(
"TextLabel",
{
Text = window.Title,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
BackgroundTransparency = 1,
AutomaticSize = "XY",
Name = "Title",
TextXAlignment = "Left",
TextSize = 16,
ThemeTag = { TextColor3 = "WindowTopbarTitle" },
}
)
window.UIElements.Main = New(
"Frame",
{
Size = UDim2.new(window.Size.X.Scale, window.Size.X.Offset, 0, 0),
Position = window.Position,
BackgroundTransparency = 1,
Parent = config.Parent,
AnchorPoint = Vector2.new(0.5, 0.5),
Active = true,
},
{
config.WindUI.UIScaleObj,
window.AcrylicPaint and window.AcrylicPaint.Frame or nil,
blurFrame,
Creator.NewRoundFrame(
window.UICorner,
"Squircle",
{
ImageTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Name = "Background",
ThemeTag = { ImageColor3 = "WindowBackground" },
},
{ videoFrame, roundFrame3, frame }
),
uiCorner,
roundFrame,
roundFrame2,
New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Name = "Main", Visible = false, ZIndex = 97 },
{
New("UICorner", { CornerRadius = UDim.new(0, window.UICorner) }),
window.UIElements.SideBarContainer,
window.UIElements.MainBar,
textButton,
backgroundImage,
New(
"Frame",
{ Size = UDim2.new(1, 0, 0, window.Topbar.Height), BackgroundTransparency = 1, BackgroundColor3 = Color3.fromRGB(50, 50, 50), Name = "Topbar" },
{
backgroundVideo,
New(
"Frame",
{ AutomaticSize = "X", Size = UDim2.new(0, 0, 1, 0), BackgroundTransparency = 1, Name = "Left" },
{
New(
"UIListLayout",
{ Padding = UDim.new(0, window.UIPadding + 4), SortOrder = "LayoutOrder", FillDirection = "Horizontal", VerticalAlignment = "Center" }
),
New(
"Frame",
{ AutomaticSize = "XY", BackgroundTransparency = 1, Name = "Title", Size = UDim2.new(0, 0, 1, 0), LayoutOrder = 2 },
{
New(
"UIListLayout",
{ Padding = UDim.new(0, 0), SortOrder = "LayoutOrder", FillDirection = "Vertical", VerticalAlignment = "Center" }
),
titleFrame,
authorLabel,
}
),
New("UIPadding", { PaddingLeft = UDim.new(0, 4) }),
}
),
New(
"CanvasGroup",
{
Size = UDim2.new(0, 0, 1, 0),
BackgroundTransparency = 1,
Name = "Center",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
AutomaticSize = "Y",
Visible = false,
},
{
New(
"ScrollingFrame",
{
Name = "Holder",
BackgroundTransparency = 1,
AutomaticSize = "Y",
ScrollBarThickness = 0,
ScrollingDirection = "X",
AutomaticCanvasSize = "X",
CanvasSize = UDim2.new(0, 0, 0, 0),
Size = UDim2.new(1, 0, 1, 0),
},
{
New(
"UIListLayout",
{
FillDirection = "Horizontal",
VerticalAlignment = "Center",
HorizontalAlignment = "Left",
Padding = UDim.new(0, window.UIPadding / 2),
}
),
}
),
}
),
New(
"Frame",
{
AutomaticSize = "XY",
BackgroundTransparency = 1,
Position = UDim2.new(window.Topbar.ButtonsType == "Default" and 1 or 0, 0, 0.5, 0),
AnchorPoint = Vector2.new(window.Topbar.ButtonsType == "Default" and 1 or 0, 0.5),
Name = "Right",
},
{
New(
"UIListLayout",
{ Padding = UDim.new(0, window.Topbar.ButtonsType == "Default" and 9 or 0), FillDirection = "Horizontal", SortOrder = "LayoutOrder" }
),
}
),
New(
"UIPadding",
{
PaddingTop = UDim.new(0, window.UIPadding),
PaddingLeft = UDim.new(0, window.Topbar.ButtonsType == "Default" and window.UIPadding or window.UIPadding - 2),
PaddingRight = UDim.new(0, 8),
PaddingBottom = UDim.new(0, window.UIPadding),
}
),
}
),
}
),
}
)
Creator.AddSignal(window.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal("AbsoluteSize"), function()
local absoluteSizeX = 0
local absoluteContentSizeX = window.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X / config.WindUI.UIScale
absoluteSizeX = window.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X / config.WindUI.UIScale
if window.Topbar.ButtonsType ~= "Default" then absoluteSizeX = absoluteSizeX + absoluteContentSizeX + window.UIPadding - 4 end
window.UIElements.Main.Main.Topbar.Center.Position = UDim2.new(0, absoluteSizeX + (window.UIPadding / config.WindUI.UIScale), 0.5, 0)
window.UIElements.Main.Main.Topbar.Center.Size = UDim2.new(
1,
-absoluteSizeX - (window.UIPadding / config.WindUI.UIScale) - (window.Topbar.ButtonsType == "Default" and absoluteContentSizeX + window.UIPadding or 0),
1,
0
)
end)

if window.Topbar.ButtonsType ~= "Default" then
Creator.AddSignal(
window.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal("AbsoluteSize"),
function()
window.UIElements.Main.Main.Topbar.Left.Position =
UDim2.new(0, (window.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X / config.WindUI.UIScale) + window.UIPadding - 4, 0, 0)
end
)
end
function window.CreateTopbarButton(self, name, name2, callback, layoutOrder, iconThemed, buttonColor, iconSize)
local iconImage2 = Creator.Image(
name2,
name2,
0,
window.Folder,
"WindowTopbarIcon",
window.Topbar.ButtonsType == "Default" and true or false,
iconThemed,
"WindowTopbarButtonIcon"
)
iconImage2.Size = window.Topbar.ButtonsType == "Default" and UDim2.new(0, iconSize or window.TopBarButtonIconSize, 0, iconSize or window.TopBarButtonIconSize)
or UDim2.new(0, 0, 0, 0)
iconImage2.AnchorPoint = Vector2.new(0.5, 0.5)
iconImage2.Position = UDim2.new(0.5, 0, 0.5, 0)
iconImage2.ImageLabel.ImageTransparency = window.Topbar.ButtonsType == "Default" and 0 or 1
if window.Topbar.ButtonsType ~= "Default" then iconImage2.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(buttonColor) end
local roundFrame4 = Creator.NewRoundFrame(
window.Topbar.ButtonsType == "Default" and window.UICorner - (window.UIPadding / 2) or 999,
"Squircle",
{
Size = window.Topbar.ButtonsType == "Default" and UDim2.new(0, window.Topbar.Height - 16, 0, window.Topbar.Height - 16) or UDim2.new(0, 14, 0, 14),
LayoutOrder = layoutOrder or 999,
ZIndex = 9999,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
ImageColor3 = window.Topbar.ButtonsType ~= "Default" and (buttonColor or Color3.fromHex("#ff3030")) or nil,
ThemeTag = window.Topbar.ButtonsType == "Default" and { ImageColor3 = "Text" } or nil,
ImageTransparency = window.Topbar.ButtonsType == "Default" and 1 or 0,
},
{ iconImage2, New("UIScale", { Scale = 1 }) },
true
)
local frame2 = New(
"Frame",
{
Size = window.Topbar.ButtonsType ~= "Default" and UDim2.new(0, 24, 0, 24) or UDim2.new(0, window.Topbar.Height - 16, 0, window.Topbar.Height - 16),
BackgroundTransparency = 1,
Parent = window.UIElements.Main.Main.Topbar.Right,
LayoutOrder = layoutOrder or 999,
},
{ roundFrame4 }
)
window.TopBarButtons[100 - layoutOrder] = { Name = name, Object = frame2 }
Creator.AddSignal(roundFrame4.MouseButton1Click, function()
if callback then callback() end
end)

Creator.AddSignal(roundFrame4.MouseEnter, function()
if window.Topbar.ButtonsType == "Default" then
Tween(roundFrame4, 0.15, { ImageTransparency = 0.93 }):Play()
else
Tween(iconImage2.ImageLabel, 0.1, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(
iconImage2,
0.1,
{ Size = UDim2.new(0, iconSize or window.TopBarButtonIconSize, 0, iconSize or window.TopBarButtonIconSize) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

Creator.AddSignal(
roundFrame4.MouseButton1Down,
function() Tween(roundFrame4.UIScale, 0.2, { Scale = 0.9 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play() end
)
Creator.AddSignal(roundFrame4.MouseLeave, function()
if window.Topbar.ButtonsType == "Default" then
Tween(roundFrame4, 0.1, { ImageTransparency = 1 }):Play()
else
Tween(iconImage2.ImageLabel, 0.1, { ImageTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(iconImage2, 0.1, { Size = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end)

Creator.AddSignal(roundFrame4.InputEnded, function() Tween(roundFrame4.UIScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut):Play() end)
return roundFrame4
end

function window.Topbar.Button(
self,
config2: { Name: string, Icon: string, Callback: any, LayoutOrder: number, IconThemed: boolean, Color: Color3, IconSize: number }
)
return window:CreateTopbarButton(config2.Name, config2.Icon, config2.Callback, config2.LayoutOrder or 0, config2.IconThemed, config2.Color, config2.IconSize)
end

Creator.NewRoundFrame(
window.UICorner,
"SquircleOutline",
{ Name = "Border", Size = UDim2.new(1, 0, 1, 0), ImageTransparency = 0.88, ThemeTag = { ImageColor3 = "Outline" }, Parent = window.UIElements.Main.Main }
)
local dragController = Creator.Drag(window.UIElements.Main, { window.UIElements.Main.Main.Topbar, roundFrame3.Frame }, function(dragging, input, finalPosition)
if not window.Closed then
if dragging and input == roundFrame3.Frame then
Tween(roundFrame3, 0.1, { ImageTransparency = 0.35 }):Play()
else
Tween(roundFrame3, 0.2, { ImageTransparency = 0.8 }):Play()
end
window.Position = finalPosition or window.UIElements.Main.Position
window.Dragging = dragging
end
end, function() return nil, UDim.new(0, window.UICorner) end)

if not isVideo and window.Background and typeof(window.Background) == "table" then
local uiGradient = New("UIGradient")
for key, value in next, window.Background do
uiGradient[key] = value
end
window.UIElements.BackgroundGradient = Creator.NewRoundFrame(
window.UICorner,
"Squircle",
{ Size = UDim2.new(1, 0, 1, 0), Parent = window.UIElements.Main.Background, ImageTransparency = window.Transparent and config.WindUI.TransparencyValue or 0 },
{ uiGradient }
)
end
window.OpenButtonMain = Modules.load("OpenButton").New(window)
task.spawn(function()
if window.Icon then
local frame2 = New("Frame", { Size = UDim2.new(0, 22, 0, 22), BackgroundTransparency = 1, Parent = window.UIElements.Main.Main.Topbar.Left })
iconImage = Creator.Image(window.Icon, window.Title, window.IconRadius, window.Folder, "Window", true, window.IconThemed, "WindowTopbarIcon")
iconImage.Parent = frame2
iconImage.Size = UDim2.new(0, window.IconSize, 0, window.IconSize)
iconImage.Position = UDim2.new(0.5, 0, 0.5, 0)
iconImage.AnchorPoint = Vector2.new(0.5, 0.5)
window.OpenButtonMain:SetIcon(window.Icon)
else
window.OpenButtonMain:SetIcon(window.Icon)
end
end)

function window.SetToggleKey(self, toggleKey) window.ToggleKey = toggleKey end

function window.SetTitle(self, title)
window.Title = title
titleFrame.Text = title
end

function window.SetAuthor(self, author)
window.Author = author
if not authorLabel then authorLabel = createAuthor(window.Author) end
authorLabel.Text = author
end

function window.SetSize(self, size2)
if typeof(size2) == "UDim2" then
window.Size = size2
Tween(window.UIElements.Main, 0.08, { Size = size2 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end

function window.SetBackgroundImage(self, image) window.UIElements.Main.Background.ImageLabel.Image = image end

function window.SetBackgroundImageTransparency(self, backgroundImageTransparency)
if videoFrame and videoFrame:IsA("ImageLabel") then videoFrame.ImageTransparency = math.floor(backgroundImageTransparency * 10 + 0.5) / 10 end
window.BackgroundImageTransparency = math.floor(backgroundImageTransparency * 10 + 0.5) / 10
end

function window.SetBackgroundTransparency(self, backgroundTransparency)
local roundedValue = math.floor(tonumber(backgroundTransparency) * 10 + 0.5) / 10
config.WindUI.TransparencyValue = roundedValue
window:ToggleTransparency(roundedValue > 0)
end

local previousPosition
local size2
Creator.Icon("minimize")
Creator.Icon("maximize")
window:CreateTopbarButton(
"Fullscreen",
window.Topbar.ButtonsType == "Mac" and "rbxassetid://127426072704909" or "maximize",
function() window:ToggleFullscreen() end,
(window.Topbar.ButtonsType == "Default" and 998 or 999),
true,
Color3.fromHex("#60C762"),
window.Topbar.ButtonsType == "Mac" and 9 or nil
)
local function SetSize(newSize)
Tween(
window.UIElements.Main,
0.45,
{
Size = not window.IsFullscreen and size2 or UDim2.new(
0,
(config.WindUI.ScreenGui.AbsoluteSize.X - 20) / config.WindUI.UIScale,
0,
(config.WindUI.ScreenGui.AbsoluteSize.Y - 20 - 52) / config.WindUI.UIScale
),
},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
Tween(
window.UIElements.Main,
0.45,
{ Position = not window.IsFullscreen and previousPosition or UDim2.new(0.5, 0, 0.5, 26) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end

function window.ToggleFullscreen(self)
local isFullscreen = window.IsFullscreen
dragController:Set(isFullscreen)
if not isFullscreen then
previousPosition = window.UIElements.Main.Position
size2 = window.UIElements.Main.Size
window.CanResize = false
else
if window.Resizable then window.CanResize = true end
end
window.IsFullscreen = not isFullscreen
SetSize(true)
end

Creator.AddSignal(config.WindUI.ScreenGui:GetPropertyChangedSignal("AbsoluteSize"), function()
if window.IsFullscreen then SetSize() end
end)

window:CreateTopbarButton("Minimize", "minus", function()
if window.Close then window:Close() end
end, (window.Topbar.ButtonsType == "Default" and 997 or 998), nil, Color3.fromHex("#F4C948"))

function window.OnOpen(self, onOpenCallback) window.OnOpenCallback = onOpenCallback end

function window.OnClose(self, onCloseCallback) window.OnCloseCallback = onCloseCallback end

function window.OnDestroy(self, onDestroyCallback) window.OnDestroyCallback = onDestroyCallback end

if config.WindUI.UseAcrylic then window.AcrylicPaint.AddParent(window.UIElements.Main) end
function window.SetIconSize(self, iconSize)
local size3
if typeof(iconSize) == "number" then
size3 = UDim2.new(0, iconSize, 0, iconSize)
window.IconSize = iconSize
elseif typeof(iconSize) == "UDim2" then
size3 = iconSize
window.IconSize = iconSize.X.Offset
end
if iconImage then iconImage.Size = size3 end
end

function window.Open(self)
if window.Destroyed then return end
task.spawn(function()
if window.OnOpenCallback then task.spawn(function() Creator.SafeCallback(window.OnOpenCallback) end) end
task.wait(0.06)
window.Closed = false
local smallSize = UDim2.new(window.Size.X.Scale, window.Size.X.Offset * 0.92, window.Size.Y.Scale, window.Size.Y.Offset * 0.92)
window.UIElements.Main.Size = smallSize
Tween(window.UIElements.Main, 0.45, { Size = window.Size }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
if window.UIElements.BackgroundGradient then
Tween(window.UIElements.BackgroundGradient, 0.2, { ImageTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
window.UIElements.Main.Background.ImageTransparency = 1
Tween(
window.UIElements.Main.Background,
0.4,
{ ImageTransparency = window.Transparent and config.WindUI.TransparencyValue or 0 },
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
if videoFrame then
if videoFrame:IsA("VideoFrame") then
videoFrame.Visible = true
else
Tween(videoFrame, 0.2, { ImageTransparency = window.BackgroundImageTransparency }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end
if window.OpenButtonMain and window.IsOpenButtonEnabled then window.OpenButtonMain:Visible(false) end
Tween(blurFrame, 0.25, { ImageTransparency = window.ShadowTransparency }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(roundFrame3, 0.45, { Size = UDim2.new(0, window.DragFrameSize, 0, 4), ImageTransparency = 0.8 }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out):Play()
dragController:Set(true)
if window.Resizable then
Tween(frame.ImageLabel, 0.45, { ImageTransparency = 0.8 }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out):Play()
window.CanResize = true
end
window.CanDropdown = true
window.UIElements.Main.Visible = true
window.UIElements.Main:WaitForChild("Main").Visible = true
config.WindUI:ToggleAcrylic(true)
end)
end

function window.Close(self)
if window.Destroyed then return end
local WindowObject = {}
if window.OnCloseCallback then task.spawn(function() Creator.SafeCallback(window.OnCloseCallback) end) end
config.WindUI:ToggleAcrylic(false)
if window.UIElements.Main and window.UIElements.Main:WaitForChild("Main") then window.UIElements.Main.Main.Visible = false end
window.CanDropdown = false
window.Closed = true
Tween(
window.UIElements.Main,
0.25,
{ Size = UDim2.new(window.Size.X.Scale, window.Size.X.Offset * 0.92, window.Size.Y.Scale, window.Size.Y.Offset * 0.92) },
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
if window.UIElements.BackgroundGradient then
Tween(window.UIElements.BackgroundGradient, 0.2, { ImageTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut):Play()
end
Tween(window.UIElements.Main.Background, 0.3, { ImageTransparency = 1 }, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut):Play()
if videoFrame then
if videoFrame:IsA("VideoFrame") then
videoFrame.Visible = false
else
Tween(videoFrame, 0.3, { ImageTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end
Tween(blurFrame, 0.25, { ImageTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
Tween(roundFrame3, 0.3, { Size = UDim2.new(0, 0, 0, 4), ImageTransparency = 1 }, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut):Play()
Tween(frame.ImageLabel, 0.3, { ImageTransparency = 1 }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out):Play()
dragController:Set(false)
window.CanResize = false
task.spawn(function()
task.wait(0.25)
if not window.Closed then return end
window.UIElements.Main.Visible = false
if window.OpenButtonMain and not window.Destroyed and not window.IsPC and window.IsOpenButtonEnabled then window.OpenButtonMain:Visible(true) end
end)

function WindowObject.Destroy(self2)
if window.Destroyed then return end
window.Destroyed = true
local runningThreads = {}
for thread in next, Creator.Threads do
table.insert(runningThreads, thread)
end
task.spawn(function()
for _, element in next, table.clone(window.AllElements) do
task.spawn(function()
local isToggleOn = element.__type == "Toggle" and element.Value
local isSliderChanged = element.__type == "Slider" and element.InitialValue ~= nil and element.Value.Default ~= element.InitialValue
if not isToggleOn and not isSliderChanged then return end
if element.Locked then element:Unlock() end
if isToggleOn then
element:Set(false)
else
element:Set(element.InitialValue)
end
end)
end
if window.OnDestroyCallback then task.spawn(function() Creator.SafeCallback(window.OnDestroyCallback) end) end
for _, item in next, window.CleanupItems do
pcall(window.RunCleanup, item)
end
if window.AcrylicPaint and window.AcrylicPaint.Model then window.AcrylicPaint.Model:Destroy() end
task.wait(0.4)
for _, thread in next, runningThreads do
if coroutine.status(thread) == "suspended" then pcall(task.cancel, thread) end
end
table.clear(Creator.Threads)
Creator.DisconnectAll()
if Creator.AcrylicFolder then Creator.AcrylicFolder:Destroy() end
if Creator.SafeArea then
Creator.SafeArea:Destroy()
Creator.SafeArea = nil
end
config.WindUI.ScreenGui:Destroy()
config.WindUI.NotificationGui:Destroy()
config.WindUI.DropdownGui:Destroy()
config.WindUI.TooltipGui:Destroy()
for _, element in next, window.AllElements do
element.Callback = function() end
end
window.OnOpenCallback = nil
window.OnCloseCallback = nil
window.OnDestroyCallback = nil
table.clear(window.AllElements)
table.clear(window.CleanupItems)
end)
end

return WindowObject
end

function window.RunCleanup(item)
local itemType = typeof(item)
if itemType == "thread" then
task.cancel(item)
elseif itemType == "RBXScriptConnection" then
item:Disconnect()
elseif itemType == "Instance" then
item:Destroy()
elseif itemType == "function" then
task.spawn(Creator.SafeCallback, item)
end
end

function window.AddCleanup(self, item)
if window.Destroyed then
pcall(window.RunCleanup, item)
else
table.insert(window.CleanupItems, item)
end
return item
end

function window.Destroy(self)
if window.Destroyed then return end
local closing = window:Close()
if closing then closing:Destroy() end
end

function window.Toggle(self)
if window.Closed then
window:Open()
else
window:Close()
end
end

function window.ToggleTransparency(self, transparent)
window.Transparent = transparent
config.WindUI.Transparent = transparent
window.UIElements.Main.Background.ImageTransparency = transparent and config.WindUI.TransparencyValue or 0
end

function window.LockAll(self)
for _, element in next, window.AllElements do
if element.Lock then element:Lock() end
end
end

function window.UnlockAll(self)
for _, element in next, window.AllElements do
if element.Unlock then element:Unlock() end
end
end

function window.GetLocked(self)
local windowData = {}
for _, element in next, window.AllElements do
if element.Locked then table.insert(windowData, element) end
end
return windowData
end

function window.GetUnlocked(self)
local windowData = {}
for _, element in next, window.AllElements do
if element.Locked == false then table.insert(windowData, element) end
end
return windowData
end

function window.GetUIScale(self, self2) return config.WindUI.UIScale end

function window.SetUIScale(self, uiScale)
config.WindUI.UIScale = uiScale
Tween(config.WindUI.UIScaleObj, 0.2, { Scale = uiScale }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
return window
end

function window.SetToTheCenter(self)
Tween(window.UIElements.Main, 0.45, { Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
return window
end

function window.SetCurrentConfig(self, currentConfig) window.CurrentConfig = currentConfig end

local lastAutoScale
local function ApplyAutoScale()
local margin = 40
local viewportSize = currentCamera.ViewportSize
local vector = Vector2.new(window.Size.X.Offset, window.Size.Y.Offset)
if not window.IsFullscreen and window.AutoScale then
local viewportSizeX = viewportSize.X - (margin * 2)
local viewportSizeY = viewportSize.Y - (margin * 2)
local viewportSizeX2 = viewportSizeX / vector.X
local viewportSizeY2 = viewportSizeY / vector.Y
local minValue = math.min(viewportSizeX2, viewportSizeY2)
local minScale = 0.3
local maxScale = 1.0
local clampValue = math.clamp(minValue, minScale, maxScale)
local uiScale = window:GetUIScale() or 1
local epsilon = 0.05
if math.abs(clampValue - uiScale) > epsilon and (not lastAutoScale or math.abs(uiScale - lastAutoScale) <= epsilon) then
window:SetUIScale(clampValue)
lastAutoScale = clampValue
end
lastAutoScale = lastAutoScale or uiScale
end
end

ApplyAutoScale()
local activeCamera = safeCloneref(game:GetService("Workspace")).CurrentCamera
Creator.AddSignal(activeCamera:GetPropertyChangedSignal("ViewportSize"), ApplyAutoScale)
if window.OpenButtonMain and window.OpenButtonMain.Button then
Creator.AddSignal(window.OpenButtonMain.Button.TextButton.MouseButton1Click, function()
if Creator.IsGhostDragging then return end
window:Open()
end)
end
Creator.AddSignal(UserInputService.InputBegan, function(input, input2)
if input2 then return end
if window.ToggleKey then
if input.KeyCode == window.ToggleKey then window:Toggle() end
end
end)

task.spawn(function() window:Open() end)
function window.EditOpenButton(self, openButtonConfig) return window.OpenButtonMain:Edit(openButtonConfig) end

if window.OpenButton and typeof(window.OpenButton) == "table" then window:EditOpenButton(window.OpenButton) end
local tabManager = Modules.load("TabManager")
local SidebarSection = Modules.load("SidebarSection")
local tabManager2 = tabManager.Init(window, config.WindUI, config.WindUI.TooltipGui)
tabManager2:OnChange(function(currentTab) window.CurrentTab = currentTab end)
window.TabModule = tabManager2
function window.Tab(self, tabConfig)
tabConfig.Parent = window.UIElements.SideBar.Frame
return tabManager2.New(tabConfig, config.WindUI.UIScale)
end

function window.SelectTab(self, tabIndex) tabManager2:SelectTab(tabIndex) end

function window.Section(self, properties) return SidebarSection.New(properties, window.UIElements.SideBar.Frame, window.Folder, config.WindUI.UIScale, window) end

function window.IsResizable(self, resizable)
window.Resizable = resizable
window.CanResize = resizable
end

function window.SetPanelBackground(self, hidePanelBackground)
if typeof(hidePanelBackground) == "boolean" then
window.HidePanelBackground = hidePanelBackground
window.UIElements.MainBar.Background.Visible = hidePanelBackground
if tabManager2 then
for _, container in next, tabManager2.Containers do
container.ScrollingFrame.UIPadding.PaddingTop = UDim.new(0, window.HidePanelBackground and 20 or 10)
container.ScrollingFrame.UIPadding.PaddingLeft = UDim.new(0, window.HidePanelBackground and 20 or 10)
container.ScrollingFrame.UIPadding.PaddingRight = UDim.new(0, window.HidePanelBackground and 20 or 10)
container.ScrollingFrame.UIPadding.PaddingBottom = UDim.new(0, window.HidePanelBackground and 20 or 10)
end
end
end
end

function window.Divider(self)
local frame2 = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0.5, 0, 0, 0), AnchorPoint = Vector2.new(0.5, 0), BackgroundTransparency = 0.9, ThemeTag = {
BackgroundColor3 = "Text",
} }
)
local frame3 = New("Frame", { Parent = window.UIElements.SideBar.Frame, Size = UDim2.new(1, -7, 0, 5), BackgroundTransparency = 1 }, { frame2 })
return frame3
end

local dialogWindow = Modules.load("DialogWindow")
function window.Dialog(self, config2)
local info = { Title = config2.Title or "Dialog", Width = config2.Width or 320, Content = config2.Content, Buttons = config2.Buttons or {}, TextPadding = 14 }
local dialog = dialogWindow.Create(false, "Dialog", window, config.WindUI, window.UIElements.Main.Main)
dialog.UIElements.Main.Size = UDim2.new(0, info.Width, 0, 0)
local frame2 = New(
"Frame",
{ Size = UDim2.new(1, 0, 1, 0), AutomaticSize = "Y", BackgroundTransparency = 1, Parent = dialog.UIElements.Main },
{ New("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, dialog.UIPadding) }) }
)
local frame3 = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = "Y", BackgroundTransparency = 1, Parent = frame2 },
{
New("UIListLayout", { FillDirection = "Horizontal", Padding = UDim.new(0, dialog.UIPadding), VerticalAlignment = "Center" }),
New(
"UIPadding",
{ PaddingTop = UDim.new(0, info.TextPadding / 2), PaddingLeft = UDim.new(0, info.TextPadding / 2), PaddingRight = UDim.new(0, info.TextPadding / 2) }
),
}
)
local iconImage2
if config2.Icon then
iconImage2 = Creator.Image(config2.Icon, info.Title .. ":" .. config2.Icon, 0, window, "Dialog", true, config2.IconThemed)
iconImage2.Size = UDim2.new(0, 22, 0, 22)
iconImage2.Parent = frame3
end
dialog.UIElements.UIListLayout = New(
"UIListLayout",
{ Padding = UDim.new(0, 12), FillDirection = "Vertical", HorizontalAlignment = "Left", VerticalFlex = "SpaceBetween", Parent = dialog.UIElements.Main }
)
New("UISizeConstraint", { MinSize = Vector2.new(180, 20), MaxSize = Vector2.new(400, math.huge), Parent = dialog.UIElements.Main })
dialog.UIElements.Title = New(
"TextLabel",
{
Text = info.Title,
TextSize = 20,
FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
TextXAlignment = "Left",
TextWrapped = true,
RichText = true,
Size = UDim2.new(1, iconImage2 and -26 - dialog.UIPadding or 0, 0, 0),
AutomaticSize = "Y",
ThemeTag = { TextColor3 = "Text" },
BackgroundTransparency = 1,
Parent = frame3,
}
)
if info.Content then
New(
"TextLabel",
{
Text = info.Content,
TextSize = 18,
TextTransparency = 0.4,
TextWrapped = true,
RichText = true,
FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
TextXAlignment = "Left",
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = "Y",
LayoutOrder = 2,
ThemeTag = { TextColor3 = "Text" },
BackgroundTransparency = 1,
Parent = frame2,
},
{
New(
"UIPadding",
{ PaddingLeft = UDim.new(0, info.TextPadding / 2), PaddingRight = UDim.new(0, info.TextPadding / 2), PaddingBottom = UDim.new(
0,
info.TextPadding / 2
) }
),
}
)
end
local uiListLayout = New("UIListLayout", { Padding = UDim.new(0, 6), FillDirection = "Horizontal", HorizontalAlignment = "Center", HorizontalFlex = "Fill" })
local frame4 = New(
"Frame",
{ Size = UDim2.new(1, 0, 0, 36), AutomaticSize = "None", BackgroundTransparency = 1, Parent = dialog.UIElements.Main, LayoutOrder = 4 },
{ uiListLayout }
)
local dialogButtons = {}
for _, buttonData in next, info.Buttons do
local dialogButton = NewButtonComponent(buttonData.Title, buttonData.Icon, buttonData.Callback, buttonData.Variant, frame4, dialog, true)
table.insert(dialogButtons, dialogButton)
dialogButton.Size = UDim2.new(1, 0, 1, 0)
end
dialog:Open()
return dialog
end

local isDestroyed = false
window:CreateTopbarButton("Close", "x", function()
if not isDestroyed then
if not window.IgnoreAlerts then
isDestroyed = true
window:Dialog({
Title = "Close Window",
Content = "Do you want to close this window? You will not be able to open it again.",
Buttons = {
{ Title = "Cancel", Callback = function() isDestroyed = false end, Variant = "Secondary" },
{
Title = "Close Window",
Callback = function()
isDestroyed = false
window:Destroy()
end,

Variant = "Primary",
},
},
})
else
window:Destroy()
end
end
end, (window.Topbar.ButtonsType == "Default" and 999 or 997), nil, Color3.fromHex("#F4695F"))

function window.Tag(self, properties)
if window.UIElements.Main.Main.Topbar.Center.Visible == false then window.UIElements.Main.Main.Topbar.Center.Visible = true end
properties.Window = window
return Tag:New(properties, window.UIElements.Main.Main.Topbar.Center.Holder)
end

local guid = config.WindUI.GenerateGUID()
local function startResizing(input)
if window.CanResize then
isResizing = true
roundFrame.Active = true
initialSize = window.UIElements.Main.Size
initialInputPosition = input.Position
Tween(frame.ImageLabel, 0.1, { ImageTransparency = 0.35 }):Play()
Creator.AddSignal(input.Changed, function()
if input.UserInputState == Enum.UserInputState.End then
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
config.WindUI.CurrentInput = nil
isResizing = false
roundFrame.Active = false
Tween(frame.ImageLabel, 0.17, { ImageTransparency = 0.8 }):Play()
end
end)
end
end

Creator.AddSignal(frame.InputBegan, function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
config.WindUI.CurrentInput = guid
if window.CanResize then startResizing(input) end
end
end)

Creator.AddSignal(UserInputService.InputChanged, function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if isResizing and window.CanResize then
local delta = input.Position - initialInputPosition
local size3 = UDim2.new(0, initialSize.X.Offset + delta.X * 2, 0, initialSize.Y.Offset + delta.Y * 2)
size3 = UDim2.new(
size3.X.Scale,
math.clamp(size3.X.Offset, window.MinSize.X, window.MaxSize.X),
size3.Y.Scale,
math.clamp(size3.Y.Offset, window.MinSize.Y, window.MaxSize.Y)
)
Tween(window.UIElements.Main, 0.08, { Size = size3 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
window.Size = size3
end
end
end)

Creator.AddSignal(frame.MouseEnter, function()
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
if not isResizing then Tween(frame.ImageLabel, 0.1, { ImageTransparency = 0.35 }):Play() end
end)

Creator.AddSignal(frame.MouseLeave, function()
if config.WindUI.CurrentInput and config.WindUI.CurrentInput ~= guid then return end
if not isResizing then Tween(frame.ImageLabel, 0.17, { ImageTransparency = 0.8 }):Play() end
end)

local holdDuration = 0
local holdTime = 0.4
local lastPosition
local moveCount = 0
function onDoubleClick() window:SetToTheCenter() end

Creator.AddSignal(roundFrame3.Frame.MouseButton1Up, function()
local currentTime = tick()
local currentPosition = window.Position
moveCount = moveCount + 1
if moveCount == 1 then
holdDuration = currentTime
lastPosition = currentPosition
task.spawn(function()
task.wait(holdTime)
if moveCount == 1 then
moveCount = 0
lastPosition = nil
end
end)
elseif moveCount == 2 then
if currentTime - holdDuration <= holdTime and currentPosition == lastPosition then onDoubleClick() end
moveCount = 0
lastPosition = nil
holdDuration = 0
else
moveCount = 1
holdDuration = currentTime
lastPosition = currentPosition
end
end)

if not window.HideSearchBar then
local SearchBar = Modules.load("SearchBar")
local isHolding = false
local searchButton = NewLabelComponent("Search", "search", window.UIElements.SideBarContainer, true)
searchButton.Size = UDim2.new(1, -window.UIPadding / 2, 0, 39)
searchButton.Position = UDim2.new(0, window.UIPadding / 2, 0, 0)
Creator.AddSignal(searchButton.MouseButton1Click, function()
if isHolding then return end
SearchBar.new(window.TabModule, window.UIElements.Main, function()
isHolding = false
if window.Resizable then window.CanResize = true end
Tween(roundFrame2, 0.1, { ImageTransparency = 1 }):Play()
roundFrame2.Active = false
end)

Tween(roundFrame2, 0.1, { ImageTransparency = 0.65 }):Play()
roundFrame2.Active = true
isHolding = true
window.CanResize = false
end)
end
function window.DisableTopbarButtons(self, names)
for _, name in next, names do
for _, topbarButton in next, window.TopBarButtons do
if topbarButton.Name == name then topbarButton.Object.Visible = false end
end
end
end

return window
end
end
end
local windUI = {
Window = nil,
Theme = nil,
Creator = Modules.load("Creator"),
LocalizationModule = Modules.load("Localization"),
NotificationModule = Modules.load("NotificationManager"),
Themes = nil,
Transparent = false,
TransparencyValue = 0.15,
UIScale = 1,
ConfigManager = nil,
Version = "0.0.0",
Services = Modules.load("KeyServices"),
OnThemeChangeFunction = nil,
cloneref = nil,
UIScaleObj = nil,
CreateWindow = nil,
CurrentInput = nil,
}
windUI.cloneref = safeCloneref
local CoreGui = safeCloneref(game:GetService("CoreGui"))
function windUI.GenerateGUID() return HttpServiceObject:GenerateGUID(false) end

local guid = windUI.GenerateGUID()
Modules.load("Creator").AddSignal(UserInputService.InputBegan, function(input, gameProcessed)
task.defer(function()
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if windUI.CurrentInput and windUI.CurrentInput ~= guid then return end
windUI.CurrentInput = guid
end
end)
end)

Modules.load("Creator").AddSignal(UserInputService.InputEnded, function(input, gameProcessed)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if windUI.CurrentInput and windUI.CurrentInput ~= guid then return end
windUI.CurrentInput = nil
end
end)

local localPlayer = Players.LocalPlayer or nil
local decodedData = HttpServiceObject:JSONDecode(Modules.load("PackageInfo"))
if decodedData then windUI.Version = decodedData.version end
local KeySystem = Modules.load("KeySystem")
local creator = windUI.Creator
local New = creator.New
local acrylic = Modules.load("Acrylic")
local protectguiFunction = protectgui or (syn and syn.protect_gui) or function() end
local gethuiRef
if gethui then
gethuiRef = gethui()
elseif RunService:IsStudio() or not CoreGui then
gethuiRef = localPlayer:WaitForChild("PlayerGui")
else
gethuiRef = CoreGui
end
local TOP_DISPLAY_ORDER = 2147483600
local uiScale = New("UIScale", { Scale = windUI.UIScale })
windUI.UIScaleObj = uiScale
windUI.ScreenGui = New(
"ScreenGui",
{ Name = "WindUI", Parent = gethuiRef, IgnoreGuiInset = true, ScreenInsets = "None", DisplayOrder = TOP_DISPLAY_ORDER },
{ New("Folder", { Name = "Window" }), New("Folder", { Name = "KeySystem" }), New("Folder", { Name = "Popups" }), New("Folder", { Name = "ToolTips" }) }
)
windUI.NotificationGui = New("ScreenGui", { Name = "WindUI/Notifications", Parent = gethuiRef, IgnoreGuiInset = true, DisplayOrder = TOP_DISPLAY_ORDER + 2 })
windUI.DropdownGui = New("ScreenGui", { Name = "WindUI/Dropdowns", Parent = gethuiRef, IgnoreGuiInset = true, DisplayOrder = TOP_DISPLAY_ORDER + 1 })
windUI.TooltipGui = New("ScreenGui", { Name = "WindUI/Tooltips", Parent = gethuiRef, IgnoreGuiInset = true, DisplayOrder = TOP_DISPLAY_ORDER + 3 })
protectguiFunction(windUI.ScreenGui)
protectguiFunction(windUI.NotificationGui)
protectguiFunction(windUI.DropdownGui)
protectguiFunction(windUI.TooltipGui)
creator.Init(windUI)
function windUI.SetParent(self, parent)
if windUI.ScreenGui then windUI.ScreenGui.Parent = parent end
if windUI.NotificationGui then windUI.NotificationGui.Parent = parent end
if windUI.DropdownGui then windUI.DropdownGui.Parent = parent end
if windUI.TooltipGui then windUI.TooltipGui.Parent = parent end
end

math.clamp(windUI.TransparencyValue, 0, 1)
local notificationModule = windUI.NotificationModule.Init(windUI.NotificationGui)
function windUI.Notify(self, properties)
properties.Holder = notificationModule.Frame
properties.Window = windUI.Window
return windUI.NotificationModule.New(properties)
end

function windUI.SetNotificationLower(self, notificationLower) notificationModule.SetLower(notificationLower) end

function windUI.SetFont(self, font) creator.UpdateFont(font) end

function windUI.OnThemeChange(self, onThemeChangeFunction) windUI.OnThemeChangeFunction = onThemeChangeFunction end

function windUI.AddTheme(self, theme)
windUI.Themes[theme.Name] = theme
return theme
end

function windUI.SetTheme(self, theme)
if windUI.Themes[theme] then
windUI.Theme = windUI.Themes[theme]
creator.SetTheme(windUI.Themes[theme])
if windUI.OnThemeChangeFunction then windUI.OnThemeChangeFunction(theme) end
return windUI.Themes[theme]
end
return nil
end

function windUI.GetThemes(self) return windUI.Themes end

function windUI.GetCurrentTheme(self) return windUI.Theme.Name end

function windUI.GetTransparency(self) return windUI.Transparent or false end

function windUI.GetWindowSize(self) return windUI.Window.UIElements.Main.Size end

function windUI.Localization(self, properties) return windUI.LocalizationModule:New(properties, creator) end

function windUI.SetLanguage(self, language)
if creator.Localization then return creator.SetLanguage(language) end
return false
end

function windUI.ToggleAcrylic(self, acrylic2)
if windUI.Window and windUI.Window.AcrylicPaint and windUI.Window.AcrylicPaint.Model then
windUI.Window.Acrylic = acrylic2
windUI.Window.AcrylicPaint.Model.Transparency = acrylic2 and 0.98 or 1
if acrylic2 then
acrylic.Enable()
else
acrylic.Disable()
end
end
end

function windUI.Gradient(self, stops, properties)
local colorKeypoints = {}
local transparencyKeypoints = {}
for key, stop in next, stops do
local number = tonumber(key)
if number then
number = math.clamp(number / 100, 0, 1)
local color = stop.Color
if typeof(color) == "string" and string.sub(color, 1, 1) == "#" then color = Color3.fromHex(color) end
local transparency = stop.Transparency or 0
table.insert(colorKeypoints, ColorSequenceKeypoint.new(number, color))
table.insert(transparencyKeypoints, NumberSequenceKeypoint.new(number, transparency))
end
end
table.sort(colorKeypoints, function(left, right) return left.Time < right.Time end)
table.sort(transparencyKeypoints, function(left, right) return left.Time < right.Time end)
if #colorKeypoints < 2 then
table.insert(colorKeypoints, ColorSequenceKeypoint.new(1, colorKeypoints[1].Value))
table.insert(transparencyKeypoints, NumberSequenceKeypoint.new(1, transparencyKeypoints[1].Value))
end
local gradientData = { Color = ColorSequence.new(colorKeypoints), Transparency = NumberSequence.new(transparencyKeypoints) }
if properties then
for key, propertyValue in pairs(properties) do
gradientData[key] = propertyValue
end
end
return gradientData
end

function windUI.Popup(self, popupConfig)
popupConfig.WindUI = windUI
return Modules.load("Popup").new(popupConfig, windUI.ScreenGui.Popups)
end

windUI.Themes = Modules.load("Themes")(windUI, creator)
creator.Themes = windUI.Themes
windUI:SetTheme("Dark")
windUI:SetLanguage(creator.Language)
function windUI.CreateWindow(self, config)
local window = Modules.load("Window")
if not RunService:IsStudio() and writefile then
if not isfolder("WindUI") then makefolder("WindUI") end
if config.Folder then
makefolder(config.Folder)
elseif config.Title then
makefolder(config.Title)
end
end
config.WindUI = windUI
config.Window = windUI.Window
config.Parent = windUI.ScreenGui.Window
if windUI.Window then
warn("You cannot create more than one window")
return
end
local canContinue = true
local theme = windUI.Themes[config.Theme or "Dark"]
creator.SetTheme(theme)
local gethwidFunction = gethwid or function() return Players.LocalPlayer.UserId end
local hwidFunction = gethwidFunction()
if config.KeySystem then
canContinue = false
local function loadKeysystem()
KeySystem.new(config, hwidFunction, function(isValid) canContinue = isValid end)
end

local filePath = (config.Folder or "Temp") .. "/" .. hwidFunction .. ".key"
if config.KeySystem.KeyValidator then
if config.KeySystem.SaveKey and isfile(filePath) then
local fileContent = readfile(filePath)
local isValid = config.KeySystem.KeyValidator(fileContent)
if isValid then
canContinue = true
else
loadKeysystem()
end
else
loadKeysystem()
end
elseif not config.KeySystem.API then
if config.KeySystem.SaveKey and isfile(filePath) then
local fileContent = readfile(filePath)
local foundAt = (type(config.KeySystem.Key) == "table") and table.find(config.KeySystem.Key, fileContent) or tostring(config.KeySystem.Key) == tostring(fileContent)
if foundAt then
canContinue = true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(filePath) then
local fileContent = readfile(filePath)
local isValid = false
for _, keyEntry in next, config.KeySystem.API do
local service = windUI.Services[keyEntry.Type]
if service then
local serviceArgs = {}
for _, argName in next, service.Args do
table.insert(serviceArgs, keyEntry[argName])
end
local service2 = service.New(table.unpack(serviceArgs))
local isValid2 = service2.Verify(fileContent)
if isValid2 then
isValid = true
break
end
end
end
canContinue = isValid
if not isValid then loadKeysystem() end
else
loadKeysystem()
end
end
repeat
task.wait()
until canContinue
end
local window2 = window(config)
windUI.Transparent = config.Transparent
windUI.Window = window2
if config.Acrylic then acrylic.init() end
return window2
end

return windUI
