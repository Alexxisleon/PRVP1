import 'pokemon.dart';

class PokemonFogo extends Pokemon {
  PokemonFogo({
    required super.numero,
    required super.nome,
    required super.tipo,
    required super.nivel,
    required super.hpAtual,
    required super.hpMaximo,
    required super.capturado,
    super.energia,
    super.proximaEvolucao,
    super.nivelEvolucao,
    super.visto,
    super.favorito,
  });

  @override
  int calcularAtaqueBase() {
    return nivel * 3;
  }

  @override
  String exibirFicha() {
    return 'Categoria: Pokemon de Fogo\n${super.exibirFicha()}';
  }
}

class PokemonAgua extends Pokemon {
  PokemonAgua({
    required super.numero,
    required super.nome,
    required super.tipo,
    required super.nivel,
    required super.hpAtual,
    required super.hpMaximo,
    required super.capturado,
    super.energia,
    super.proximaEvolucao,
    super.nivelEvolucao,
    super.visto,
    super.favorito,
  });

  @override
  int calcularAtaqueBase() {
    return nivel * 2 + 10;
  }

  @override
  String exibirFicha() {
    return 'Categoria: Pokemon de Agua\n${super.exibirFicha()}';
  }
}

class PokemonEletrico extends Pokemon {
  PokemonEletrico({
    required super.numero,
    required super.nome,
    required super.tipo,
    required super.nivel,
    required super.hpAtual,
    required super.hpMaximo,
    required super.capturado,
    super.energia,
    super.proximaEvolucao,
    super.nivelEvolucao,
    super.visto,
    super.favorito,
  });

  @override
  int calcularAtaqueBase() {
    return nivel * 2 + 15;
  }

  @override
  String exibirFicha() {
    return 'Categoria: Pokemon Eletrico\n${super.exibirFicha()}';
  }
}
