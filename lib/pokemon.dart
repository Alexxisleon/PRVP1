import 'interfaces.dart';

class Pokemon implements RegistravelNaPokedex {
  final int numero;
  String nome;
  String tipo;

  int _nivel;
  int _hpAtual;
  int _hpMaximo;
  int _energia;
  bool _capturado;
  bool _visto;
  bool _favorito;

  String? proximaEvolucao;
  int? nivelEvolucao;

  static int _limitarValor(int valor, int minimo, int maximo) {
    if (valor < minimo) {
      return minimo;
    }

    if (valor > maximo) {
      return maximo;
    }

    return valor;
  }

  Pokemon({
    required this.numero,
    required this.nome,
    required this.tipo,
    required int nivel,
    required int hpAtual,
    required int hpMaximo,
    required bool capturado,
    int energia = 100,
    this.proximaEvolucao,
    this.nivelEvolucao,
    bool visto = false,
    bool favorito = false,
  })  : _nivel = _limitarValor(nivel, 1, 100),
        _hpMaximo = hpMaximo < 0 ? 0 : hpMaximo,
        _hpAtual = 0,
        _capturado = capturado,
        _visto = visto,
        _favorito = favorito,
        _energia = energia < 0 ? 0 : energia {
    _hpAtual = _limitarValor(hpAtual, 0, _hpMaximo);

    if (_capturado) {
      _visto = true;
    }

    if (!_capturado) {
      _favorito = false;
    }
  }

  int get nivel => _nivel;
  int get hpAtual => _hpAtual;
  int get hpMaximo => _hpMaximo;
  int get energia => _energia;
  bool get capturado => _capturado;
  bool get visto => _visto;
  bool get favorito => _favorito;

  set energia(int valor) {
    if (valor < 0) {
      return;
    }

    _energia = valor;
  }

  int calcularAtaqueBase() {
    return _nivel * 2;
  }

  String exibirFicha() {
    return '''
Pokemon #$numero
Nome: $nome
Tipo: $tipo
Nivel: $_nivel
HP: $_hpAtual/$_hpMaximo
Energia: $_energia
Visto: ${_visto ? 'Sim' : 'Nao'}
Capturado: ${_capturado ? 'Sim' : 'Nao'}
Favorito: ${_favorito ? 'Sim' : 'Nao'}
Proxima evolucao: ${proximaEvolucao ?? 'Nenhuma'}
Nivel para evoluir: ${nivelEvolucao?.toString() ?? '-'}
Ataque base: ${calcularAtaqueBase()}
''';
  }

  void subirNivel(int quantidade) {
    if (quantidade < 0) {
      return;
    }

    _nivel = _limitarValor(_nivel + quantidade, 1, 100);
  }

  void receberDano(int dano) {
    if (dano < 0) {
      return;
    }

    _hpAtual -= dano;

    if (_hpAtual < 0) {
      _hpAtual = 0;
    }
  }

  void curar(int valor) {
    if (valor < 0) {
      return;
    }

    _hpAtual += valor;

    if (_hpAtual > _hpMaximo) {
      _hpAtual = _hpMaximo;
    }
  }

  bool evoluir() {
    if (proximaEvolucao == null || nivelEvolucao == null) {
      return false;
    }

    if (_nivel < nivelEvolucao!) {
      return false;
    }

    nome = proximaEvolucao!;
    proximaEvolucao = null;
    nivelEvolucao = null;
    _hpMaximo += 20;
    _hpAtual = _hpMaximo;

    return true;
  }

  bool consumirEnergia(int custo) {
    if (custo < 0 || _energia < custo) {
      return false;
    }

    _energia -= custo;
    return true;
  }

  @override
  void marcarComoVisto() {
    _visto = true;
  }

  @override
  void marcarComoCapturado() {
    _capturado = true;
    _visto = true;
  }

  @override
  void favoritar() {
    if (_capturado) {
      _favorito = true;
    }
  }

  @override
  void desfavoritar() {
    _favorito = false;
  }
}
