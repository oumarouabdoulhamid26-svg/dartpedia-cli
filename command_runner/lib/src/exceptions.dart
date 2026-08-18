/// Exceptions personnalisées pour le package command_runner.

class ArgumentException extends FormatException {
  /// La commande qui était en cours d'analyse avant l'erreur.
  final String? command;

  /// Le nom de l'argument qui a causé l'erreur.
  final String? argumentName;

  ArgumentException(
    super.message, [
    this.command,
    this.argumentName,
    super.source,
    super.offset,
  ]);

  @override
  String toString() {
    return 'ArgumentException: $message';
  }
}