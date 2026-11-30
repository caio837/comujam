//if (nivel == 0 && global.dinheiro <= -10)
//{
//	obj_moeda.soma = 2;
//	nivel = 1;
//	global.dinheiro += 100;
//}

//if (nivel == 1 && global.dinheiro <= -15)
//{
//	obj_moeda.soma = 3;
//	nivel = 2;
//	global.dinheiro += 300;
//}
//if (nivel == 2 && global.dinheiro <= -20)
//{
//	obj_moeda.soma = 4;
//	nivel = 3;
//	global.dinheiro += 500;
//}
//if (nivel == 3 && global.dinheiro <= -40)
//{
//	obj_moeda.soma = 5;
//	nivel = 4;
//	global.dinheiro += 5000;
//}

if (nivel < array_length(precos))
{
	if (global.dinheiro <= precos[nivel])
	{
		obj_moeda.soma += 1;
		global.dinheiro += custos[nivel];
		nivel++;
		audio_play_sound(snd_1, 1, false);
	}
}
