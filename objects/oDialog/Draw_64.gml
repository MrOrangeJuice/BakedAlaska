//render textboax background
draw_sprite_ext(textboxSprite, 0, posX, posY, textboxWidth/spriteWidth, textboxHeight/spriteHeight, 0, c_white, 1);

//text scroll
if (textDrawIndex < dialogLengths[dialogIndex])
{
	textDrawIndex += textSpeed;
	textDrawIndex = clamp(textDrawIndex, 0, dialogLengths[dialogIndex]);
}

//render text
draw_set_colour(c_black);
var textToRender = string_copy(dialog[dialogIndex], 0, textDrawIndex);
draw_text_ext(posX + padding, posY + padding, textToRender, lineHeight, lineWidth);
draw_set_colour(c_white);