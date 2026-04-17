import '../lib/habilidades.dart';
import '../lib/pokedex.dart';
import '../lib/pokemon.dart';
import '../lib/subclasses.dart';

void mostrarLista(String titulo, List<Pokemon> pokemons) {
  print('\n$titulo');

  if (pokemons.isEmpty) {
    print('Nenhum registro para mostrar.');
    return;
  }

  for (final pokemon in pokemons) {
    print('${pokemon.numero} - ${pokemon.nome}');
  }
}

void executarTurno(Pokemon atacante, Pokemon defensor, Habilidade habilidade) {
  final hpAntes = defensor.hpAtual;
  habilidade.usar(atacante, defensor);

  if (hpAntes == defensor.hpAtual) {
    print('${atacante.nome} tentou usar ${habilidade.nome}, mas nada aconteceu.');
  } else {
    print(
      '${atacante.nome} atacou com ${habilidade.nome}. ${defensor.nome} ficou com ${defensor.hpAtual} de HP.',
    );
  }

  if (defensor.hpAtual == 0) {
    print('${defensor.nome} nao consegue mais batalhar.');
  }
}

void mostrarTitulo(String titulo) {
  print('\n$titulo');
}

void main() {
  final minhaPokedex = Pokedex();

  final pikachu = PokemonEletrico(
    numero: 25,
    nome: 'Pikachu',
    tipo: 'Eletrico',
    nivel: 22,
    hpAtual: 35,
    hpMaximo: 35,
    capturado: true,
    energia: 100,
  );

  final squirtle = PokemonAgua(
    numero: 7,
    nome: 'Squirtle',
    tipo: 'Agua',
    nivel: 14,
    hpAtual: 44,
    hpMaximo: 44,
    capturado: true,
    energia: 80,
    proximaEvolucao: 'Wartortle',
    nivelEvolucao: 16,
  );

  final charmander = PokemonFogo(
    numero: 4,
    nome: 'Charmander',
    tipo: 'Fogo',
    nivel: 15,
    hpAtual: 39,
    hpMaximo: 39,
    capturado: false,
    energia: 90,
    proximaEvolucao: 'Charmeleon',
    nivelEvolucao: 16,
  );

  final jolteon = PokemonEletrico(
    numero: 135,
    nome: 'Jolteon',
    tipo: 'Eletrico',
    nivel: 24,
    hpAtual: 48,
    hpMaximo: 65,
    capturado: false,
    energia: 85,
  );

  final poliwag = PokemonAgua(
    numero: 60,
    nome: 'Poliwag',
    tipo: 'Agua',
    nivel: 12,
    hpAtual: 26,
    hpMaximo: 40,
    capturado: false,
    energia: 58,
  );

  final growlithe = PokemonFogo(
    numero: 58,
    nome: 'Growlithe',
    tipo: 'Fogo',
    nivel: 19,
    hpAtual: 42,
    hpMaximo: 42,
    capturado: true,
    energia: 72,
  );

  final bulbasaur = Pokemon(
    numero: 1,
    nome: 'Bulbasaur',
    tipo: 'Planta',
    nivel: 13,
    hpAtual: 45,
    hpMaximo: 45,
    capturado: true,
    energia: 55,
    proximaEvolucao: 'Ivysaur',
    nivelEvolucao: 16,
  );

  final magnemite = PokemonEletrico(
    numero: 81,
    nome: 'Magnemite',
    tipo: 'Eletrico',
    nivel: 17,
    hpAtual: 25,
    hpMaximo: 40,
    capturado: false,
    energia: 60,
  );

  final eevee = Pokemon(
    numero: 133,
    nome: 'Eevee',
    tipo: 'Normal',
    nivel: 19,
    hpAtual: 29,
    hpMaximo: 55,
    capturado: false,
    energia: 50,
  );

  minhaPokedex.adicionarPokemon(pikachu);
  minhaPokedex.adicionarPokemon(squirtle);
  minhaPokedex.adicionarPokemon(charmander);
  minhaPokedex.adicionarPokemon(jolteon);
  minhaPokedex.adicionarPokemon(poliwag);
  minhaPokedex.adicionarPokemon(growlithe);
  minhaPokedex.adicionarPokemon(bulbasaur);
  minhaPokedex.adicionarPokemon(magnemite);
  minhaPokedex.adicionarPokemon(eevee);

  charmander.marcarComoVisto();
  poliwag.marcarComoVisto();
  magnemite.marcarComoVisto();
  eevee.marcarComoVisto();
  jolteon.marcarComoVisto();

  charmander.marcarComoCapturado();
  pikachu.marcarComoCapturado();
  poliwag.marcarComoCapturado();

  growlithe.favoritar();
  pikachu.favoritar();
  charmander.favoritar();

  print('MINHA POKEDEX');

  mostrarLista('Lista geral de pokemons:', minhaPokedex.listarTodos());
  mostrarLista('Pokemons ja capturados:', minhaPokedex.listarCapturados());
  mostrarLista('Pokemons do tipo eletrico:', minhaPokedex.listarPorTipo('ELETRICO'));
  mostrarLista('Pokemons acima do nivel 17:', minhaPokedex.listarAcimaDoNivel(17));
  mostrarLista('Pokemons prontos para evoluir:', minhaPokedex.listarQuePodemEvoluir());

  charmander.subirNivel(1);
  final conseguiuEvoluir = charmander.evoluir();
  mostrarTitulo('Evolucao');
  print(
    conseguiuEvoluir
        ? 'Charmander evoluiu para ${charmander.nome}.'
        : 'Charmander ainda nao pode evoluir.',
  );
  print(charmander.exibirFicha());

  final choqueDoTrovao = ChoqueDoTrovao();
  final jatoDAgua = JatoDAgua();
  final lancaChamas = LancaChamas();

  mostrarTitulo('Simulacao de batalhas');
  executarTurno(jolteon, squirtle, choqueDoTrovao);
  executarTurno(charmander, bulbasaur, lancaChamas);
  executarTurno(squirtle, charmander, jatoDAgua);

  final comHpBaixo = minhaPokedex
      .listarTodos()
      .where((pokemon) => pokemon.hpAtual < 30)
      .toList();
  mostrarLista('Pokemons com HP menor que 30:', comHpBaixo);

  final ordenadosPorNome = minhaPokedex.listarTodos()
    ..sort((a, b) => a.nome.compareTo(b.nome));
  mostrarLista('Pokemons em ordem alfabetica:', ordenadosPorNome);

  final ordenadosPorNivel = minhaPokedex.listarTodos()
    ..sort((a, b) => b.nivel.compareTo(a.nivel));
  mostrarLista('Pokemons do maior nivel para o menor:', ordenadosPorNivel);

  final favoritos = minhaPokedex
      .listarTodos()
      .where((pokemon) => pokemon.favorito)
      .toList();
  mostrarLista('Pokemons marcados como favoritos:', favoritos);

  mostrarTitulo('Resumo final');
  print('Total cadastrado: ${minhaPokedex.totalPokemons()}');
  print('Quantidade por tipo: ${minhaPokedex.quantidadePorTipo()}');
  print('Media dos niveis: ${minhaPokedex.mediaDeNivel().toStringAsFixed(2)}');
  print(
    'Percentual capturado: ${minhaPokedex.percentualCapturados().toStringAsFixed(2)}%',
  );
}
