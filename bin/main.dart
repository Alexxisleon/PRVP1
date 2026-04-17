import '../lib/habilidades.dart';
import '../lib/pokedex.dart';
import '../lib/pokemon.dart';
import '../lib/subclasses.dart';

void realizarBatalha(Pokemon atacante, Pokemon defensor, Habilidade habilidade) {
  habilidade.usar(atacante, defensor);
  print(
    '${atacante.nome} usou ${habilidade.nome}. HP restante de ${defensor.nome}: ${defensor.hpAtual}',
  );

  if (defensor.hpAtual == 0) {
    print('${defensor.nome} foi derrotado.');
  }
}

void exibirLista(String titulo, List<Pokemon> pokemons) {
  print('\n$titulo');

  if (pokemons.isEmpty) {
    print('Nenhum pokemon encontrado.');
    return;
  }

  for (final pokemon in pokemons) {
    print('- ${pokemon.nome} (#${pokemon.numero})');
  }
}

void main() {
  final pokedex = Pokedex();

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

  final vulpix = PokemonFogo(
    numero: 37,
    nome: 'Vulpix',
    tipo: 'Fogo',
    nivel: 18,
    hpAtual: 34,
    hpMaximo: 38,
    capturado: true,
    energia: 70,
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

  final psyduck = PokemonAgua(
    numero: 54,
    nome: 'Psyduck',
    tipo: 'Agua',
    nivel: 20,
    hpAtual: 28,
    hpMaximo: 50,
    capturado: false,
    energia: 65,
  );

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

  pokedex.adicionarPokemon(charmander);
  pokedex.adicionarPokemon(vulpix);
  pokedex.adicionarPokemon(squirtle);
  pokedex.adicionarPokemon(psyduck);
  pokedex.adicionarPokemon(pikachu);
  pokedex.adicionarPokemon(magnemite);
  pokedex.adicionarPokemon(bulbasaur);
  pokedex.adicionarPokemon(eevee);

  charmander.marcarComoVisto();
  psyduck.marcarComoVisto();
  magnemite.marcarComoVisto();
  eevee.marcarComoVisto();

  charmander.marcarComoCapturado();
  pikachu.marcarComoCapturado();
  psyduck.marcarComoCapturado();

  vulpix.favoritar();
  pikachu.favoritar();
  charmander.favoritar();

  print('POKEDEX DART\n');

  exibirLista('Todos os pokemons cadastrados:', pokedex.listarTodos());
  exibirLista('Pokemons capturados:', pokedex.listarCapturados());
  exibirLista('Pokemons do tipo Agua:', pokedex.listarPorTipo('agua'));
  exibirLista('Pokemons acima do nivel 18:', pokedex.listarAcimaDoNivel(18));
  exibirLista(
    'Pokemons que podem evoluir agora:',
    pokedex.listarQuePodemEvoluir(),
  );

  charmander.subirNivel(1);
  final evoluiu = charmander.evoluir();
  print('\nEvolucao do Charmander: ${evoluiu ? 'realizada' : 'nao realizada'}');
  print(charmander.exibirFicha());

  final choqueDoTrovao = ChoqueDoTrovao();
  final jatoDAgua = JatoDAgua();
  final lancaChamas = LancaChamas();

  print('\nBatalhas');
  realizarBatalha(pikachu, squirtle, choqueDoTrovao);
  realizarBatalha(charmander, bulbasaur, lancaChamas);
  realizarBatalha(squirtle, charmander, jatoDAgua);

  final comHpBaixo = pokedex
      .listarTodos()
      .where((pokemon) => pokemon.hpAtual < 30)
      .toList();
  exibirLista('Pokemons com HP abaixo de 30:', comHpBaixo);

  final ordenadosPorNome = pokedex.listarTodos()
    ..sort((a, b) => a.nome.compareTo(b.nome));
  exibirLista('Pokemons em ordem alfabetica:', ordenadosPorNome);

  final ordenadosPorNivel = pokedex.listarTodos()
    ..sort((a, b) => b.nivel.compareTo(a.nivel));
  exibirLista('Pokemons por nivel decrescente:', ordenadosPorNivel);

  final favoritos = pokedex
      .listarTodos()
      .where((pokemon) => pokemon.favorito)
      .toList();
  exibirLista('Pokemons favoritos:', favoritos);

  print('\nEstatisticas finais');
  print('Total de pokemons: ${pokedex.totalPokemons()}');
  print('Quantidade por tipo: ${pokedex.quantidadePorTipo()}');
  print('Media de nivel: ${pokedex.mediaDeNivel().toStringAsFixed(2)}');
  print(
    'Percentual de capturados: ${pokedex.percentualCapturados().toStringAsFixed(2)}%',
  );
}
