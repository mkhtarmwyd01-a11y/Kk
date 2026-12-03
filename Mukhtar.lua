-- مختار M | النسخة المجانية
-- واجهة عربية بالكامل بتصميم أسود وأحمر وأبيض

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

local اللاعب = Players.LocalPlayer
local معرف_اللعبة = game.PlaceId

local مجلد_السكربتات = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/اللعبةs"
local السكربتات_المجانية = {
    [994732206] = مجلد_السكربتات .. "/BloxFruits.lua",
    [9186719164] = مجلد_السكربتات .. "/SailorPiece.lua",
    [8191429227] = مجلد_السكربتات .. "/CutTrees.lua",
}

local احمر = Color3.fromRGB(220, 25, 45)
local احمر_غامق = Color3.fromRGB(105, 10, 22)
local اسود = Color3.fromRGB(10, 10, 12)
local اسود_فاتح = Color3.fromRGB(20, 20, 24)
local ابيض = Color3.fromRGB(255, 255, 255)
local رمادي = Color3.fromRGB(190, 190, 195)

local function اشعار(العنوان, النص)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = العنوان,
            Text = النص,
            Duration = 5
        })
    end)
end

local function تحميل_النسخة_المجانية()
    local الرابط = السكربتات_المجانية[معرف_اللعبة]
    if not الرابط then
        اشعار("مختار M", "هذه اللعبة غير مدعومة حالياً")
        return
    end

    اشعار("مختار M", "جارٍ تشغيل النسخة المجانية")
    task.spawn(function()
        local نجاح, نتيجة = pcall(function()
            local المصدر = game:HttpGet(الرابط)
            local دالة = loadstring(المصدر)
            assert(type(دالة) == "function", "تعذر قراءة السكربت")
            دالة()
        end)

        if نجاح then
            اشعار("مختار M", "تم تشغيل النسخة المجانية")
        else
            warn("[مختار M] " .. tostring(نتيجة))
            اشعار("مختار M", "تعذر التشغيل، حاول مرة أخرى")
        end
    end)
end

local function انشئ(النوع, الخصائص, الاب)
    local عنصر = Instance.new(النوع)
    for المفتاح, القيمة in pairs(الخصائص) do
        عنصر[المفتاح] = القيمة
    end
    عنصر.Parent = الاب
    return عنصر
end

local واجهة = انشئ("ScreenGui", {
    Name = "MukhtarM_Free",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, اللاعب:WaitForChild("PlayerGui"))

local خلفية = انشئ("Frame", {
    Name = "الخلفية",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.38,
    BorderSizePixel = 0
}, واجهة)

local بطاقة = انشئ("Frame", {
    Name = "بطاقة_مختار",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0, 340, 0, 285),
    BackgroundColor3 = اسود,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, خلفية)
انشئ("UICorner", {CornerRadius = UDim.new(0, 16)}, بطاقة)
انشئ("UIStroke", {Color = احمر, Thickness = 2, Transparency = 0.12}, بطاقة)

local تدرج = انشئ("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 8, 12)),
        ColorSequenceKeypoint.new(0.55, اسود),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 4, 7))
    }),
    Rotation = 35
}, بطاقة)

local شريط_علوي = انشئ("Frame", {
    Size = UDim2.new(1, 0, 0, 5),
    BackgroundColor3 = احمر,
    BorderSizePixel = 0
}, بطاقة)

local اغلاق = انشئ("TextButton", {
    Name = "اغلاق",
    Position = UDim2.new(1, -35, 0, 13),
    Size = UDim2.fromOffset(24, 24),
    BackgroundColor3 = احمر_غامق,
    Text = "×",
    TextColor3 = ابيض,
    TextSize = 21,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, بطاقة)
انشئ("UICorner", {CornerRadius = UDim.new(1, 0)}, اغلاق)
اغلاق.MouseButton1Click:Connect(function()
    واجهة:Destroy()
end)

local شعار = انشئ("Frame", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 27),
    Size = UDim2.fromOffset(66, 66),
    BackgroundColor3 = احمر_غامق,
    BorderSizePixel = 0
}, بطاقة)
انشئ("UICorner", {CornerRadius = UDim.new(0, 18)}, شعار)
انشئ("UIStroke", {Color = احمر, Thickness = 2}, شعار)

local حرف = انشئ("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "M",
    TextColor3 = ابيض,
    TextSize = 43,
    Font = Enum.Font.GothamBlack
}, شعار)

