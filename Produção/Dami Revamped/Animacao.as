package  {
	import flash.display.Sprite;
	import flash.display.SWFVersion;
	
	public class Animacao extends Sprite{
		private var A_animacao:Sprite;

		public function Animacao() {
			this.A_animacao = new machoAndando();
			this.scaleX = .5;
			this.scaleY = .5;
			//this.width = 100;
			//this.height = 100;
			this.addChild(this.A_animacao);
		}
	}
}