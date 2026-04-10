enum Pion { rond, croix, vide }

class Partie {
  List<Pion> _plateau = [];

  Partie() {
    init();
  }

  void init() {
    _plateau.clear();
    for (int i = 0; i < 9; i++) {
      _plateau.add(Pion.vide);
    }
  }

  int _getIndex(int ligne, int colonne) {
    int nCase = 0;

    if (ligne == 0) {
      nCase += 0;
    } else if (ligne == 1) {
      nCase += 3;
    } else if (ligne == 2) {
      nCase += 6;
    }

    if (colonne == 0) {
      nCase += 1;
    } else if (colonne == 1) {
      nCase += 2;
    } else if (colonne == 2) {
      nCase += 3;
    } 

    return nCase - 1;
  }

  Pion get(int ligne, int colonne) {
    return _plateau[_getIndex(ligne, colonne)];
  }

  void put(Pion p, int ligne, int colonne) {
    _plateau[_getIndex(ligne, colonne)] = p;
  }

  bool finie() {
    return !_plateau.contains(Pion.vide);
  }

  bool gagnant(Pion p) {
    for (int i = 0; i < 3; i++) {
      if ((get(i, 0) == p && get(i, 1) == p && get(i, 2) == p) ||
          (get(0, i) == p && get(1, i) == p && get(2, i) == p)) {
        return true;
      }
    }
    if ((get(0, 0) == p && get(1, 1) == p && get(2, 2) == p) ||
        (get(0, 2) == p && get(1, 1) == p && get(2, 0) == p)) {
      return true;
    }
    return false;
  }

  @override
  String toString() {
    String result = "";
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        Pion p = get(i, j);
        if (p == Pion.croix) result += "X";
        else if (p == Pion.rond) result += "O";
        else result += "#";
      }
      result += "\n";
    }
    return result;
  }
}