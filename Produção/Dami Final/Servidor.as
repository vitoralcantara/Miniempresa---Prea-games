package 
{
	import flash.events.*;
	import flash.net.*;
	import flash.display.MovieClip;

	public class Servidor
	{
		public static function acao(acaoRequisitada:String, personagem:Personagem, jogo:MovieClip):void
		{
			var urlVariables:URLVariables = new URLVariables;
			var urlLoader:URLLoader = new URLLoader;
			var urlRequest:URLRequest = new URLRequest("http://dami.preagames.com.br/webservice.php");
			urlRequest.method = URLRequestMethod.POST;
			
			switch (acaoRequisitada)
			{
				case "salvar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.getId(); 
					urlVariables.nome = personagem.getNome();  
					urlVariables.sexo = personagem.getSexo();
					urlVariables.energia = personagem.getSono();  
					urlVariables.alimentacao = personagem.getFome();  
					urlVariables.forca = personagem.getForca();  
					urlVariables.inteligencia = personagem.getInteligencia();
					urlVariables.dinheiro = personagem.getDinheiro();
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoSalvar);
					urlLoader.load(urlRequest);
					break;
				case "carregar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.getId();
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoCarregar);
					urlLoader.load(urlRequest);
					break;
				case "autenticar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.getId();
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoAutenticar);
					urlLoader.load(urlRequest);
					break;
				case "cadastrar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.getId(); 
					urlVariables.nome = personagem.getNome();  
					urlVariables.sexo = personagem.getSexo();
					urlVariables.energia = personagem.getSono();  
					urlVariables.alimentacao = personagem.getFome();  
					urlVariables.forca = personagem.getForca();  
					urlVariables.inteligencia = personagem.getInteligencia();
					urlVariables.dinheiro = personagem.getDinheiro();
					urlRequest.data = urlVariables;
					urlLoader.addEventListener(Event.COMPLETE,aoCadastrar);
					urlLoader.load(urlRequest);
					break;
				case "deletar" :
					urlVariables.acao = acaoRequisitada;
					urlVariables.id = personagem.getId();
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
					personagem.atualizarStatus(informacao);
					jogo.nome_Personagem.text = personagem.getNome();
					jogo.forca_Personagem.text = "Força: " + personagem.getForca();
					jogo.inteligencia_Personagem.text = "Intel: " + personagem.getInteligencia();
					jogo.dinheiro_Personagem.text = "$"+personagem.getDinheiro();
					jogo.barraSono.mudarTamanho(personagem.getSono());
					jogo.barraFome.mudarTamanho(personagem.getFome());
				}
				else
				{
					trace("Algo deu errado...");
				}
			}

			function aoAutenticar(evento:Event):void
			{
				if (urlLoader.data)
				{
					trace("Autenticar: OK");
				}
				else
				{
					trace("Autenticar: ERRO");
				}
			}

			function aoCadastrar(evento:Event):void
			{
				if (urlLoader.data)
				{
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
