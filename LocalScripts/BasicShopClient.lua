local button = script.Parent
local debounce = false

button.MouseButton1Click:Connect(function()
	if debounce then return end
	debounce = true

	-- Example: print click and show feedback
	print("Shop item clicked:", button.Name)
	local originalText = button.Text
	button.Text = "Selected!"

	-- Fire a RemoteEvent here to let the server handle the actual purchase

	task.wait(1)
	button.Text = originalText
	debounce = false
end)
