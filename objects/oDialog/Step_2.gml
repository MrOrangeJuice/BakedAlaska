getControls();

if (readKeyPressed && textDrawIndex > textSpeed)
{
	if (textDrawIndex < dialogLengths[dialogIndex])
	{
		textDrawIndex = dialogLengths[dialogIndex];
	}
	else if (++dialogIndex >= array_length(dialog))
	{
		global.dialogOpen = false;
		instance_destroy();
	}
	else
	{		
		textDrawIndex = 0;
	}
}