local العنوان = انشئ("TextLabel", {
    Position = UDim2.new(0, 15, 0, 101),
    Size = UDim2.new(1, -30, 0, 30),
    BackgroundTransparency = 1,
    Text = "مختار",
    TextColor3 = ابيض,
    TextSize = 25,
    Font = Enum.Font.GothamBlack
}, بطاقة)

local الوصف = انشئ("TextLabel", {
    Position = UDim2.new(0, 15, 0, 133),
    Size = UDim2.new(1, -30, 0, 22),
    BackgroundTransparency = 1,
    Text = "مركز السكربتات المجانية",
    TextColor3 = رمادي,
    TextSize = 13,
    Font = Enum.Font.Gotham,
}, بطاقة)

local الحالة = انشئ("TextLabel", {
    Position = UDim2.new(0, 18, 0, 166),
    Size = UDim2.new(1, -36, 0, 25),
    BackgroundColor3 = اسود_فاتح,
    Text = السكربتات_المجانية[معرف_اللعبة] and "النسخة المجانية جاهزة" or "هذه اللعبة غير مدعومة",
    TextColor3 = السكربتات_المجانية[معرف_اللعبة] and ابيض or Color3.fromRGB(255, 110, 110),
    TextSize = 12,
    Font = Enum.Font.GothamBold
}, بطاقة)
انشئ("UICorner", {CornerRadius = UDim.new(0, 7)}, الحالة)
انشئ("UIStroke", {Color = احمر_غامق, Thickness = 1}, الحالة)

local تشغيل = انشئ("TextButton", {
    Name = "تشغيل_مجاني",
    Position = UDim2.new(0, 18, 0, 207),
    Size = UDim2.new(1, -36, 0, 43),
    BackgroundColor3 = احمر_غامق,
    Text = "تشغيل النسخة المجانية",
    TextColor3 = ابيض,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, بطاقة)
انشئ("UICorner", {CornerRadius = UDim.new(0, 9)}, تشغيل)
انشئ("UIStroke", {Color = احمر, Thickness = 1.2, Transparency = 0.15}, تشغيل)

local تذييل = انشئ("TextLabel", {
    Position = UDim2.new(0, 10, 1, -25),
    Size = UDim2.new(1, -20, 0, 16),
    BackgroundTransparency = 1,
    Text = "M  •  إصدار مجاني",
    TextColor3 = Color3.fromRGB(155, 155, 160),
    TextSize = 10,
    Font = Enum.Font.Gotham
}, بطاقة)

تشغيل.MouseEnter:Connect(function()
    TweenService:Create(تشغيل, TweenInfo.new(0.15), {
        BackgroundColor3 = احمر
    }):Play()
end)

تشغيل.MouseLeave:Connect(function()
    TweenService:Create(تشغيل, TweenInfo.new(0.15), {
        BackgroundColor3 = احمر_غامق
    }):Play()
end)

تشغيل.MouseButton1Click:Connect(function()
    if not السكربتات_المجانية[معرف_اللعبة] then
        الحالة.Text = "لا يوجد سكربت مجاني لهذه اللعبة"
        return
    end
    تشغيل.Text = "جارٍ التشغيل..."
    تشغيل.Active = false
    تحميل_النسخة_المجانية()
    task.wait(0.8)
    واجهة:Destroy()
end)

-- تحريك النافذة باللمس أو الفأرة
local يسحب = false
local بداية_السحب
local موضع_البطاقة

بطاقة.InputBegan:Connect(function(ادخال)
    if ادخال.UserInputType == Enum.UserInputType.MouseButton1
        or ادخال.UserInputType == Enum.UserInputType.Touch then
        يسحب = true
        بداية_السحب = ادخال.Position
        موضع_البطاقة = بطاقة.Position
    end
end)

UserInputService.InputChanged:Connect(function(ادخال)
    if يسحب and (ادخال.UserInputType == Enum.UserInputType.MouseMovement
        or ادخال.UserInputType == Enum.UserInputType.Touch) then
        local فرق = ادخال.Position - بداية_السحب
        بطاقة.Position = UDim2.new(
            موضع_البطاقة.X.Scale,
            موضع_البطاقة.X.Offset + فرق.X,
            موضع_البطاقة.Y.Scale,
            موضع_البطاقة.Y.Offset + فرق.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(ادخال)
    if ادخال.UserInputType == Enum.UserInputType.MouseButton1
        or ادخال.UserInputType == Enum.UserInputType.Touch then
        يسحب = false
    end
end)

TweenService:Create(بطاقة, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 340, 0, 285)
}):Play()
