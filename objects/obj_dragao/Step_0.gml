if (falando)
{
	angulo_alvo = 5 * sin(current_time / 250);
}
else
{
	angulo_alvo = 0;	
}

angulo = lerp(angulo, angulo_alvo, velocidade);