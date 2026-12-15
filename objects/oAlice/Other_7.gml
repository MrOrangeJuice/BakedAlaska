if(sprite_index == landSpr)
{
	landing = false;
}

if(slashing || stabbing)
{
	if(stabDown)
	{
		jumpKeyBuffered = false;
		jumpKeyBufferTimer = 0;
	
		jumpCount++;
	
		ySpd = jspd * 2;
	}
	
	slashing = false;	
	stabbing = false;
	stabDown = false;
	canSlash = true;
	if(instance_exists(oEnemy)) oEnemy.canHit = true;
	if(instance_exists(oTarget)) oTarget.canHit = true;
	if(instance_exists(oSlashHitbox)) instance_destroy(oSlashHitbox);
	if(instance_exists(oSlashHitboxLeft)) instance_destroy(oSlashHitboxLeft);
	if(instance_exists(oStabHitbox)) instance_destroy(oStabHitbox);
	if(instance_exists(oStabHitboxLeft)) instance_destroy(oStabHitboxLeft);
	if(instance_exists(oStabHitboxDown)) instance_destroy(oStabHitboxDown);
	canSpawnHitbox = false;
	jumpedOutOfDash = false;
	
	alarm[3] = room_speed * 0.5;
}