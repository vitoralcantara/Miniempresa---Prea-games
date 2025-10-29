package 
{
	import flash.display.MovieClip;
	import flash.display.Sprite;
	import flash.events.TimerEvent;
	import flash.media.Sound;
	import flash.media.SoundChannel;
	import flash.utils.Timer;
	
	/**
	 * Personagem do jogador.
	 * @author Edwyn Batista, Victor Nogueira
	 */
	public class Personagem extends Sprite
	{
		// ================
		//    Definições
		// ================
		
		// Propriedades constantes
		private const _largura:int = 50;
		private const _altura:int = 100;
		private const _energiaLimite:int = 100;
		private const _alimimentacaoLimite:int = 100;
		private const _forcaLimite:int = 65000;
		private const _inteligenciaLimite:int = 65000;
		
		// Propriedades variáveis
		private var _id:String;
		private var _nome:String;
		private var _sexo:String;
		private var _energia:int;
		private var _alimimentacao:int;
		private var _forca:int;
		private var _inteligencia:int;
		private var _dinheiro:int;
		
		// Aparencia do personagem
		private var _imagem:Sprite;
		
		// Timer
		private var _salvamentoPeriodico:Timer = new Timer(60000);
		
		//Controlador de objetos do jogo
		private var _jogo:MovieClip;
		
		// Sons
		private var _walkSound:Sound = new Walk_sound();
		private var _walkChannel:SoundChannel = new SoundChannel();
		
		public function Personagem(jogo:MovieClip)
		{
			_energia = Auxiliar.aleatorio(50,100);
			_alimimentacao = Auxiliar.aleatorio(50,100);
			_forca = Auxiliar.aleatorio(10,20);
			_inteligencia = Auxiliar.aleatorio(10,20);
			_dinheiro = Auxiliar.aleatorio(50,100);
			x = 360;
			y = 270;
			_jogo = jogo;
		}
		
		// =============================
		// Funções de ação do personagem
		// =============================
		
		public function comeu():void
		{
			if (_alimimentacao > _alimimentacaoLimite)
				_alimimentacao = _alimimentacaoLimite;
			else
				_alimimentacao += 50;
			
			_dinheiro -= Auxiliar.aleatorio(5,15);
				
			atualizarStatus();
		}
		
		public function dormiu():void
		{
			if (_energia > _energiaLimite)
				_energia = _energiaLimite;
			else
				_energia += 50;
			
			_dinheiro -= Auxiliar.aleatorio(5,20);
			
			atualizarStatus();
		}
		
		public function malhou():void
		{
			if (_forca > _forcaLimite)
				_forca = _forcaLimite;
			else
				_forca += Auxiliar.aleatorio(1, 5);
			
			_dinheiro -= Auxiliar.aleatorio(5,10);
				
			atualizarStatus();
		}
		
		public function estudou():void
		{
			if (_inteligencia > _inteligenciaLimite)
				_inteligencia = _inteligenciaLimite;
			else
				_inteligencia += Auxiliar.aleatorio(1, 5);
			
			_dinheiro += Auxiliar.aleatorio(5,10);
			
			atualizarStatus();
		}
		
		// ========================================
		//  Integração com a interface de usuário
		// ========================================
		
		public function atualizarStatus():void
		{
			_jogo.indicadorForca.text = personagem.forca;
			_jogo.indicadorInteligencia.text = personagem.inteligencia;
			_jogo.indicadorDinheiro.text = personagem.dinheiro;
			_jogo.barraEnergia.scaleX = personagem.energia / personagem.energiaLimite;
			_jogo.barraAlimentacao.scaleX = personagem.alimimentacao / personagem.alimimentacaoLimite;
		}
		
		public function carregouPersonagem(sucesso:Boolean):void
		{
			if (sucesso)
			{
				_jogo.indicadorCarregando.visible = false;
				_jogo.botaoJogar.visible = true;
			}
			else
			{
				// Erro: Não foi possível carregar o personagem.
			}
		}
		
		public function criarPersonagem():void
		{
			_jogo.indicadorCarregando.visible = false;
			_jogo.botaoCriar.visible = true;
		}
		
		// =============================
		//  Integração com o Webservice
		// =============================
		
		public function iniciarSalvamentoPeriodico():void
		{
			_salvamentoPeriodico.addEventListener(TimerEvent.TIMER, salvar);
			_salvamentoPeriodico.start();
		}
		
		private function salvar(e:TimerEvent):void
		{
			Servidor.acao("salvar", this);
		}
		
		public function carregar(informacao:Object)
		{
			_id = informacao.id;
			_nome = informacao.nome;
			_sexo = informacao.sexo;
			_energia = informacao.energia;
			_alimimentacao = informacao.alimimentacao;
			_forca = informacao.forca;
			_inteligencia = informacao.inteligencia;
			_dinheiro = informacao.dinheiro;
		}
		
		// =======================
		//    Getters e Setters
		// =======================
		
		public function get id():String 
		{
			return _id;
		}
		
		public function set id(value:String):void 
		{
			_id = value;
		}
		
		public function get nome():String 
		{
			return _nome;
		}
		
		public function set nome(value:String):void 
		{
			_nome = value;
		}
		
		public function get sexo():String 
		{
			return _sexo;
		}
		
		public function set sexo(value:String):void 
		{
			_sexo = value;
		}
		
		public function get energia():int 
		{
			return _energia;
		}
		
		public function set energia(value:int):void 
		{
			_energia = value;
		}
		
		public function get alimimentacao():int 
		{
			return _alimimentacao;
		}
		
		public function set alimimentacao(value:int):void 
		{
			_alimimentacao = value;
		}
		
		public function get forca():int 
		{
			return _forca;
		}
		
		public function set forca(value:int):void 
		{
			_forca = value;
		}
		
		public function get inteligencia():int 
		{
			return _inteligencia;
		}
		
		public function set inteligencia(value:int):void 
		{
			_inteligencia = value;
		}
		
		public function get dinheiro():int 
		{
			return _dinheiro;
		}
		
		public function set dinheiro(value:int):void 
		{
			_dinheiro = value;
		}
	}
}