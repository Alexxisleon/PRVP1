import 'pokemon.dart';

abstract class Habilidade {
  final String nome;
  final int custoEnergia;

  Habilidade(this.nome, this.custoEnergia);

  void usar(Pokemon usuario, Pokemon alvo);
}

class ChoqueDoTrovao extends Habilidade {
  ChoqueDoTrovao() : super('Choque do Trovao', 15);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if (!usuario.consumirEnergia(custoEnergia)) {
      print('${usuario.nome} nao tem energia suficiente para usar $nome.');
      return;
    }

    final dano = usuario.calcularAtaqueBase() + 5;
    alvo.receberDano(dano);
  }
}

class JatoDAgua extends Habilidade {
  JatoDAgua() : super('Jato dAgua', 12);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if (!usuario.consumirEnergia(custoEnergia)) {
      print('${usuario.nome} nao tem energia suficiente para usar $nome.');
      return;
    }

    final dano = usuario.calcularAtaqueBase() + 3;
    alvo.receberDano(dano);
  }
}

class LancaChamas extends Habilidade {
  LancaChamas() : super('Lanca Chamas', 18);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if (!usuario.consumirEnergia(custoEnergia)) {
      print('${usuario.nome} nao tem energia suficiente para usar $nome.');
      return;
    }

    final dano = usuario.calcularAtaqueBase() + 7;
    alvo.receberDano(dano);
  }
}
