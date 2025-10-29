package 
{
	/**
	 * Funções Auxiliares
	 * @author Victor Nogueira
	 */
	public class Auxiliar
	{
		/**
		 * Gera um valor inteiro aleatório dentro do intervalo especificado.
		 * @param	valorMin
		 * @param	valorMax
		 * @return	Valor inteiro aleatório
		 */
		public static function aleatorio(valorMin:int, valorMax:int):int
		{
			var valor:int = valorMin + Math.floor(Math.random() * (1 + valorMax - valorMin));
			return valor;
		}
	}
}