package 
{
	import flash.events.*;
	import flash.net.*;
	import flash.display.MovieClip;
	
	/**
	 * Integração com o webservice.
	 * @author Victor Nogueira
	 */
	public class Servidor
	{
		public static function acao(acaoRequisitada:String, personagem:Personagem):void
		{
			var urlVariables:URLVariables = new URLVariables;
			var urlLoader:URLLoader = new URLLoader;
			var urlRequest:URLRequest = new URLRequest("http://dami.preagames.com.br/webservice.php");
			urlRequest.method = URLRequestMethod.POST;
			
			switch (acaoRequisitada)
			{
				case "salvar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.id;
					urlVariables.nome = personagem.nome;  
					urlVariables.sexo = personagem.sexo;
					urlVariables.energia = personagem.energia;  
					urlVariables.alimentacao = personagem.alimimentacao;  
					urlVariables.forca = personagem.forca;  
					urlVariables.inteligencia = personagem.inteligencia;
					urlVariables.dinheiro = personagem.dinheiro;
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoSalvar);
					urlLoader.load(urlRequest);
					break;
				case "carregar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.id;
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoCarregar);
					urlLoader.load(urlRequest);
					break;
				case "autenticar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.id;
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoAutenticar);
					urlLoader.load(urlRequest);
					break;
				case "cadastrar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.id;
					urlVariables.nome = personagem.nome;  
					urlVariables.sexo = personagem.sexo;
					urlVariables.energia = personagem.energia;  
					urlVariables.alimentacao = personagem.alimimentacao;  
					urlVariables.forca = personagem.forca;  
					urlVariables.inteligencia = personagem.inteligencia;
					urlVariables.dinheiro = personagem.dinheiro;
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoCadastrar);
					urlLoader.load(urlRequest);
					break;
				case "deletar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.id;
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoDeletar);
					urlLoader.load(urlRequest);
					break;
				case "contar" :
					urlVariables.acao = acaoRequisitada;
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoContar);
					urlLoader.load(urlRequest);
					break;
				default :
					break;
			}

			function aoSalvar(evento:Event):void
			{
				if (urlLoader.data)
				{
					trace("Salvar: OK");
				}
				else
				{
					trace("Salvar: ERRO");
				}
			}

			function aoCarregar(evento:Event):void
			{
				if (urlLoader.data)
				{
					var informacao:XML = new XML(urlLoader.data);
					personagem.carregar(informacao);
					personagem.iniciarSalvamentoPeriodico();
					personagem.carregouPersonagem(true);
				}
				else
				{
					personagem.carregouPersonagem(false);
				}
			}

			function aoAutenticar(evento:Event):void
			{
				if (urlLoader.data)// Se o jogador já possui cadastro...
				{
					acao("carregar", personagem);
				}
				else
				{
					personagem.criarPersonagem();
				}
			}

			function aoCadastrar(evento:Event):void
			{
				if (urlLoader.data)
				{
					personagem.iniciarSalvamentoPeriodico();
					trace("Cadastrar: OK");
				}
				else
				{
					trace("Cadastrar: ERRO");
				}
			}

			function aoDeletar(evento:Event):void
			{
				if (urlLoader.data)
				{
					trace("Deletar: OK");
				}
				else
				{
					trace("Deletar: ERRO");
				}
			}

			function aoContar(evento:Event):void
			{
				if (urlLoader.data)
				{
					trace(urlLoader.data);
				}
				else
				{
					trace('Sem retorno...');
				}
			}
		}
	}
}
