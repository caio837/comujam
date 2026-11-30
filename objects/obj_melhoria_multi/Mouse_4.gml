if (nivel == 0 && global.dinheiro <= -100)
{
	obj_moeda.multiplicador = 2;
	nivel = 1;
	sprite_index = spr_melhoria2;
	global.dinheiro += 100;
	audio_play_sound(snd_1, 1, false);
}

if (nivel == 1 && global.dinheiro <= -300)
{
	obj_moeda.multiplicador = 3;
	nivel = 2;
	sprite_index = spr_melhoria3;
	global.dinheiro += 300;
	audio_play_sound(snd_1, 1, false);
}
if (nivel == 2 && global.dinheiro <= -500)
{
	obj_moeda.multiplicador = 5;
	nivel = 3;
	sprite_index = spr_melhoria4;
	global.dinheiro += 500;
	audio_play_sound(snd_1, 1, false);
}
if (nivel == 3 && global.dinheiro <= -5000)
{
	obj_moeda.multiplicador = 10;
	nivel = 4;
	sprite_index = spr_melhoria5;
	global.dinheiro += 5000;
	audio_play_sound(snd_1, 1, false);
}
if (nivel == 4 && global.dinheiro <= -10000)
{
	obj_moeda.multiplicador = 81945718957239472895457456151378147589758157314;
	nivel = 5;
	global.dinheiro += 10000;
	audio_play_sound(snd_1, 1, false);
}
