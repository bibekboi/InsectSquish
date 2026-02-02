/// @description Variables creation

//Scale down image
image_xscale = 0.5;
image_yscale = 0.5;

//Object follow
insect_speed = random_range(1,5);
target_obj = obj_target;
speed = insect_speed

//Object movement
turn_smoothness = 0.1;

//Erratic behaviour
erratic_speed = random_range(0.05,0.25); //How fast direction changes
erratic_time = irandom(360);
erratic_amount = 25; //Maximum angle of deviation