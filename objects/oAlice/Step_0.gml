/// @description Update Physics

getControls(controllerSlot);

if(!global.paused && !global.hitPause)
{
	image_speed = 1;

	// X Movement
	moveDir = rightKey - leftKey;
	// Get my face
	if (moveDir != 0 && !slashing && !dashing)
		face = moveDir;

	// Get XSpd
	if(xSpd == 0 && moveDir != 0 && !slashing && !dashing)
		image_index = 0;
		
	if(dashing && moveDir == 0)
		moveDir = dashDir;
	xSpd = moveDir * moveSpd;

	// X collision
	var _subPixel = .1;
	if (place_meeting(x + xSpd,y,oWall))
	{
		// Check if there is a slope to go up
		if (!place_meeting(x + xSpd, y - abs(xSpd)-1,oWall))
		{
			while(place_meeting(x + xSpd, y, oWall))
			{
				y -= _subPixel;	
			}
		}
		// Ceiling slopes, otherwise "No slope" mode
		else
		{
			// Ceiling slopes
			if(!place_meeting(x + xSpd, y + abs(xSpd) + 1, oWall))
			{
				while (place_meeting(x + xSpd, y, oWall))
				{
					y += _subPixel;
				}
			}
			// No slope
			else
			{
				// Scoot up to wall
				var _pixelCheck = _subPixel * sign(xSpd);
				while (!place_meeting(x + _pixelCheck,y,oWall))
				{
					x += _pixelCheck;	
				}
	
				// "Collide"
				xSpd = 0;
			}
		}
	}

	// Go down slopes
	if (ySpd >= 0 && !place_meeting(x + xSpd, y + 1, oWall) && place_meeting(x + xSpd, y + abs(xSpd) + 1, oWall))
	{
		while (!place_meeting(x + xSpd, y + _subPixel, oWall))
		{
			y += _subPixel;
		}
	}
		
	// Move
	x += xSpd;

	// Y Movement
	// Gravity
	if(coyoteHangTimer > 0)
	{
		coyoteHangTimer--;
	}
	else
	{
		ySpd += grav;
		SetOnGround(false);
	}

	// Reset jumping variables
	if(onGround)
	{
		jumpCount = 0;
		coyoteJumpTimer = coyoteJumpFrames;
	}
	else
	{
		coyoteJumpTimer--;
		if (jumpCount == 0 && coyoteJumpTimer <= 0)
		{
			jumpCount = 1;	
		}
	}

	// Check if on ground
	if(place_meeting(x,y+1,oWall))
	{
		SetOnGround();
	}
	else
	{
		airborne = true;
	}

	// Initiate Jump
	if(jumpKeyBuffered && jumpCount < jumpMax)
	{
		// Reset Buffer
		jumpKeyBuffered = false;
		jumpKeyBufferTimer = 0;
	
		jumpCount++;
		
		if(stabbing)
			jumpedOutOfDash = true;
	
		ySpd = jspd;
		SetOnGround(false);
		
		audio_play_sound(snd_Jump,5,false);
	}

	// Variable Jump Height
	if ((ySpd < 0 && !jumpKey) /*|| (ySpd < 0 && dashedInAir)*/) //if you're moving upwards in the air but not holding down jump
	{
		ySpd *= 0.85; //essentially, divide your vertical speed
	}

	// Cap falling speed
	if (ySpd > termVel)
	{
		ySpd = termVel;	
	}

	// Y Collision
	var _subPixel = .1;
	if (place_meeting(x,y + ySpd,oWall))
	{
		// Scoot up to wall
		var _pixelCheck = _subPixel * sign(ySpd);
		while (!place_meeting(x, y + _pixelCheck, oWall))
		{
			y += _pixelCheck;	
		}
	
		// Bonk code
		if(ySpd < 0)
		{
			ySpd *= 0.85;
		}
	
		// "Collide"
		ySpd = 0;
	}
	
	if(airDash || (stabbing && !jumpedOutOfDash))
		ySpd = 0;

	y += ySpd;
	
	// Animation cancel into stab or dash
	if(superKeyBuffered && (!slashing || canSpawnHitbox) && !dashing && canAirDash)
	{	
		if(airborne)
			canAirDash = false;
			dashedInAir = true;
			
		var _enemy = instance_place(x+(face*20),y,oEnemy)
		var _target = instance_place(x+(face*20),y,oTarget);
		
		if(_enemy)
		{
			// Stab right here
			if(_enemy.shieldBroken)
			{
				slashing = false;
				canAirDash = true;
				
				canSlash = -1;
				alarm[0] = -1;
				if(instance_exists(oEnemy)) oEnemy.canHit = true;
				if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
				if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
				if(instance_exists(oStabHitbox)) instance_destroy(oStabHitbox);
				if(instance_exists(oStabHitboxLeft)) instance_destroy(oStabHitboxLeft);
				if(instance_exists(oStabHitboxDown)) instance_destroy(oStabHitboxDown);
				canSpawnHitbox = false;
			
				PlayRandomSwordSound();
				slashing = true;
				stabbing = true;
				alarm[0] = room_speed * 0.05;
				canSlash = attackCooldown;
				image_index = 0;
			}
			else if(_target)
			{
				slashing = false;
				canAirDash = true;
				
				canSlash = -1;
				alarm[0] = -1;
				if(instance_exists(oEnemy)) oEnemy.canHit = true;
				if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
				if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
				if(instance_exists(oStabHitbox)) instance_destroy(oStabHitbox);
				if(instance_exists(oStabHitboxLeft)) instance_destroy(oStabHitboxLeft);
				if(instance_exists(oStabHitboxDown)) instance_destroy(oStabHitboxDown);
				canSpawnHitbox = false;
			
				PlayRandomSwordSound();
				slashing = true;
				stabbing = true;
				alarm[0] = room_speed * 0.05;
				canSlash = attackCooldown;
				image_index = 0;
			
				x = _target.x - (4 * face);
				y = _target.y - 8;
		
				SetOnGround(false);
				stabDown = true;
			}
			// Otherwise, dash forward
			else
			{
				var _speedValue = 4;
				dashing = true;
				dashDir = face;
				dashOver = false;
				moveSpd = _speedValue;
				if(rightKey)
				{
					xSpd = _speedValue;
				}
				else if(leftKey)
				{
					xSpd = -_speedValue;
				}
				else
				{
					xSpd = _speedValue * sign(face);
				}
				dashVFX = instance_create_layer(x,y,"VFX",oDashVFX);
				if (face == -1) dashVFX.image_xscale = -1;
				if(rightKey)
				{
					for(var i = 0; i < 5; i++)
					{
						instance_create_layer(x-8,y+2,"VFX",oDashDustVFXLeft);
					}
				}
				else if(leftKey)
				{
					for(var i = 0; i < 5; i++)
					{
						instance_create_layer(x+8,y+2,"VFX",oDashDustVFXRight);
					}
				}
				alarm[1] = room_speed * 0.3;
				dashParticles = instance_create_layer(x,y,"Instances",oPlayerDashParticle);
				alarm[2] = room_speed * 0.05;
				if (airborne)
				{
					airDash = true;
				}
				audio_play_sound(snd_Dash,5,false);
			}
		}
		else
		{
			var _speedValue = 4;
			dashing = true;
			dashDir = face;
			dashOver = false;
			moveSpd = _speedValue;
			if(rightKey)
			{
				xSpd = _speedValue;
			}
			else if(leftKey)
			{
				xSpd = -_speedValue;
			}
			else
			{
				xSpd = _speedValue * sign(face);
			}
			dashVFX = instance_create_layer(x,y,"VFX",oDashVFX);
			if (face == -1) dashVFX.image_xscale = -1;
			if(rightKey)
			{
				for(var i = 0; i < 5; i++)
				{
					instance_create_layer(x-8,y+2,"VFX",oDashDustVFXLeft);
				}
			}
			else if(leftKey)
			{
				for(var i = 0; i < 5; i++)
				{
					instance_create_layer(x+8,y+2,"VFX",oDashDustVFXRight);
				}
			}
			alarm[1] = room_speed * 0.3;
			dashParticles = instance_create_layer(x,y,"Instances",oPlayerDashParticle);
			alarm[2] = room_speed * 0.05;
			if (airborne)
			{
				airDash = true;
			}
			audio_play_sound(snd_Dash,5,false);
		}
		
		// Reset Buffer
		superKeyBuffered = false;
		superKeyBufferTimer = 0;
	}
	
	canSlash--;
	
	// Changes while dashing
	if(dashing)
	{	
		if(airborne)
		{
			moveSpd -= 0.035;
			if(moveSpd < oldMoveSpd) moveSpd = oldMoveSpd;
		}
		
		var _enemy = instance_place(x+(face*20),y,oEnemy)
		var _target = instance_place(x+(face*20),y,oTarget);
		
		if(_enemy)
		{
			// End early and stab if you hit an enemy or target
			if(_enemy.shieldBroken)
			{
				slashing = false;	
				canAirDash = true;
			
				canSlash = -1;
				alarm[0] = -1;
				if(instance_exists(oEnemy)) oEnemy.canHit = true;
				if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
				if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
				if(instance_exists(oStabHitbox)) instance_destroy(oStabHitbox);
				if(instance_exists(oStabHitboxLeft)) instance_destroy(oStabHitboxLeft);
				if(instance_exists(oStabHitboxDown)) instance_destroy(oStabHitboxDown);
				canSpawnHitbox = false;
			
				dashOver = true;
				dashing = false;
				airDash = false;
				instance_destroy(dashParticles);
			
				PlayRandomSwordSound();
				slashing = true;
				stabbing = true;
				alarm[0] = room_speed * 0.05;
				canSlash = attackCooldown;
				image_index = 0;
			}
		}
		else if(_target)
		{
			slashing = false;	
			canAirDash = true;
			
			x = _target.x - (4 * face);
			y = _target.y - 8;
		
			SetOnGround(false);
			stabDown = true;
			
			canSlash = -1;
			alarm[0] = -1;
			if(instance_exists(oEnemy)) oEnemy.canHit = true;
			if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
			if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
			if(instance_exists(oStabHitbox)) instance_destroy(oStabHitbox);
			if(instance_exists(oStabHitboxLeft)) instance_destroy(oStabHitboxLeft);
			if(instance_exists(oStabHitboxDown)) instance_destroy(oStabHitboxDown);
			canSpawnHitbox = false;
			
			dashOver = true;
			dashing = false;
			airDash = false;
			instance_destroy(dashParticles);
			
			PlayRandomSwordSound();
			slashing = true;
			stabbing = true;
			alarm[0] = room_speed * 0.05;
			canSlash = attackCooldown;
			image_index = 0;
		}
		
		// End early if you hold back
		if((moveDir == 1 && dashDir == -1) || (moveDir == -1 && dashDir == 1))
		{
			dashOver = true;
		}
	}
	else
	{
		moveSpd = oldMoveSpd;
	}
	
	// End Dash
	if(dashOver)
	{
		// If an air dash, stop immediately
		if(airDash)
		{
			dashing = false;
			airDash = false;
			instance_destroy(dashParticles);
		}
		// Otherwise end when touching the ground or holding a different direction
		else
		{
			if(!airborne || moveDir != dashDir)
			{
				dashing = false;
				airDash = false;
				instance_destroy(dashParticles);
			}
		}
	}

	// Attack
	if((!slashing || canSpawnHitbox) && attackKeyBuffered && canSlash < 0)
	{
		// Reset Buffer
		attackKeyBuffered = false;
		attackKeyBufferTimer = 0;
		
		// Progress combo
		alarm[3] = -1;
		combo++;
		if(combo > 2)
			combo = 0;
			
		canSlash = -1;
		alarm[0] = -1;
		if(instance_exists(oEnemy)) oEnemy.canHit = true;
		if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
		if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
		if(instance_exists(oStabHitbox)) instance_destroy(oStabHitbox);
		if(instance_exists(oStabHitboxLeft)) instance_destroy(oStabHitboxLeft);
		if(instance_exists(oStabHitboxDown)) instance_destroy(oStabHitboxDown);
		canSpawnHitbox = false;
		
		PlayRandomSwordSound();
		slashing = true;
		alarm[0] = room_speed * 0.1;
		canSlash = attackCooldown;
		image_index = 0;
	}
	
	// Attack hitbox
	if(slashing && canSpawnHitbox)
	{
		if(stabbing)
		{
			if(stabDown)
			{
				if(face == 1)
				{
					if(!instance_exists(oStabHitboxDown))
					{
						instance_create_layer(x,y,"Instances",oStabHitboxDown);
					}
				}
				else if(face == -1)
				{
					if(!instance_exists(oStabHitboxDown))
					{
						instance_create_layer(x,y,"Instances",oStabHitboxDown);
					}
				}
			}
			else
			{
				if(face == 1)
				{
					if(!instance_exists(oStabHitbox))
					{
						instance_create_layer(x,y,"Instances",oStabHitbox);
					}
				}
				else if(face == -1)
				{
					if(!instance_exists(oStabHitboxLeft))
					{
						instance_create_layer(x,y,"Instances",oStabHitboxLeft);
					}
				}
			}
		}
		else
		{
			if(face == 1)
			{
				if(!instance_exists(oSlashHitbox))
				{
					instance_create_layer(x,y,"Instances",oSlashHitbox);
				}
			}
			else if(face == -1)
			{
				if(!instance_exists(oSlashHitboxLeft))
				{
					instance_create_layer(x,y,"Instances",oSlashHitboxLeft);
				}
			}
		}
	}
	
	// Switch
	if(switchKeyPressed && !slashing)
	{
		for(var i = 0; i < 20; i++)
		{
			instance_create_layer(x,y-8,"VFX",oParticleExplode);
		}
		
		newPlayer = instance_create_layer(x,y,"Instances",oBlitz);	
		newPlayer.xSpd = xSpd;
		newPlayer.ySpd = ySpd;
		newPlayer.face = face;
		newPlayer.controllerSlot = controllerSlot;
		audio_play_sound(snd_Switch,5,false);
		if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
		if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
		instance_destroy();
	}
}
else
{
	image_speed = 0;
	alarm[0]++;
	alarm[1]++;
	alarm[2]++;
	alarm[3]++;
}

