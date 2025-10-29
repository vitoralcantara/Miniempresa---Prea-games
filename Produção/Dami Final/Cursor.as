package  {
	import flash.display.Sprite;
	import flash.ui.Mouse;
	import flash.events.Event;
	
	// Edwyn
	// Classe Cursor: referente a imagem colocada no lugar do mouse
	public class Cursor extends Sprite{
		private var atual:int;
		private var imagem1:Sprite = new Seta1();
		private var imagem2:Sprite = new Seta2();
		private var imagemSanduiche:Sprite = new Sanduiche();
		private var imagemMalhacao:Sprite = new Halteres();
		private var imagemCama:Sprite = new Cama();
		private var imagemLivro:Sprite = new Livro();

		public function Cursor() {
			this.atual = 1;
			Mouse.hide();
		}

		public function alterarImagem(id:int):void{
			if (this.contains(imagemAtual()))
				this.removeChild(imagemAtual());
			this.atual = id;
			this.addChild(imagemAtual());
		}
		
		private function imagemAtual():Sprite{
			switch(this.atual){
				case 1:	return this.imagem1;
				case 2: return this.imagem2;
				case 3: return this.imagemSanduiche;
				case 4: return this.imagemMalhacao;
				case 5: return this.imagemCama;
				case 6: return this.imagemLivro;
				default: return null;
			}
		}
	}
}