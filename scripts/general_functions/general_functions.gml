function controlsSetup()
{
	jumpBufferTime = 10;
	
	jumpKeyBuffered = 0;
	jumpKeyBufferTimer = 0;
	
	superBufferTime = 20;
	
	superKeyBuffered = 0;
	superKeyBufferTimer = 0;
	
	attackBufferTime = 5;
	
	attackKeyBuffered = 0;
	attackKeyBufferTimer = 0;
	
	deadZone = 0.2;
}

function getControls(_slot = -1)
{
	// Get Inputs
	// Keyboard
	if(_slot == -1)
	{
		global.controller = 0;
		
		// Directional Inputs
		rightKey = keyboard_check(vk_right) || keyboard_check(ord("D"));
		leftKey = keyboard_check(vk_left) || keyboard_check(ord("A"));
	
		// Action Inputs
		jumpKeyPressed = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("P")) || keyboard_check_pressed(ord("Z"));
		jumpKey = keyboard_check(vk_space) || keyboard_check(ord("P")) || keyboard_check(ord("Z"));
		attackKey = keyboard_check(ord("O")) || keyboard_check(ord("X")) || mouse_check_button(mb_left);
		attackKeyPressed = keyboard_check_pressed(ord("O")) || keyboard_check_pressed(ord("X")) || mouse_check_button_pressed(mb_left);
		superKeyPressed = keyboard_check_pressed(ord("I")) || keyboard_check_pressed(ord("C")) || keyboard_check_pressed(vk_lshift) || mouse_check_button_pressed(mb_right); 
		switchKeyPressed = keyboard_check_pressed(ord("U")) || keyboard_check_pressed(ord("V")) || keyboard_check_pressed(ord("Q"));
		pauseKeyPressed = keyboard_check_pressed(vk_escape);
	}
	// Controller
	else
	{
		// Directional Inputs
		rightKey = 0;
		leftKey = 0;
	
		if(gamepad_button_check(_slot,gp_padl) || gamepad_axis_value(_slot,gp_axislh) < -deadZone)
		{
			leftKey = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check(_slot,gp_padr) || gamepad_axis_value(_slot,gp_axislh) > deadZone)
		{
			rightKey = true;
			global.controller = 1;
		}
	
		// Action Inputs
		jumpKeyPressed = 0;
		jumpKey = 0;
		attackKey = 0;
		attackKeyPressed = 0;
		superKeyPressed = 0;
		switchKeyPressed = 0;
		pauseKeyPressed = 0;
	
		if(gamepad_button_check_pressed(_slot,gp_face1))
		{
			jumpKeyPressed = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check(_slot,gp_face1))
		{
			jumpKey = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check(_slot,gp_face3))
		{
			attackKey = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check_pressed(_slot,gp_face3))
		{
			attackKeyPressed = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check_pressed(_slot,gp_face2) || gamepad_button_check_pressed(_slot,gp_shoulderrb))
		{
			superKeyPressed = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check_pressed(_slot,gp_shoulderr))
		{
			switchKeyPressed = true;
			global.controller = 1;
		}
	
		if(gamepad_button_check_pressed(_slot,gp_start))
		{
			pauseKeyPressed = true;
			global.controller = 1;
		}
	}
	
	// Jump Key Buffering
	if(jumpKeyPressed)
	{
		jumpKeyBufferTimer = jumpBufferTime;	
	}
	if(jumpKeyBufferTimer > 0)
	{
		jumpKeyBuffered = 1;
		jumpKeyBufferTimer--;
	}
	else
	{
		jumpKeyBuffered = 0;	
	}
	
	// Super Key Buffering
	if(superKeyPressed)
	{
		superKeyBufferTimer = superBufferTime;	
	}
	if(superKeyBufferTimer > 0)
	{
		superKeyBuffered = 1;
		superKeyBufferTimer--;
	}
	else
	{
		superKeyBuffered = 0;	
	}
	
	// Attack Key Buffering
	if(attackKeyPressed)
	{
		attackKeyBufferTimer = attackBufferTime;	
	}
	if(attackKeyBufferTimer > 0)
	{
		attackKeyBuffered = 1;
		attackKeyBufferTimer--;
	}
	else
	{
		attackKeyBuffered = 0;	
	}
}