package 
{
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	import flash.events.Event;
	import flash.text.TextField;
	import flash.utils.Timer;
	import flash.events.TimerEvent;

	public class Pergunta extends MovieClip
	{
		private static const pergunta:Array = ["Tipo de vegetal que é produzido sem o uso de pesticidas, aditivos químicos, ou modificação genética.",
											   "Combustível vegetal usado em veículos automotivos derivado da Cana de Açúcar, milho, ou outro.",
											   "Um dos países abaixo não está localizado no mesmo continente dos demais.",
											   "Ponta de terra que avança para dentro do mar.",
											   "A palavra Panarício significa:",
											   "Capital brasileira conhecida como a Terra da Garoa.",
											   "Qual o maior planeta do Sistema Solar?",
											   "Qual é o maior continente do mundo?",
											   "Quantas letras há no alfabeto?",
											   "Quantos ossos tem o corpo humano?",
											   "Qual é o nome verdadeiro do Super-Homem?",
											   "Quantas cores há no arco-íris?",
											   "Complete esse ditado: Deus ajuda...",
											   "É extraido da seringueira:",
											   "Laje saliente na fachada dos edificios:",
											   "O equivalente a 1 hectare:",
											   "Número pertencente à seqüência 2, 4, 8, 16, 18, 32, 64...",
											   "O mesmo que setentrional:",
											   "Ano da Proclamação da República no Brasil:",
											   "Depósito de mel das abelhas:",
											   "O número 101 em algarismos romanos:",
											   "Número que precede uma expressão:",
											   "Pronome da terceira pessoa do singular:",
											   "Número de estados da Região Sudeste do Brasil:"];
		private static const alternativaA:Array = ["Transgênico",
												   "Linhaça",
												   "Grécia",
												   "Istmo",
												   "Inflamação em volta da unha",
												   "São Paulo",
												   "Netuno",
												   "América",
												   "23",
												   "210",
												   "Bruce Wayne",
												   "8",
												   "Quem madruga cedo",
												   "Laca Vegetal",
												   "Toldo",
												   "10.000 metros quadrados",
												   "254",
												   "Norte",
												   "1789",
												   "Favoróide",
												   "CI",
												   "Numerador",
												   "Eu",
												   "5"];
		private static const alternativaB:Array = ["Resistente",
												   "Aguarrás",
												   "Itália",
												   "Praia",
												   "Adesivo usado para colar botões",
												   "Rio de Janeiro",
												   "Terra",
												   "Ásia",
												   "25",
												   "206",
												   "Clark Kent",
												   "9",
												   "Quem cedo madruga",
												   "Leite Vegetal",
												   "Marquize",
												   "100.000 metros quadrados",
												   "2046",
												   "Sul",
												   "1822",
												   "Cumbuca",
												   "MI",
												   "Coeficiente",
												   "Ele",
												   "3"];
		private static const alternativaC:Array = ["Adubado",
												   "Etanol",
												   "Egito",
												   "Cabo",
												   "Recorte de tecido muito pequeno",
												   "Porto Alegre",
												   "Vênus",
												   "África",
												   "26",
												   "202",
												   "Derp Herp",
												   "7",
												   "Quem nunca madruga",
												   "Malte",
												   "Parapeito",
												   "1.000 metros quadrados",
												   "132",
												   "Leste",
												   "1889",
												   "Favo",
												   "DI",
												   "Multiplicador",
												   "Vós",
												   "6"];
		private static const alternativaD:Array = ["Orgânico",
												   "Petroleo",
												   "Alemanha",
												   "Enseada",
												   "Retalho usado para fazer bolsos",
												   "Recife",
												   "Júpiter",
												   "Oceania",
												   "30",
												   "220",
												   "Peter Parker",
												   "10",
												   "Quem ajuda Seu Madruga",
												   "Látex",
												   "Proteção Angular",
												   "100 metros quadrados",
												   "4096",
												   "Oeste",
												   "1864",
												   "Favolíneo",
												   "EI",
												   "Radiano",
												   "Tu",
												   "4"];
		private static const valor:Array = [10,10,10,10,10,10,10,10,10,10,10,10,10];
		private static const resposta:Array = [4,3,3,4,1,1,4,2,3,2,2,3,2,4,2,1,4,1,3,3,1,2,2,4];
		private var indice:int;
		private var cenario:MovieClip;
		private var personagem:Personagem;
		private var popupAcerto:PopUpAcerto;
		private var popupErro:PopUpErro;

		public function Pergunta(cenario:MovieClip, personagem:Personagem)
		{
			// Escolha de indice da pergunta aleatoria
			this.indice = Math.floor(Math.random()*(Pergunta.pergunta.length));
			this.cenario = cenario;
			this.personagem = personagem;
			this.x = 138;
			this.y = 81;
			this.popupAcerto = new PopUpAcerto();
			this.popupAcerto.x = 300;
			this.popupAcerto.y = 200;
			this.popupErro = new PopUpErro();
			this.popupErro.x = 300;
			this.popupErro.y = 200;

			this.labelPergunta.text = Pergunta.pergunta[this.indice];
			this.labelAlternativaA.text = Pergunta.alternativaA[this.indice];
			this.labelAlternativaB.text = Pergunta.alternativaB[this.indice];
			this.labelAlternativaC.text = Pergunta.alternativaC[this.indice];
			this.labelAlternativaD.text = Pergunta.alternativaD[this.indice];
			this.labelValor.text = Pergunta.valor[this.indice];

			this.mostrarPergunta();

			this.labelAlternativaA.addEventListener(MouseEvent.ROLL_OVER, selecionarCorA);
			this.labelAlternativaB.addEventListener(MouseEvent.ROLL_OVER, selecionarCorB);
			this.labelAlternativaC.addEventListener(MouseEvent.ROLL_OVER, selecionarCorC);
			this.labelAlternativaD.addEventListener(MouseEvent.ROLL_OVER, selecionarCorD);
			this.labelAlternativaA.addEventListener(MouseEvent.ROLL_OUT, tirarCorA);
			this.labelAlternativaB.addEventListener(MouseEvent.ROLL_OUT, tirarCorB);
			this.labelAlternativaC.addEventListener(MouseEvent.ROLL_OUT, tirarCorC);
			this.labelAlternativaD.addEventListener(MouseEvent.ROLL_OUT, tirarCorD);
			this.labelAlternativaA.addEventListener(MouseEvent.CLICK, responderA);
			this.labelAlternativaB.addEventListener(MouseEvent.CLICK, responderB);
			this.labelAlternativaC.addEventListener(MouseEvent.CLICK, responderC);
			this.labelAlternativaD.addEventListener(MouseEvent.CLICK, responderD);
		}

		public function mostrarPergunta()
		{
			this.cenario.bloquear();
			this.cenario.addChild(this);
			this.cenario.colocarCursorAFrente();
		}

		private function retirarPergunta()
		{
			if (this.cenario.contains(this))
			{
				var index:int = this.cenario.getChildIndex(this);
				this.cenario.removeChildAt(index);
			}
			this.cenario.desbloquear();
		}

		private function selecionarCorA(e:Event)
		{
			this.labelAlternativaA.textColor = 0x00FF00;
		}
		private function selecionarCorB(e:Event)
		{
			this.labelAlternativaB.textColor = 0x00FF00;
		}
		private function selecionarCorC(e:Event)
		{
			this.labelAlternativaC.textColor = 0x00FF00;
		}
		private function selecionarCorD(e:Event)
		{
			this.labelAlternativaD.textColor = 0x00FF00;
		}
		private function tirarCorA(e:Event)
		{
			this.labelAlternativaA.textColor = 0x666666;
		}
		private function tirarCorB(e:Event)
		{
			this.labelAlternativaB.textColor = 0x666666;
		}
		private function tirarCorC(e:Event)
		{
			this.labelAlternativaC.textColor = 0x666666;
		}
		private function tirarCorD(e:Event)
		{
			this.labelAlternativaD.textColor = 0x666666;
		}

		private function acertou()
		{
			// Acertou
			this.personagem.aumentarDinheiro(Pergunta.valor[this.indice]);
			this.cenario.dinheiro_Personagem.text = "R$: "+personagem.getDinheiro();
			this.retirarPergunta();
			this.mostrarResposta(true);
		}
		private function errou()
		{
			this.retirarPergunta();
			this.mostrarResposta(false);
		}

		private function responderA(e:Event)
		{
			if (Pergunta.resposta[this.indice] == 1)
			{
				this.acertou();
			}
			else
			{
				this.errou();
			}
		}

		private function responderB(e:Event)
		{
			if (Pergunta.resposta[this.indice] == 2)
			{
				this.acertou();
			}
			else
			{
				this.errou();
			}
		}

		private function responderC(e:Event)
		{
			if (Pergunta.resposta[this.indice] == 3)
			{
				this.acertou();
			}
			else
			{
				this.errou();
			}
		}

		private function responderD(e:Event)
		{
			if (Pergunta.resposta[this.indice] == 4)
			{
				this.acertou();
			}
			else
			{
				this.errou();
			}
		}

		private function mostrarResposta(acerto:Boolean)
		{
			if (acerto)
			{
				this.cenario.addChild(this.popupAcerto);
			}
			else
			{
				this.cenario.addChild(this.popupErro);
			}
			this.cenario.colocarCursorAFrente();

			var t:Timer = new Timer(1000);
			t.addEventListener(TimerEvent.TIMER, retirarResposta);
			t.start();
		}

		private function retirarResposta(e:Event)
		{
			var index:int;
			if (this.cenario.contains(this.popupAcerto))
			{
				index = this.cenario.getChildIndex(this.popupAcerto);
				this.cenario.removeChildAt(index);
			}
			else if (this.cenario.contains(this.popupErro))
			{
				index = this.cenario.getChildIndex(this.popupErro);
				this.cenario.removeChildAt(index);
			}
		}
	}
}