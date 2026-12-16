 
 
 
 
 // iniciando as variaveis
 
 vel = 4
 
 // lerp 
 vel_x = 0
 vel_y = 0 
 
 
 // timer
 timer = 0
 tempo = 10
 
 // mundanca de level
 level_up = 1
 
 
 
 
 
 
 // --  iniciando os metodos do player
 
 // metodo de controle do player
 
controle_player = function()

{
	// pegando as  teclas 
	var _cima, _baixo, _dire, _esq, _atirar;
		
	// atribuindo a tecla ao inputs
	_cima = keyboard_check(ord("W"))
	_baixo = keyboard_check(ord("S"))
	_dire = keyboard_check(ord("D"))
	_esq = keyboard_check(ord("A"))
	
	_atirar = keyboard_check(vk_space) 
	
	
	
	// movimentacao basica  x, y
	 var  _velh = (_dire - _esq)* vel 
	
	 var  _velv = (_baixo - _cima)* vel 
	
	
	// aplicando suavizacao de parada ao eixo x
	
	// 1  -  fazendo que assim que roda 
		vel_x = lerp(vel_x,_velh, 0.1)
		
			x += vel_x
	
	
	// aplicando suavizacao para o eixo Y
	
	vel_y = lerp(vel_y,_velv, 0.1)
		
			y += vel_y
	
	// aplicando colisao para o eixo x usando clamp
	
	x = clamp(x,sprite_width/2, room_width - sprite_width/2)
	
			// aplicando colisao para o eixo y usando clamp
	
				y = clamp(y,sprite_height/2, room_height - sprite_height/2)
	
	
	
	
	// aplicando o timer 
	timer--
	
	
	// mecanica de tiro 
	// 1 - limitando o tiro = so posso atirar assim que o timer chegar a zero 
	// 2 - mudando de level 
	if _atirar and timer <= 0
	{
		if level_up = 1
			{
			tiro_1()
			}
		
		else if level_up = 2
			{
				tiro_2()
			}
		else if level_up = 3
			{
						tiro_3()
			}
		timer = tempo
	}
	
	
	


	
}

// Metodo do tiro  1 
tiro_1 = function()
{
//  armazenando a ID da instancia criada	
var _tiro = instance_create_layer(x,y,"c_tiro",obj_tiro)	
	

}

// metodo 2 - fazer ele atirar 2 projeteis
tiro_2 = function()
{
	
var _tiro_2 = instance_create_layer(x-10,y,"c_tiro",obj_tiro)

	
_tiro_2 = 	instance_create_layer(x+10,y,"c_tiro",obj_tiro)




}


tiro_3 = function()
{
	
tiro_1()
tiro_2()
	
}

	



