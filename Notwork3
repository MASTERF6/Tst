-- M61 Universal ESP - upgraded
-- Added selected target TP, configurable-speed Tween, ESP Lines toggle.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

local mode, allTargets, autoRefresh, antiPause, linesOn = "Model", true, true, false, true
local query, marked, esp, selected = "", {}, {}, nil
local fps = {LowGFX=false, NoShadows=false, NoParticles=false, NoFog=false, Fullbright=false}
local antiConn, activeTween
local acc, dead = 0, false

local function bot(m)
    if not m:IsA("Model") or Players:GetPlayerFromCharacter(m) then return false end
    return m:FindFirstChildOfClass("Humanoid") ~= nil
        and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart) ~= nil
end
local function partOf(o)
    if not o or not o.Parent then return nil end
    if o:IsA("BasePart") then return o end
    if o:IsA("Model") then return o:FindFirstChild("HumanoidRootPart") or o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true) end
end
local function matches(n)
    if query == "" then return true end
    n, q = string.lower(n), string.lower(query)
    if string.find(n, q, 1, true) then return true end
    for w in string.gmatch(q, "%S+") do if not string.find(n, w, 1, true) then return false end end
    return true
end
local function candidates()
    local t = {}
    for _,o in ipairs(workspace:GetDescendants()) do
        if mode == "Bot" then
            if o:IsA("Model") and bot(o) then table.insert(t,o) end
        elseif o:IsA("Model") and not Players:GetPlayerFromCharacter(o) and not bot(o)
            and o:FindFirstChildWhichIsA("BasePart",true) then table.insert(t,o) end
    end
    return t
end

local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.IgnoreGuiInset, gui.DisplayOrder = "M61_UniversalESP", false, true, 999
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

local frame = Instance.new("Frame")
frame.Size, frame.Position = UDim2.fromOffset(218,390), UDim2.new(0,8,0.14,0)
frame.BackgroundColor3, frame.BorderSizePixel, frame.Active = Color3.fromRGB(22,24,32),0,true
frame.Parent = gui
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,9)
local st=Instance.new("UIStroke",frame); st.Color=Color3.fromRGB(70,120,190)

local function btn(parent,text,size,pos,color)
    local b=Instance.new("TextButton"); b.Size=size; b.Position=pos
    b.BackgroundColor3=color or Color3.fromRGB(50,55,70); b.BorderSizePixel=0
    b.Text=text; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold
    b.TextSize=10; b.Parent=parent; Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
    return b
end
local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,-58,0,28); title.Position=UDim2.fromOffset(9,2)
title.BackgroundTransparency=1; title.Text="M61 UNIVERSAL ESP"
title.TextColor3=Color3.fromRGB(230,235,255); title.Font=Enum.Font.GothamBold
title.TextSize=12; title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=frame
local min=btn(frame,"—",UDim2.fromOffset(22,22),UDim2.new(1,-50,0,4),Color3.fromRGB(55,60,75))
local close=btn(frame,"X",UDim2.fromOffset(22,22),UDim2.new(1,-26,0,4),Color3.fromRGB(140,50,55))
local body=Instance.new("Frame"); body.Size=UDim2.new(1,0,1,-32); body.Position=UDim2.fromOffset(0,32); body.BackgroundTransparency=1; body.Parent=frame
local status=Instance.new("TextLabel"); status.Size=UDim2.new(1,-16,0,14); status.Position=UDim2.new(0,8,1,-17)
status.BackgroundTransparency=1; status.Text="Ready"; status.TextColor3=Color3.fromRGB(150,160,180)
status.Font=Enum.Font.Gotham; status.TextSize=9; status.TextXAlignment=Enum.TextXAlignment.Left; status.Parent=frame
local function say(t) status.Text=t end
local function tab(text,x) return btn(body,text,UDim2.fromOffset(48,22),UDim2.fromOffset(x,0),Color3.fromRGB(45,48,60)) end
local te,tf,tm,tc=tab("ESP",3),tab("FPS",53),tab("MISC",103),tab("COORD",153)
local function panel()
    local p=Instance.new("Frame"); p.Size=UDim2.new(1,-12,1,-27); p.Position=UDim2.fromOffset(6,25); p.BackgroundTransparency=1; p.Parent=body; return p
