package  {
	import flash.display.Sprite;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.media.Sound;
	import flash.media.SoundChannel;
	
	// Edwyn
	// Classe Personagem: imagem e informacoes da personagem
	public class Personagem extends Sprite{
		var nomeMasc:Array = ["Miguel", "Davi", "Gabriel", "Arthur", "Lucas", "Matheus", "Pedro", "Guilherme", "Gustavo", "Rafael", "Felipe", "Bernardo", "Nícolas", "João", "Vitor", "Eduardo", "Daniel", "Henrique", "Murilo", "Vinícius", "Samuel", "Leonardo", "Caio", "Heitor", "Isaac", "Lucas", "Thiago", "Bruno", "Carlos", "Luiz", "Breno", "Emanuel", "Hugo", "Yuri", "Benjamin", "Erick", "Fernando", "Joaquim", "André", "Tomas", "Francisco", "Rodrigo", "Igor", "Antônio", "Ian", "Otávio", "Diogo", "Nathan", "Danilo", "Luan", "Alexandre", "Edwyn", "Ricardo", "Raul", "Marcelo", "Julio", "Cesar", "Augusto", "Luiz", "Gustavo", "Giovanni", "Renato", "Diego", "Renan", "Marcos"];
		var nomeFem:Array = ["Júlia", "Sophia", "Isabela", "Maria", "Manuela", "Giovana", "Alice", "Laura", "Luíza", "Beatriz", "Mariana", "Yasmim", "Gabriela", "Clara", "Ana", "Lara", "Letícia", "Nicole", "Sarah", "Vitoria", "Isadora", "Helena", "Lorena", "Larissa", "Heloísa", "Marina", "Melissa", "Fernanda", "Amanda", "Alicia", "Bianca", "Carolina", "Cecilia", "Milena", "Marcela", "Lais", "Natália", "Bruna", "Camila", "Luana", "Catarina", "Olivia", "Mirela", "Sophie", "Stella", "Stefane", "Isabel", "Elisa", "Luna", "Joana", "Mariane", "Barbara", "Juliana", "Raíssa", "Alana", "Caroline", "Eveline", "Débora", "Raquel", "Sabrina", "Maria"];
		var pId:String;		// Id do Jogador
		var pDinheiro:int;	// Dinheiro da personagem
		var pNome:String;	// Nome da personagem
		var pSexo:Boolean;	// Sexo da personagem: True = Masculino; False: Feminino
		var pSono:int;		// Quantidade de Sono da personagem
		var pFome:int;		// Quantidade de Fome da personagem
		var pForca:int;		// Quantidade de Forca da personagem
		var pInteligencia:int;	// Quantidade de Inteligencia da personagem
		var pHeight:int;	// Altura da Imagem da personagem
		var pWidth:int;		// Largura da Imagem da personagem
		var pImage:Sprite;	// Imagem da personagem
		// NOVO - Edwyn - 13/07
		var pMaxSono:int;
		var pMaxFome:int;
		var pMaxForca:int;
		var pMaxInteligencia:int;
		// NOVO - Edwyn - 13/07
		
		//Teresa
		var walkSound:Sound = new Walk_sound();
		var walkChannel:SoundChannel = new SoundChannel();
		
		// Edwyn
		// Construtor
		public function Personagem(id:String, dinheiro:int, ehMacho:Boolean, sono:int, fome:int, forca:int, inteligencia:int, x_:int, y_:int, width_:int, height_:int, maxSono:int, maxFome:int, maxForca:int, maxInteligencia:int) {
			this.pId = id;
			this.pDinheiro = dinheiro;
			this.pSexo = ehMacho;
			// O nome eh definido de acordo com o sexo
			if (ehMacho)
				this.pNome = nomeMasc[Math.floor(Math.random()*(this.nomeMasc.length))];
			else this.pNome = nomeFem[Math.floor(Math.random()*(this.nomeFem.length))];
			this.pSono = sono;
			this.pFome = fome;
			this.pForca = forca;
			this.pInteligencia = inteligencia;
			this.pWidth = width_;
			this.pHeight = height_;
			this.x = x_;
			this.y = y_;
			if (!this.pSexo) this.y -= 5;
			
			// NOVO - Edwyn - 13/07
			this.pMaxFome = maxFome;
			this.pMaxSono = maxSono;
			this.pMaxForca = maxForca;
			this.pMaxInteligencia = maxInteligencia;
			// NOVO - Edwyn - 13/07

			// Inicializa a imagem de acordo com o sexo da personagem.
			// Coloca a imagem da personagem parada
			this.alterarImagem(false,true);
		}
		
		// Edwyn
		// Atualiza as informacoes da personagem de acordo com objeto oriundo do servidor
		// @parametro informacao: objeto oriundo do acesso ao servidor
		public function atualizarStatus(informacao:XML):void{
			this.pNome = informacao.nome;
			if (informacao.sexo == "f")
				this.pSexo = false;
			else if (informacao.sexo == "m")
				this.pSexo = true;
			this.pForca = informacao.forca;
			this.pFome = informacao.alimentacao;
			this.pSono = informacao.energia;
			this.pInteligencia = informacao.inteligencia;
			this.pDinheiro = informacao.dinheiro;
		}
		
		// Edwyn
		// Retorna nome da personagem
		public function getNome():String{
			return this.pNome;
		}
		// Retorna a quantidade de fome da personagem
		public function getFome():int{
			return this.pFome;
		}
		// Retorna a quantidade de sono da personagem
		public function getSono():int{
			return this.pSono;
		}
		// Retorna a quantidade de forca da personagem
		public function getForca():int{
			return this.pForca;
		}
		// Retorna a quantidade de inteligencia da personagem
		public function getInteligencia():int{
			return this.pInteligencia;
		}
		// Retorna o id do jogador
		public function getIdJogador():String{
			return this.pId;
		}
		// Retorna a quantidade de dinheiro da personagem
		public function getDinheiro():int{
			return this.pDinheiro;
		}
		// Retorna o sexo da personagem
		public function getSexo():Boolean{
			return this.pSexo;
		}
		// Retorna o id da personagem
		public function getId():String{
			return this.pId;
		}
		// Reduz a quantidade de dinheiro da personagem
		public function aumentarDinheiro(qtd:int):void{
			this.pDinheiro = Math.max(0, this.pDinheiro+qtd);
		}
		
		// NOVO Edwyn - 13/07
		// Reduz a quantidade de fome da personagem
		public function reduzirFome(qtd:int):void{
			if (qtd > 0)
				this.pFome = Math.max(0,this.pFome-qtd);
			else if (qtd < 0)
				this.pFome = Math.min(this.pMaxFome,this.pFome-qtd);
			if (this.pFome == 0)
				this.pFome = this.pMaxFome;
		}
		// Reduz a quantidade de sono da personagem
		public function reduzirSono(qtd:int):void{
			if (qtd > 0)
				this.pSono = Math.max(0,this.pSono-qtd);
			else if (qtd < 0)
				this.pSono = Math.min(this.pMaxSono,this.pSono-qtd);
			if (this.pSono == 0)
				this.pSono = this.pMaxSono;
		}
		// Reduz a quantidade de forca da personagem
		public function reduzirForca(qtd:int):void{
			if (qtd > 0)
				this.pForca = Math.max(0,this.pForca-qtd);
			else if (qtd < 0)
				this.pForca = this.pForca-qtd;//Math.min(this.pMaxForca,this.pForca-qtd);
		}
		// Reduz a quantidade de inteligencia da personagem
		public function reduzirInteligencia(qtd:int):void{
			if (qtd > 0)
				this.pInteligencia = Math.max(0,this.pInteligencia-qtd);
			else if (qtd < 0)
				this.pInteligencia = this.pInteligencia-qtd;//Math.min(this.pMaxInteligencia,this.pInteligencia-qtd);
		}
		
		public function getMaxForca():int{
			return this.pMaxForca;
		}
		public function getMaxFome():int{
			return this.pMaxFome;
		}
		public function getMaxSono():int{
			return this.pMaxSono;
		}
		public function getMaxInteligencia():int{
			return this.pMaxInteligencia;
		}
		//NOVO
		
		// Edwyn
		// Determina a imagem adequada de acordo com o movimento e sexo da personagem
		public function alterarImagem(movimento:Boolean, paraEsquerda:Boolean):void{
			// Teresa
			if(movimento){
				walkChannel.stop();
				walkChannel = walkSound.play();
			}else{
				walkChannel.stop();
			}
			
			// Remover a imagem atual
			if (this.pImage != null && this.contains(this.pImage)){
				var index:int = this.getChildIndex(this.pImage);
				this.removeChildAt(index);
			}
			
			// Selecionar Imagem adequada
				//	Masculino
			if (this.pSexo)
			{
				// Andando
				if (movimento)
					this.pImage = new machoAndando();
				// Parado
				else
					this.pImage = new Davi();
			}
				// Feminino
			else
			{
				// Andando
				if (movimento)
					this.pImage = new femeaAndando();
				// Parado
				else
					this.pImage = new Damina();
			}
			// Inseri a image adequada
			this.addChild(this.pImage);
			
			// Rotaciona a imagem de acordo com o sentido do seu movimento
			if (paraEsquerda){
				/*if(this.rotationX == 180){
					this.pImage.x += 10*this.pWidth;
					trace("SERA 1");
				}*/
				this.rotationX = 0;
				this.rotationZ = 0;
			}
			else{
				/*if(this.rotationX == 0){
					this.pImage.x -= 10*this.pWidth;
					trace("SERA 2");
				}*/
				this.rotationX = 180;
				this.rotationZ = 180;
			}
			
			// Adaptacao da imagem real para o tamanho da personagem
			this.pImage.scaleX = this.pWidth/this.pImage.width;
			this.pImage.scaleY = this.pHeight/this.pImage.height;
		}
	}
}