echo "# Dartpedia CLI

Application en ligne de commande, développée en Dart.

## Structure du projet
- \`cli/\` : application principale
- \`command_runner/\` : framework CLI maison
- \`wikipedia/\` : modèles et API Wikipedia

## Utilisation
\`\`\`bash
cd cli
dart run bin/cli.dart help
dart run bin/cli.dart search \"dart\"
dart run bin/cli.dart article \"Dart (programming language)\"
\`\`\`

## Logs
Les erreurs sont écrites dans le dossier \`logs/\` à la racine du projet.

## Tests
\`\`\`bash
cd wikipedia
dart test
\`\`\`
" > README.md