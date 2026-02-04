/// @description Left button pressed

insect_health -= 1;

if (insect_health <= 0)
{
	instance_destroy();	
}