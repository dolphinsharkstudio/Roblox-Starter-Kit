local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Creates a StringValue so UI scripts can easily read the status
local statusValue = ReplicatedStorage:FindFirstChild("RoundStatus")
if not statusValue then
	statusValue = Instance.new("StringValue")
	statusValue.Name = "RoundStatus"
	statusValue.Parent = ReplicatedStorage
end

local INTERMISSION_TIME = 15
local ROUND_TIME = 60

while true do
	-- Intermission
	for i = INTERMISSION_TIME, 1, -1 do
		statusValue.Value = "Intermission: " .. i
		task.wait(1)
	end

	-- Round Start
	statusValue.Value = "Round Started!"
	task.wait(2)

	-- Active Round
	for i = ROUND_TIME, 1, -1 do
		statusValue.Value = "Time Left: " .. i
		task.wait(1)
	end

	-- Round End
	statusValue.Value = "Round Over!"
	task.wait(3)
end