end
local pe,pf,pm,pc=panel(),panel(),panel(),panel()
pf.Visible=false; pm.Visible=false; pc.Visible=false
local function setTab(n)
    pe.Visible=n=="ESP"; pf.Visible=n=="FPS"; pm.Visible=n=="MISC"; pc.Visible=n=="COORD"
    te.BackgroundColor3=n=="ESP" and Color3.fromRGB(55,100,160) or Color3.fromRGB(45,48,60)
    tf.BackgroundColor3=n=="FPS" and Color3.fromRGB(55,100,160) or Color3.fromRGB(45,48,60)
    tm.BackgroundColor3=n=="MISC" and Color3.fromRGB(55,100,160) or Color3.fromRGB(45,48,60)
    tc.BackgroundColor3=n=="COORD" and Color3.fromRGB(55,100,160) or Color3.fromRGB(45,48,60)
end
te.Activated:Connect(function() setTab("ESP") end)
tf.Activated:Connect(function() setTab("FPS") end)
tm.Activated:Connect(function() setTab("MISC") end)
tc.Activated:Connect(function() setTab("COORD") end)
local function action(p,text,y,color) return btn(p,text,UDim2.new(1,0,0,22),UDim2.fromOffset(0,y),color) end

local modeBtn=action(pe,"Mode: MODEL",0,Color3.fromRGB(55,100,150))
local allBtn=action(pe,"Target: SEMUA",29,Color3.fromRGB(40,110,70))
local autoBtn=action(pe,"Auto Refresh: ON",58,Color3.fromRGB(40,110,70))
local lineBtn=action(pe,"ESP LINE: ON",87,Color3.fromRGB(40,110,70))
local scanBtn=action(pe,"SCAN / REFRESH",116,Color3.fromRGB(60,90,130))
local search=Instance.new("TextBox"); search.Size=UDim2.new(1,0,0,22); search.Position=UDim2.fromOffset(0,145)
search.BackgroundColor3=Color3.fromRGB(35,38,48); search.PlaceholderText="Cari nama..."; search.Text=""
search.TextColor3=Color3.new(1,1,1); search.Font=Enum.Font.Gotham; search.TextSize=11
search.ClearTextOnFocus=false; search.Parent=pe; Instance.new("UICorner",search).CornerRadius=UDim.new(0,5)
local list=Instance.new("ScrollingFrame"); list.Size=UDim2.new(1,0,0,78); list.Position=UDim2.fromOffset(0,152)
list.BackgroundColor3=Color3.fromRGB(28,30,38); list.BorderSizePixel=0; list.ScrollBarThickness=4; list.CanvasSize=UDim2.new(); list.Parent=pe
Instance.new("UICorner",list).CornerRadius=UDim.new(0,5)
local layout=Instance.new("UIListLayout",list); layout.Padding=UDim.new(0,3)
local pad=Instance.new("UIPadding",list); pad.PaddingTop=UDim.new(0,4)
local tpBtn=action(pe,"TELEPORT KE PILIHAN",237,Color3.fromRGB(40,115,80))
local tweenBtn=action(pe,"TWEEN KE PILIHAN",263,Color3.fromRGB(55,100,150))
local speed=Instance.new("TextBox"); speed.Size=UDim2.new(1,0,0,22); speed.Position=UDim2.fromOffset(0,289)
speed.BackgroundColor3=Color3.fromRGB(35,38,48); speed.Text="16"; speed.PlaceholderText="Kecepatan (stud/detik)"
speed.TextColor3=Color3.new(1,1,1); speed.Font=Enum.Font.Gotham; speed.TextSize=10; speed.ClearTextOnFocus=false; speed.Parent=pe
Instance.new("UICorner",speed).CornerRadius=UDim.new(0,5)

local function clear(o)
    local d=esp[o]; if d then for _,v in pairs(d) do if typeof(v)=="Instance" then pcall(function() v:Destroy() end) end end; esp[o]=nil end
