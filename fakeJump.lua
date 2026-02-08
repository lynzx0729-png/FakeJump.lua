local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Player = game.Players.LocalPlayer

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", ScreenGui)
local Toggle = Instance.new("TextButton", Frame)

Frame.Size = UDim2.new(0, 200, 0, 45)
Frame.Position = UDim2.new(0.5, -100, 0.05, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 2

Toggle.Size = UDim2.new(1, 0, 1, 0)
Toggle.Text = "FAKE JUMP: OFF"
Toggle.TextColor3 = Color3.new(1, 0, 0)
Toggle.BackgroundTransparency = 1
Toggle.Font = Enum.Font.SourceSansBold
Toggle.TextSize = 18

local fakeJumpEnabled = false
local isCurrentlyJumping = false

-- Toggle function
Toggle.MouseButton1Click:Connect(function()
    fakeJumpEnabled = not fakeJumpEnabled
    Toggle.Text = fakeJumpEnabled and "FAKE JUMP: ON" or "FAKE JUMP: OFF"
    Toggle.TextColor3 = fakeJumpEnabled and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed or not fakeJumpEnabled or isCurrentlyJumping then return end
    
    if input.KeyCode == Enum.KeyCode.Space then
        local Character = Player.Character
        local Root = Character and Character:FindFirstChild("HumanoidRootPart")
        local Humanoid = Character and Character:FindFirstChild("Humanoid")
        
        if Root and Humanoid then
            isCurrentlyJumping = true
            
            -- 1. LOCK THE STATE: Prevent the game machine from seeing a jump
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
            
            -- 2. PLAY ANIMATION: Manually trigger the look of a jump
            local animator = Humanoid:FindFirstChildOfClass("Animator")
            if animator then
                local anim = Instance.new("Animation")
                -- Uses standard R15 or R6 jump IDs
                anim.AnimationId = (Humanoid.RigType == Enum.RigType.R15) and "rbxassetid://125750702" or "rbxassetid://121927532"
                local track = animator:LoadAnimation(anim)
                track:Play()
            end

            -- 3. THE TWEEN: Move the CFrame up and down (Non-Physical)
            local jumpHeight = 6 -- Studs
            local originalCF = Root.CFrame
            local upGoal = originalCF * CFrame.new(0, jumpHeight, 0)
            
            local info = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local upTween = TweenService:Create(Root, info, {CFrame = upGoal})
            local downTween = TweenService:Create(Root,
          
