

// atirando 

instance_create_layer(x,y,"c_inimigos",obj_tiro_inimigo)

// aleatorizando o tempo 
temp = random_range(1,2)

// chamando o alarm novamente 
alarm[0] = game_get_speed(gamespeed_fps) * temp