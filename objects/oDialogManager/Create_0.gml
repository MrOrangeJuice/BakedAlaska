//read in all dialog for the selected language
dialogDict = [""];
dialogFile = file_text_open_read(working_directory + "\languages\\en\\testdialog.csv");
loadIndex = 0;
while (!file_text_eof(dialogFile))
{
	dialog = file_text_readln(dialogFile);
	dialog = string_trim_end(dialog);
	dialogDict[loadIndex++] = dialog;
}
file_text_close(dialogFile);

//make a function to allow other things to create dialog instances
function instantiateDialog(dialogIndex)
{
	instance_create_layer(0, 0, "Instances", oDialog, {myDialog: dialogDict[dialogIndex]});
}
