import 'dart:io';
import 'package:logging/logging.dart';

Logger initFileLogger(String name) {
  // Active la journalisation hiérarchique
  hierarchicalLoggingEnabled = true;

  final logger = Logger(name);
  final now = DateTime.now();

  // Récupère le chemin du projet
  final scriptFile = File(Platform.script.toFilePath());
  final projectDir = scriptFile.parent.parent.path;

  // Crée le dossier 'logs' s'il n'existe pas
  final dir = Directory('$projectDir/logs');
  if (!dir.existsSync()) dir.createSync();

  // Crée un fichier journal avec la date et le nom du logger
  final logFile = File(
    '${dir.path}/${now.year}_${now.month}_${now.day}_$name.txt',
  );

  // Niveau de journalisation (ALL pour le développement)
  logger.level = Level.ALL;

  // Écoute les enregistrements et les écrit dans le fichier
  logger.onRecord.listen((record) {
    final msg =
        '[${record.time} - ${record.loggerName}] ${record.level.name}: ${record.message}';
    logFile.writeAsStringSync('$msg \n', mode: FileMode.append);
  });

  return logger;
}