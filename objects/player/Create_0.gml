 
 
 
 
 // iniciando as variaveis
 
 vel = 4 
 
 // lerp 
 vel_x = 0
 
 
 
 
 //                                   iniciando os metodos do player
 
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
	
	
	// atribuindo velocidade para o eixo Y
	
	var velhv = (_baixo - _cima)* vel
	
	// usando lerp pra suaviar
 var _xvel = lerp(vel_x,velhv,1)
	
	y += _xvel

	
	
		var velh= (_dire - _esq)* vel
	
	x+= velh

	
	
	
	
	
	
	
	
	
	
	
}
