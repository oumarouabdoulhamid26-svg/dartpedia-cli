import 'dart:async';
import 'dart:collection';
import '../command_runner.dart'; // Pour le type CommandRunner utilisé dans Command

/// Type d'option : drapeau (booléen) ou option avec valeur.
enum OptionType { flag, option }

/// Classe de base abstraite pour tout argument (option, commande, etc.)
abstract class Argument {
  String get name;
  String? get help;
  Object? get defaultValue;
  String? get valueHelp;
  String get usage;
}

/// Représente une option de ligne de commande (ex: --verbose, --output=file)
class Option extends Argument {
  Option(
    this.name, {
    required this.type,
    this.help,
    this.abbr,
    this.defaultValue,
    this.valueHelp,
  });

  @override
  final String name;
  final OptionType type;
  @override
  final String? help;
  final String? abbr;
  @override
  final Object? defaultValue;
  @override
  final String? valueHelp;

  @override
  String get usage {
    if (abbr != null) {
      return '-$abbr,--$name: $help';
    }
    return '--$name: $help';
  }
}

/// Classe abstraite représentant une commande exécutable (ex: help, search)
abstract class Command extends Argument {
  @override
  String get name;
  String get description;
  bool get requiresArgument => false;

  late CommandRunner runner;

  @override
  String? help;
  @override
  String? defaultValue;
  @override
  String? valueHelp;

  final List<Option> _options = [];

  UnmodifiableSetView<Option> get options =>
      UnmodifiableSetView(_options.toSet());

  /// Ajoute un drapeau (option booléenne) à cette commande.
  void addFlag(String name, {String? help, String? abbr, String? valueHelp}) {
    _options.add(
      Option(
        name,
        help: help,
        abbr: abbr,
        defaultValue: false,
        valueHelp: valueHelp,
        type: OptionType.flag,
      ),
    );
  }

  /// Ajoute une option avec valeur à cette commande.
  void addOption(
    String name, {
    String? help,
    String? abbr,
    String? defaultValue,
    String? valueHelp,
  }) {
    _options.add(
      Option(
        name,
        help: help,
        abbr: abbr,
        defaultValue: defaultValue,
        valueHelp: valueHelp,
        type: OptionType.option,
      ),
    );
  }

  /// Méthode exécutée lorsque la commande est invoquée.
  FutureOr<Object?> run(ArgResults args);

  @override
  String get usage {
    return '$name:  $description';
  }
}

/// Résultat de l'analyse des arguments.
class ArgResults {
  Command? command;
  String? commandArg;
  Map<Option, Object?> options = {};

  /// Vérifie si un drapeau (flag) est présent et retourne sa valeur booléenne.
  bool flag(String name) {
    for (var option in options.keys.where(
      (option) => option.type == OptionType.flag,
    )) {
      if (option.name == name) {
        return options[option] as bool;
      }
    }
    return false;
  }

  /// Vérifie si une option (nom ou abbr) a été spécifiée.
  bool hasOption(String name) {
    return options.keys.any((option) => option.name == name);
  }

  /// Récupère l'option par son nom ou abbr, avec sa valeur.
  ({Option option, Object? input}) getOption(String name) {
    var mapEntry = options.entries.firstWhere(
      (entry) => entry.key.name == name || entry.key.abbr == name,
    );
    return (option: mapEntry.key, input: mapEntry.value);
  }
}