end
local function clearAll() for o in pairs(esp) do clear(o) end end
local function refresh()
    local seen={}
    for _,o in ipairs(candidates()) do
        if matches(o.Name) and (allTargets or marked[o]) then
            local part=partOf(o)
            if part then
                seen[o]=true
                if not esp[o] then
                    local h=Instance.new("Highlight"); h.Adornee=o; h.FillTransparency=.65
                    h.FillColor=mode=="Bot" and Color3.fromRGB(255,160,40) or Color3.fromRGB(80,160,255)
                    h.OutlineColor=Color3.new(1,1,1); h.Parent=gui
                    local bb=Instance.new("BillboardGui"); bb.AlwaysOnTop=true; bb.Size=UDim2.fromOffset(120,25)
                    bb.StudsOffset=Vector3.new(0,3,0); bb.Adornee=part; bb.Parent=gui
                    local lab=Instance.new("TextLabel"); lab.Size=UDim2.fromScale(1,1); lab.BackgroundColor3=Color3.new(0,0,0)
                    lab.BackgroundTransparency=.3; lab.Text=o.Name; lab.TextColor3=Color3.new(1,1,1)
                    lab.Font=Enum.Font.GothamBold; lab.TextSize=11; lab.Parent=bb
                    local line=Instance.new("Frame"); line.Name="ESPLine"; line.AnchorPoint=Vector2.new(0,.5)
                    line.Size=UDim2.fromOffset(0,2); line.BackgroundColor3=Color3.fromRGB(80,190,255)
                    line.BorderSizePixel=0; line.Visible=linesOn; line.ZIndex=20; line.Parent=gui
                    esp[o]={h=h,bb=bb,lab=lab,line=line}
                else esp[o].bb.Adornee=part; esp[o].lab.Text=o.Name end
            end
        end
    end
    for o in pairs(esp) do if not seen[o] or not o.Parent then clear(o) end end
