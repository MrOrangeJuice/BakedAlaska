global.dialogOpen = true;

//textbox vars
textboxWidth = 930;
textboxHeight = 180;
padding = 10;
margin = 30;
lineHeight = 30;
lineWidth = textboxWidth - 2 * padding;
posX = display_get_gui_width() - textboxWidth - margin;
posY = display_get_gui_height() - textboxHeight - margin;
textboxSprite = sDialogBox;
spriteWidth = sprite_get_width(textboxSprite);
spriteHeight = sprite_get_height(textboxSprite);

//load the provided dialog
dialogIndex = 0;
dialog = ["This dialog isn't supposed to be shown! It means the intended text didn't get set properly.", "If you're a player, please submit a bug report and we'll get it fixed, probably."];
if (myDialog != "")
{
	dialog = string_split(myDialog, ",");
	for (i = 0; i < array_length(dialog); i++)
	{
		dialog[i] = string_trim(dialog[i], ["\""]);
		//DONT PUT COMMAS IN THE DIALOG! use the ascii escape instead
		dialog[i] = string_replace_all(dialog[i], "&#44;", ",");
	}
}
dialogLengths = [0];
for (i = 0; i < array_length(dialog); i++)
{
	dialogLengths[i] = string_length(dialog[i]);
}

//text render settings
textDrawIndex = 0;
textSpeed = 1;

//setup controls since this needs player input
controlsSetup();
