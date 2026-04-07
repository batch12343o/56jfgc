local player = game.Players.LocalPlayer
local screenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))

-- Main frame (black menu)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 150)
frame.Position = UDim2.new(0.5, -100, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "Grass Finder"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.Parent = frame

-- Start/Resume Button
local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(0.8, 0, 0, 30)
startBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
startBtn.Text = "Start / Resume"
startBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
startBtn.TextColor3 = Color3.new(1,1,1)
startBtn.Parent = frame

-- Pause Button
local pauseBtn = Instance.new("TextButton")
pauseBtn.Size = UDim2.new(0.8, 0, 0, 30)
pauseBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
pauseBtn.Text = "Pause"
pauseBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
pauseBtn.TextColor3 = Color3.new(1,1,1)
pauseBtn.Parent = frame

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0.3, 0, 0, 25)
closeBtn.Position = UDim2.new(0.35, 0, 0.8, 0)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(80,0,0)
closeBtn.TextColor3 = Color3.new(1,1,1)
closeBtn.Parent = frame

-- Script control
local running = false
local paused = false

-- Loop function
task.spawn(function()
    while true do
        if running and not paused then
            for i = 1,8 do
                if not running or paused then break end
                
                game:GetService("ReplicatedStorage")
                    :WaitForChild("EasterEvent")
                    :WaitForChild("Remotes")
                    :WaitForChild("SearchGrassPatch")
                    :InvokeServer(i)

                task.wait(math.random(300,500)/100)
            end
            task.wait(60)
        else
            task.wait(0.2)
        end
    end
end)

-- Button logic
startBtn.MouseButton1Click:Connect(function()
    running = true
    paused = false
end)

pauseBtn.MouseButton1Click:Connect(function()
    paused = true
end)

closeBtn.MouseButton1Click:Connect(function()
    running = false
    screenGui:Destroy()
end)
