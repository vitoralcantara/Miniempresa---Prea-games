package {
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.display.Loader;
	import flash.net.URLRequest;

	public class Barra extends MovieClip{

		var _x:int;
		var _y:int;
		var _height:int;
		var _width:int;
		var _color:uint;
		var _valor:int;
		var _max_valor:int;
		var _max_width:int;
		//public var _image:MovieClip;

		public function Barra(x:int, y:int, height:int, color:uint, valor:int, max_valor:int, max_width:int){
			this._x = x;
			this._y = y;
			this._height = height;
			//this._width = width;
			this._color = color;
			this._valor = valor;
			this._max_valor = max_valor;
			this._max_width = max_width;
			
			//var myRequest:URLRequest = new URLRequest("trophy.jpg");
			//var loader:Loader = new Loader();
			//loader.load(myRequest);
			//this.addChild(loader);
		}
		
		public function Desenhar():void
		{
			this._width = this._max_width * this._valor / this._max_valor ;
			this.graphics.beginFill(this._color);
			this.graphics.drawRect(this._x,this._y,this._width,this._height);
		}
		
		public function mudarTamanho(novoValor:int):void{
			if (novoValor <= this._max_valor){
				this._valor = novoValor;
				this.graphics.clear();
				this.Desenhar();
			}
		}
	}
}
