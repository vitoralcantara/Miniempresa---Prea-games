package 
{
	import flash.events.Event;
	import flash.net.URLRequest;
	import flash.net.URLLoader;
	//import com.adobe.serialization.json.JSON;
	import flash.display.MovieClip;
	import flash.text.TextField;

	public class Servidor
	{
		public static const urlBase:String = "dami-json.txt";

		public function Servidor()
		{
			// Verificar se o servidor está disponível,
			// caso não esteja, o jogo não inicia.
		}

		public static function tentar(acao:String):void
		{
			var carregador:URLLoader = new URLLoader();
			
			switch (acao)
			{
				case "comer" :
					carregador.addEventListener(Event.COMPLETE, aoComer);
					carregador.load( new URLRequest( Servidor.urlBase /* + url*/) );
					break;
				case "dormir" :
					carregador.addEventListener(Event.COMPLETE, aoDormir);
					carregador.load( new URLRequest( Servidor.urlBase /*+ url*/) );
					break;
			}
			
			function aoComer(evento:Event):void
			{
/*				var informacao:Object = JSON.parse(carregador.data);
				if (informacao.sucesso == "true")
				{
					trace("Dentro de Servidor = Comeu")
					//Personagem.comeu();
					//pegarStatus();
				}
				else
				{
					trace("Dentro de Servidor = Nao Comeu")
					// Avisa que falhou...
				}
*/			}
			
			function aoDormir(evento:Event):void
			{
/*				//var informacao:Object = JSON.decode(carregador.data);
				var informacao:Object = JSON.parse(carregador.data);
				if (informacao.sucesso == "true")
				{
					//Personagem.dormiu();
					//pegarStatus();
				}
				else
				{
					// Avisa que falhou...
				}
*/			}
		}

		public static function atualizarStatus(personagem:Personagem, cenario:MovieClip):void
		{
/*			var carregador:URLLoader = new URLLoader();
			carregador.addEventListener(Event.COMPLETE, aoPegarStatus);
			carregador.load( new URLRequest(Servidor.urlBase + url) );
			
			function aoPegarStatus(evento:Event):void
			{
				var informacao:Object = JSON.parse(carregador.data);
				if (informacao != null)
				{
					//personagem.atualizarStatus(informacao);
*/					cenario.nomePersonagem.text = personagem.getNome();
					cenario.forcaPersonagem.text = "Força: " + personagem.getForca();
					cenario.inteligenciaPersonagem.text = "Intel: " + personagem.getInteligencia();
					cenario.barraSono.mudarTamanho(personagem.getSono());
					cenario.barraFome.mudarTamanho(personagem.getFome());
/*				}
				else
				{
					// Avisa que falhou...
				}
			}
*/		}
	};
}