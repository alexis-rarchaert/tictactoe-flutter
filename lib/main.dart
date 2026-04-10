import 'package:flutter/material.dart';
import 'partie.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TicTacToe',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TicTacToePage(),
    );
  }
}

class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});

  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
}

class _TicTacToePageState extends State<TicTacToePage> {
  Partie _partie = Partie();
  Pion _joueurCourant = Pion.croix;

  Widget _caseCard(int i, int j) {
    return GestureDetector(
      onTap: () {
        _jouer(i, j);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(4),
        ),
        margin: const EdgeInsets.all(4),
        child: SizedBox(
          width: 100,
          height: 100,
          child: Center(
            child: _remplirCase(i, j),
          ),
        ),
      ),
    );
  }

  void _jouer(int i, int j) async {
    if (_partie.get(i, j) == Pion.vide) {
      setState(() {
        _partie.put(_joueurCourant, i, j);
      });

      if (_partie.gagnant(_joueurCourant)) {
        await _showMyDialog('partie gagnée!');
        _reinitialiserPartie();
      } else if (_partie.finie()) {
        await _showMyDialog('partie finie sans vainqueur');
        _reinitialiserPartie();
      }
      else {
        setState(() {
          _joueurCourant = _joueurCourant == Pion.croix ? Pion.rond : Pion.croix;
        });
      }
    }
  }

  void _reinitialiserPartie() {
    setState(() {
      _partie.init();
      _joueurCourant = Pion.croix;
    });
  }

  Widget _remplirCase(int i, int j) {
    Pion p = _partie.get(i, j);
    if (p == Pion.croix) {
      return const Icon(Icons.close, color: Colors.red, size: 64.0);
    } else if (p == Pion.rond) {
      return const Icon(Icons.trip_origin, color: Colors.green, size: 64.0);
    }
    return const SizedBox.shrink();
  }

  Future<void> _showMyDialog(String message) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('TicTacToe'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(message),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Ok'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TicTacToe')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _caseCard(0, 0),
                _caseCard(0, 1),
                _caseCard(0, 2),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _caseCard(1, 0),
                _caseCard(1, 1),
                _caseCard(1, 2),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _caseCard(2, 0),
                _caseCard(2, 1),
                _caseCard(2, 2),
              ],
            ),
          ],
        ),
      ),
    );
  }
}