// Sprite Control
if(abs(xSpd) > 0)
{	
	if(dashing)
		sprite_index = dashSpr;
	else if(stabbing)
		if(stabDown)
			sprite_index = stabDownSpr;
		else
			sprite_index = stabSpr;
	else if(slashing)
		switch(combo)
		{
			case 0:
				sprite_index = slashSpr;
				break;
			case 1:
				sprite_index = slash2Spr;
				break;
			case 2:
				sprite_index = slash3Spr;
				break;
		}
	else if(landing)
		sprite_index = landSpr;	
	else
		sprite_index = runSpr;	
}
if(xSpd == 0)
{
	if(dashing)
		sprite_index = dashSpr;
	else if(stabbing)
		if(stabDown)
			sprite_index = stabDownSpr;
		else
			sprite_index = stabSpr;
	else if(slashing)
		switch(combo)
		{
			case 0:
				sprite_index = slashSpr;
				break;
			case 1:
				sprite_index = slash2Spr;
				break;
			case 2:
				sprite_index = slash3Spr;
				break;
		}
	else if(landing)
		sprite_index = landSpr;	
	else
		sprite_index = idleSpr;
}
if(!onGround)
{
	if(dashing)
		sprite_index = dashSpr;
	else if(stabbing)
		if(stabDown)
			sprite_index = stabDownSpr;
		else
			sprite_index = stabSpr;
	else if(slashing)
		switch(combo)
		{
			case 0:
				sprite_index = slashSpr;
				break;
			case 1:
				sprite_index = slash2Spr;
				break;
			case 2:
				sprite_index = slash3Spr;
				break;
		}
	else
		if(ySpd > 0)
			sprite_index = fallSpr;
		else
			sprite_index = jumpSpr;
}