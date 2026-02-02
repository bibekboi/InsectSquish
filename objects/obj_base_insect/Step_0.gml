/// @description Insect Base step event

if (instance_exists(target_obj)) //Check if target exists in the room
{
	//Calculate distance from the target
	var base_dir_to_target = point_direction(x, y, target_obj.x, target_obj.y);
	
	//Adding erratic movements to the insects
	erratic_time += erratic_speed;
	var erratic_offset = sin(erratic_time)*erratic_amount;
	
	var final_dir_to_target = base_dir_to_target + erratic_offset;
	
	//Set insect to move towards the target with smooth turns
	direction = lerp(direction, final_dir_to_target, turn_smoothness);
	
	//Face towards the target
	image_angle = direction - 90;
}
else
{
	speed = 0;
}
