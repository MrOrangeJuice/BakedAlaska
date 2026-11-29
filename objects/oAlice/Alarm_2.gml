/// @description Spawn Dash Afterimages

if(dashing)
{
	if(airborne)
	{
		if(face > 0)
		{
			part_particles_create(oPlayerDashParticle.particleSystem,x,y,oPlayerDashParticle.particleTypePlayerJumpFade,1);
		}
		else
		{
			part_particles_create(oPlayerDashParticle.particleSystem,x,y,oPlayerDashParticle.particleTypePlayerJumpReverseFade,1);
		}
		alarm[2] = room_speed * 0.05;
	}
	else
	{
		if(face > 0)
		{
			part_particles_create(oPlayerDashParticle.particleSystem,x,y,oPlayerDashParticle.particleTypePlayerDashFade,1);
		}
		else
		{
			part_particles_create(oPlayerDashParticle.particleSystem,x,y,oPlayerDashParticle.particleTypePlayerDashReverseFade,1);
		}
		alarm[2] = room_speed * 0.05;
	}
}