end
local function rebuild()
    for _,v in ipairs(list:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    local count=0
    for _,o in ipairs(candidates()) do
        if matches(o.Name) then
            count+=1
            local row=btn(list,(selected==o and "▶ " or "")..(marked[o] and "★ " or "")..o.Name,
                UDim2.new(1,-8,0,21),UDim2.new(),marked[o] and Color3.fromRGB(50,100,70) or Color3.fromRGB(40,43,55))
            row.TextXAlignment=Enum.TextXAlignment.Left
            row.Activated:Connect(function()
                selected=o; marked[o]=not marked[o] or nil; rebuild(); refresh(); say("Dipilih: "..o.Name)
            end)
        end
    end
    list.CanvasSize=UDim2.fromOffset(0,count*24+8)
    if count==0 then say("Tidak ada target") end
end
local function moveSelected(tween)
    local p=partOf(selected); local ch=LP.Character; local root=ch and ch:FindFirstChild("HumanoidRootPart")
    if not p or not root then say("Pilih target yang memiliki posisi"); return end
    if activeTween then pcall(function() activeTween:Cancel() end); activeTween=nil end
    local dest=p.CFrame+Vector3.new(0,4,0)
    if not tween then root.CFrame=dest; say("Teleport: "..selected.Name); return end
    local v=tonumber(speed.Text)
    if not v or v<=0 then say("Kecepatan harus angka > 0"); return end
    local duration=math.max((root.Position-dest.Position).Magnitude/v,.05)
    activeTween=TweenService:Create(root,TweenInfo.new(duration,Enum.EasingStyle.Linear),{CFrame=dest})
    activeTween:Play(); say("Tween: "..selected.Name.." @ "..v)
end
modeBtn.Activated:Connect(function() mode=mode=="Model" and "Bot" or "Model"; modeBtn.Text="Mode: "..string.upper(mode); clearAll(); rebuild(); refresh() end)
allBtn.Activated:Connect(function() allTargets=not allTargets; allBtn.Text=allTargets and "Target: SEMUA" or "Target: MARKED"; refresh() end)
autoBtn.Activated:Connect(function() autoRefresh=not autoRefresh; autoBtn.Text="Auto Refresh: "..(autoRefresh and "ON" or "OFF") end)
lineBtn.Activated:Connect(function()
    linesOn=not linesOn; lineBtn.Text="ESP LINE: "..(linesOn and "ON" or "OFF")
    for _,d in pairs(esp) do d.line.Visible=linesOn end
end)
scanBtn.Activated:Connect(function() rebuild(); refresh(); say("Scan selesai") end)
search:GetPropertyChangedSignal("Text"):Connect(function() query=search.Text; rebuild(); refresh() end)
tpBtn.Activated:Connect(function() moveSelected(false) end)
tweenBtn.Activated:Connect(function() moveSelected(true) end)

-- FPS tab
local function applyFPS()
    if fps.NoShadows then Lighting.GlobalShadows=false end
    if fps.NoFog then Lighting.FogStart,Lighting.FogEnd=1e6,1e6 end
    if fps.Fullbright then Lighting.Brightness,Lighting.ClockTime,Lighting.Ambient=2,14,Color3.new(1,1,1) end
    if fps.LowGFX then
        pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
        for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("Texture") or v:IsA("Decal") then pcall(function() v.Transparency=1 end) end end
    end
    if fps.NoParticles then
        for _,v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then pcall(function() v.Enabled=false end) end
        end
    end
end
local defs={{"LowGFX","Low GFX"},{"NoShadows","No Shadows"},{"NoParticles","No Particles"},{"NoFog","No Fog"},{"Fullbright","Fullbright"}}
for i,d in ipairs(defs) do
    local b=action(pf,d[2]..": OFF",(i-1)*31,Color3.fromRGB(50,55,70))
    b.Activated:Connect(function() fps[d[1]]=not fps[d[1]]; b.Text=d[2]..(fps[d[1]] and ": ON" or ": OFF"); applyFPS() end)
end
local apply=action(pf,"APPLY FPS BOOST",165,Color3.fromRGB(55,100,150)); apply.Activated:Connect(function() applyFPS(); say("FPS boost diterapkan") end)

-- Misc
local anti=action(pm,"ANTI PAUSE: OFF",0,Color3.fromRGB(70,70,90))
anti.Activated:Connect(function()
    antiPause=not antiPause
    if antiConn then antiConn:Disconnect(); antiConn=nil end
    if antiPause then
        pcall(function() if LP.GameplayPaused then LP.GameplayPaused=false end end)
        antiConn=LP:GetPropertyChangedSignal("GameplayPaused"):Connect(function()
            if antiPause and LP.GameplayPaused then pcall(function() LP.GameplayPaused=false end) end
        end)
    end
    anti.Text=antiPause and "ANTI PAUSE: ON" or "ANTI PAUSE: OFF"
end)
local clearMarks=action(pm,"CLEAR MARKS",32,Color3.fromRGB(100,60,60))
clearMarks.Activated:Connect(function() table.clear(marked); rebuild(); refresh() end)
local clearESP=action(pm,"CLEAR ESP",64,Color3.fromRGB(100,60,60)); clearESP.Activated:Connect(function() clearAll() end)

-- Coordinate history category
local coordHistory = {}
local coordTitle = Instance.new("TextLabel")
coordTitle.Size = UDim2.new(1,0,0,20)
coordTitle.BackgroundTransparency = 1
coordTitle.Text = "COORDINATE HISTORY"
coordTitle.TextColor3 = Color3.fromRGB(220,230,250)
coordTitle.Font = Enum.Font.GothamBold
coordTitle.TextSize = 11
coordTitle.TextXAlignment = Enum.TextXAlignment.Left
coordTitle.Parent = pc

local saveCoord = action(pc,"SIMPAN KOORDINAT SEKARANG",23,Color3.fromRGB(40,115,80))
local copyAllCoord = action(pc,"SALIN SEMUA HISTORY",52,Color3.fromRGB(55,100,150))
local clearCoord = action(pc,"HAPUS SEMUA HISTORY",81,Color3.fromRGB(110,60,60))

local coordList = Instance.new("ScrollingFrame")
coordList.Size = UDim2.new(1,0,0,190)
coordList.Position = UDim2.fromOffset(0,112)
coordList.BackgroundColor3 = Color3.fromRGB(28,30,38)
coordList.BorderSizePixel = 0
coordList.ScrollBarThickness = 4
coordList.CanvasSize = UDim2.new()
coordList.Parent = pc
Instance.new("UICorner",coordList).CornerRadius = UDim.new(0,5)
local coordLayout = Instance.new("UIListLayout",coordList)
coordLayout.Padding = UDim.new(0,4)
local coordPad = Instance.new("UIPadding",coordList)
coordPad.PaddingTop = UDim.new(0,4)
coordPad.PaddingLeft = UDim.new(0,4)
coordPad.PaddingRight = UDim.new(0,4)

local function clipboard(text)
    if typeof(setclipboard) == "function" then
        local ok = pcall(setclipboard,text)
        if ok then return true end
    end
    if typeof(toclipboard) == "function" then
        local ok = pcall(toclipboard,text)
        if ok then return true end
    end
    return false
end

local function coordString(cf)
    return string.format("CFrame.new(%.3f, %.3f, %.3f)",cf.Position.X,cf.Position.Y,cf.Position.Z)
end

local function rebuildCoordHistory()
    for _,child in ipairs(coordList:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    for i=#coordHistory,1,-1 do
        local entry = coordHistory[i]
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1,0,0,48)
        row.BackgroundColor3 = Color3.fromRGB(40,43,55)
        row.BorderSizePixel = 0
        row.Parent = coordList
        Instance.new("UICorner",row).CornerRadius = UDim.new(0,5)

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1,-112,1,0)
        label.Position = UDim2.fromOffset(6,0)
        label.BackgroundTransparency = 1
        label.Text = string.format("#%d  %s",i,entry.label)
        label.TextColor3 = Color3.new(1,1,1)
        label.Font = Enum.Font.Gotham
        label.TextSize = 9
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextWrapped = true
        label.Parent = row

        local copy = btn(row,"SALIN",UDim2.fromOffset(48,19),UDim2.new(1,-102,0,5),Color3.fromRGB(55,100,150))
        copy.TextSize = 8
        copy.Activated:Connect(function()
            if clipboard(coordString(entry.cframe)) then say("Koordinat disalin") else say("Clipboard tidak didukung executor") end
        end)

        local tp = btn(row,"TP",UDim2.fromOffset(42,19),UDim2.new(1,-48,0,5),Color3.fromRGB(40,115,80))
        tp.TextSize = 8
        tp.Activated:Connect(function()
            local character = LP.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if root then
                if activeTween then pcall(function() activeTween:Cancel() end); activeTween=nil end
                root.CFrame = entry.cframe
                say("TP ke history #" .. i)
            else
                say("Character belum siap")
            end
        end)
    end
    coordList.CanvasSize = UDim2.fromOffset(0,#coordHistory*52+8)
    coordTitle.Text = "COORDINATE HISTORY (" .. #coordHistory .. ")"
end

saveCoord.Activated:Connect(function()
    local character = LP.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then say("Character belum siap"); return end
    table.insert(coordHistory,{cframe=root.CFrame,label=os.date("%H:%M:%S")})
    if #coordHistory > 50 then table.remove(coordHistory,1) end
    rebuildCoordHistory()
    say("Koordinat berhasil disimpan")
end)

copyAllCoord.Activated:Connect(function()
    if #coordHistory == 0 then say("History masih kosong"); return end
    local lines = {}
    for i,entry in ipairs(coordHistory) do
        table.insert(lines,string.format("-- #%d %s\\n%s",i,entry.label,coordString(entry.cframe)))
    end
    if clipboard(table.concat(lines,"\\n")) then say("Semua history disalin") else say("Clipboard tidak didukung executor") end
end)

clearCoord.Activated:Connect(function()
    table.clear(coordHistory)
    rebuildCoordHistory()
    say("History koordinat dihapus")
end)

local renderConn=RunService.RenderStepped:Connect(function()
    local cam=workspace.CurrentCamera; if not cam then return end
    local size=cam.ViewportSize; local origin=Vector2.new(size.X/2,size.Y/2)
    for o,d in pairs(esp) do
        local p=partOf(o); local line=d.line
        if linesOn and p and p.Parent then
            local v,on=cam:WorldToViewportPoint(p.Position)
            if on and v.Z>0 then
                local target=Vector2.new(v.X,v.Y); local delta=target-origin
                line.Position=UDim2.fromOffset(origin.X,origin.Y)
                line.Size=UDim2.fromOffset(delta.Magnitude,1.5)
                line.Rotation=math.deg(math.atan2(delta.Y,delta.X)); line.Visible=true
            else line.Visible=false end
        else line.Visible=false end
    end
end)
local heartbeat=RunService.Heartbeat:Connect(function(dt)
    if dead or not autoRefresh then return end
    acc+=dt
    if acc>=2 then acc=0; rebuild(); refresh() end
end)

local minimized=false
min.Activated:Connect(function()
    minimized=not minimized; body.Visible=not minimized; status.Visible=not minimized
    frame.Size=minimized and UDim2.fromOffset(218,30) or UDim2.fromOffset(218,390)
    min.Text=minimized and "+" or "—"
end)
close.Activated:Connect(function()
    dead=true
    if activeTween then pcall(function() activeTween:Cancel() end) end
    if antiConn then antiConn:Disconnect() end
    renderConn:Disconnect(); heartbeat:Disconnect(); clearAll(); gui:Destroy()
end)

-- Drag from title bar (mouse and touch)
local dragging,dragStart,startPos,dragInput=false,nil,nil,nil
title.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true; dragStart=input.Position; startPos=frame.Position
        input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
    end
end)
title.InputChanged:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then dragInput=input end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and input==dragInput then
        local d=input.Position-dragStart
        frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
    end
end)

setTab("ESP"); rebuild(); refresh()
print("[M61 Universal ESP] Upgrade loaded")
