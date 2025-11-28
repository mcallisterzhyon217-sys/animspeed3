p=game.Players.LocalPlayer
g=Instance.new("ScreenGui",p.PlayerGui)
u=game:GetService("UserInputService")

s=function(v)
h=p.Character and p.Character:FindFirstChild("Humanoid")
if h then for _,t in pairs(h:GetPlayingAnimationTracks())do t:AdjustSpeed(v)end end end

x=function()
h=p.Character and p.Character:FindFirstChild("Humanoid")
if h then for _,t in pairs(h:GetPlayingAnimationTracks())do t:Stop()end end end

d=function(f)
local a,b,c
f.InputBegan:Connect(function(i)
if i.UserInputType==0 then a=true b=i.Position c=f.Position
i.Changed:Connect(function()if i.UserInputState==1 then a=false end end)
end end)
u.InputChanged:Connect(function(i)
if a and i.UserInputType==1 then
z=i.Position-b
f.Position=UDim2.new(c.X.Scale,c.X.Offset+z.X,c.Y.Scale,c.Y.Offset+z.Y)
end end)end

B=function(t,y,f)
b=Instance.new("TextButton",g)
b.Size=UDim2.new(0,80,0,23)
b.Position=UDim2.new(0,10,0,y)
b.Text=t b.TextColor3=Color3.new(1,1,1)
b.BackgroundColor3=Color3.fromRGB(40,40,40)
b.MouseButton1Click:Connect(f)
d(b)end

B("3.3",30,function()s(3.3)end)
B("0.3",60,function()s(0.3)end)
B("-2.6",90,function()s(-2.6)end)
B("0",120,function()s(0)end)
B("STOP",150,x)
