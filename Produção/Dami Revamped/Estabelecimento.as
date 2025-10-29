package 
{
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.display.MovieClip;
	import flash.display.Bitmap;
	import flash.text.TextField;
	import flash.text.TextFormat;
	import flash.text.Font;
	import fl.motion.Color;
	import flash.text.TextFieldAutoSize;
	import flash.display.Sprite;
	import flash.media.Sound;
	import flash.media.SoundChannel;
	import flash.events.TimerEvent;
	import flash.utils.Timer;
	import flash.external.ExternalInterface;

	// Edwyn
	// Classe Estabelecimento: informacoes e acoes dos estabelecimentos
	public class Estabelecimento extends MovieClip
	{
		var E_x:int;// Posicao X do estabelecimento
		var E_y:int;// Posicao Y do estabelecimento
		var E_width:int;// Largura do estabelecimento
		var E_height:int;// Altura do estabelecimento
		var E_tipo:int;// Tipo do estabelecimento: 1 - Comida, 2 - Energia, 3 - Sono, 4 - Livro
		var E_personagem:Personagem;// Personagem associado ao estabelecimento, para que as acoes sejam empregadas
		var E_cenario:MovieClip;// Cenario em que o personamgem se encontra para que alteracoes, como popup e outros, sejam efetuadas
		var E_popup:MovieClip;// Popup mostrado em acoes no estabelecimento

		//Porfirio
		var myTimer:Timer;
		var popupTimer:Timer;
		var barra:barradeCarregar;
		var aux:int = 0;
		var runningBar:Boolean = false;
		var clickou:String = "nao";

		//Teresa
		var popupSound:Sound = new Popup_sound();

		// Construtor
		public function Estabelecimento(_x_:int, _y_:int, _width_:int, _height_:int, _tipo_:int, _personagem_:Personagem, _cenario_:MovieClip)
		{
			this.E_x = _x_;
			this.E_y = _y_;
			this.E_width = _width_;
			this.E_height = _height_;
			this.E_tipo = _tipo_;
			this.E_personagem = _personagem_;
			this.E_cenario = _cenario_;

			// Inicializar a area do estabelecimento
			this.executarMouseOut(null);
			// Adiciona listener para o clique: executa acao
			this.addEventListener(MouseEvent.CLICK, iniciar);

			// Seleciona popup a ser exibido de acordo com o tipo do estabelecimento
			switch (this.E_tipo)
			{
				case 1 :
					this.E_popup = new PopUpFome();
					break;
				case 2 :
					this.E_popup = new PopUpAcademia();
					break;
				case 3 :
					this.E_popup = new PopUpSono();
					break;
				case 4 :
					this.E_popup = new PopUpEstudo();
					break;
			}
			
			// Configuracoes do popup
			this.E_popup.x = 138;
			this.E_popup.y = 81;
			this.E_popup.width = 500;
			this.E_popup.height = 307;
		}

		// Acao executada pelo listener do estabelecimento
		private function executarTarefa(event:Event)
		{
			popupSound.play();

			//quando clickar no cenario o popup some
			this.E_cenario.addEventListener(MouseEvent.CLICK, retirarPopUp);

			switch (this.E_tipo)
			{
				case 1 :
					this.Comer();
					break;
				case 2 :
					this.Malhar();
					break;
				case 3 :
					this.Domir();
					break;
				case 4 :
					this.Estudar();
					break;
			}
		}

		// Acao executada pelo listener do popup: Fecha popup
		private function retirarPopUp(event:Event)
		{
			popupTimer.stop();
			var c:MovieClip = new MovieClip();
			if (this.E_cenario.contains(this.E_popup))
			{
				var index:int = this.E_cenario.getChildIndex(this.E_popup);
				this.E_cenario.removeChildAt(index);
			}
		}

		// Acao executada pelo estabelecimento do tipo 1;
		private function Comer():void
		{
			this.E_personagem.reduzirDinheiro(Math.floor(Math.random()*10)+5);
			this.E_cenario.dinheiro_Personagem.text = "R$: "+E_personagem.getDinheiro();
			// Reduz a fome da personagem
			this.E_personagem.reduzirFome(-35);
			// Aciona popup;
			this.E_cenario.addChild(this.E_popup);
			// Modifica posicao do mouse: coloca na frente;
			this.E_cenario.colocarCursorAFrente();
			// Recebe atualizacoes do servidor;
			Servidor.atualizarStatus(this.E_personagem, this.E_cenario);
		}
		// Acao executada pelo estabelecimento do tipo 3;
		private function Domir():void
		{
			this.E_personagem.reduzirDinheiro(Math.floor(Math.random()*15)+5);
			this.E_cenario.dinheiro_Personagem.text = "R$: "+E_personagem.getDinheiro();
			// Reduz o sono da personagem
			this.E_personagem.reduzirSono(-50);
			// Aciona popup;
			this.E_cenario.addChild(this.E_popup);
			// Modifica posicao do mouse: coloca na frente;
			this.E_cenario.colocarCursorAFrente();
			// Recebe atualizacoes do servidor;
			Servidor.atualizarStatus(this.E_personagem, this.E_cenario);
		}
		// Acao executada pelo estabelecimento do tipo 2;
		private function Malhar():void
		{
			this.E_personagem.reduzirDinheiro(Math.floor(Math.random() * 10) + 5);
			this.E_cenario.dinheiro_Personagem.text = "R$: "+E_personagem.getDinheiro();
			// Aumenta a fome da personagem
			this.E_personagem.reduzirFome(15);
			// Aumenta o sono da personagem;
			this.E_personagem.reduzirSono(15);
			// Aumenta a força da personagem;
			this.E_personagem.reduzirForca(-1*(Math.floor(Math.random()*9)+1));
			// Aciona popup;
			this.E_cenario.addChild(this.E_popup);
			// Modifica posicao do mouse: coloca na frente;
			this.E_cenario.colocarCursorAFrente();
			// Recebe atualizacoes do servidor;
			Servidor.atualizarStatus(this.E_personagem, this.E_cenario);
		}
		private function Estudar():void
		{
			// Lança msg no mural do facebook
			ExternalInterface.call("publishToWall", "Junior Achievement", "Conheça também a Junior Achievement!", "http://www.ja.org", "");
			
			this.E_personagem.aumentarDinheiro(10);
			this.E_cenario.dinheiro_Personagem.text = "R$: "+E_personagem.getDinheiro();
			// Aumenta a fome da personagem
			this.E_personagem.reduzirFome(10);
			// Aumenta o sono da personagem;
			this.E_personagem.reduzirSono(20);
			// Aumenta a inteligência da personagem;
			this.E_personagem.reduzirInteligencia(-1*(Math.floor(Math.random()*9)+1));
			// Aciona popup;
			this.E_cenario.addChild(this.E_popup);
			// Modifica posicao do mouse: coloca na frente;
			this.E_cenario.colocarCursorAFrente();
			// Recebe atualizacoes do servidor;
			Servidor.atualizarStatus(this.E_personagem, this.E_cenario);
		}

		// Deslocar o estabelecimento;
		// Usada no deslocamento da personagem
		// @parametro desloc: modulo do deslocamento a ser realizado
		public function alterar_x(desloc:int):void
		{
			this.E_x += desloc;
			this.executarMouseOut(null);
		}

		// Retorna o tipo do estabelecimento
		public function getTipo():int
		{
			return this.E_tipo;
		}

		// Inicializa a area do estabelecimento
		// Area clicavel
		private function executarMouseOut(event:Event):void
		{
			this.graphics.clear();
			this.graphics.beginFill(0x000000,.0);
			this.graphics.drawRect(this.E_x,this.E_y,this.E_width,this.E_height);
			this.graphics.endFill();
		}

		//Porfirio
		function iniciar(e: MouseEvent):void
		{
			// NOVO - EDWYN - 13/07
			if ((this.E_personagem.x > this.E_x) && (this.E_personagem.x < this.E_x+this.E_width) && !this.E_cenario.bloqueio)
			{
				aux = 0;
			}
			else
			{
				aux = 1;
				this.E_cenario.mousePosition(null);
			}
			// NOVO

			if ((runningBar == false) && (aux == 0))
			{
				barra= new barradeCarregar();
				barra.x = 290;
				barra.y = 266;
				barra.width = 130;
				barra.height = 23;
				addChild(barra);

				myTimer = new Timer(40,30);
				myTimer.addEventListener(TimerEvent.TIMER, timerListener);
				myTimer.addEventListener(TimerEvent.TIMER_COMPLETE, timerComplete);
				runningBar = true;
				myTimer.start();
			}
		}

		function timerComplete(e: TimerEvent):void
		{
			this.graphics.clear();
			
			if (barra!=null)
			{
				removeChild(barra);
			}

			runningBar = false;

			// popup some apos 5 segundos 
			popupTimer = new Timer(5000,1);
			popupTimer.addEventListener(TimerEvent.TIMER_COMPLETE, retirarPopUp);
			popupTimer.start();
			executarTarefa(null);
		}

		function timerListener(e:TimerEvent):void
		{
			this.graphics.beginFill(0xF15A27);
			this.graphics.drawRect(292,245,14+ aux ,20);
			aux +=  4;
		}
	}
}