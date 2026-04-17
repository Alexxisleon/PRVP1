import 'pokemon.dart';

class Pokedex {
  final List<Pokemon> _pokemons = [];

  void adicionarPokemon(Pokemon pokemon) {
    final numeroExiste = _pokemons.any((item) => item.numero == pokemon.numero);

    if (!numeroExiste) {
      _pokemons.add(pokemon);
    }
  }

  bool removerPokemonPorNumero(int numero) {
    final indice = _pokemons.indexWhere((pokemon) => pokemon.numero == numero);

    if (indice == -1) {
      return false;
    }

    _pokemons.removeAt(indice);
    return true;
  }

  Pokemon? buscarPorNumero(int numero) {
    for (final pokemon in _pokemons) {
      if (pokemon.numero == numero) {
        return pokemon;
      }
    }

    return null;
  }

  List<Pokemon> listarTodos() {
    return List.from(_pokemons);
  }

  List<Pokemon> listarCapturados() {
    return _pokemons.where((pokemon) => pokemon.capturado).toList();
  }

  List<Pokemon> listarPorTipo(String tipo) {
    return _pokemons
        .where((pokemon) => pokemon.tipo.toLowerCase() == tipo.toLowerCase())
        .toList();
  }

  List<Pokemon> listarAcimaDoNivel(int nivelMinimo) {
    return _pokemons.where((pokemon) => pokemon.nivel > nivelMinimo).toList();
  }

  List<Pokemon> listarQuePodemEvoluir() {
    return _pokemons.where((pokemon) {
      final temEvolucao = pokemon.proximaEvolucao != null;
      final nivelNecessario = pokemon.nivelEvolucao;

      return temEvolucao &&
          nivelNecessario != null &&
          pokemon.nivel >= nivelNecessario;
    }).toList();
  }

  int totalPokemons() {
    return _pokemons.length;
  }

  Map<String, int> quantidadePorTipo() {
    final Map<String, int> resultado = {};

    for (final pokemon in _pokemons) {
      resultado[pokemon.tipo] = (resultado[pokemon.tipo] ?? 0) + 1;
    }

    return resultado;
  }

  double mediaDeNivel() {
    if (_pokemons.isEmpty) {
      return 0;
    }

    final soma = _pokemons.fold<int>(0, (total, pokemon) => total + pokemon.nivel);
    return soma / _pokemons.length;
  }

  double percentualCapturados() {
    if (_pokemons.isEmpty) {
      return 0;
    }

    final capturados =
        _pokemons.where((pokemon) => pokemon.capturado).length;

    return (capturados / _pokemons.length) * 100;
  }
}
