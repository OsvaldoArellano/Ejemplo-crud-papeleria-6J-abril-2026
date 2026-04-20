import 'dart:io';

/// Agente Interactivo para enviar el proyecto a GitHub
/// Diseñado para estudiantes de preparatoria
void main() async {
  print('==============================================');
  print('   🚀 AGENTE INTERACTIVO GITHUB - FLUTTER 🚀   ');
  print('==============================================');
  print('Este script te ayudará a subir tu proyecto a GitHub paso a paso.\n');

  // 1. Preguntar por el link del repositorio
  stdout.write('📂 1. Pega el link de tu nuevo repositorio de GitHub: ');
  String? repoLink = stdin.readLineSync()?.trim();

  if (repoLink == null || repoLink.isEmpty) {
    print('❌ Error: El link del repositorio es obligatorio.');
    return;
  }

  // 2. Preguntar por el mensaje del commit
  stdout.write('📝 2. ¿Qué mensaje quieres ponerle a tu commit? (ej: "Primer commit"): ');
  String? commitMessage = stdin.readLineSync()?.trim();

  if (commitMessage == null || commitMessage.isEmpty) {
    print('❌ Error: Debes escribir un mensaje para el commit.');
    return;
  }

  // 3. Preguntar por la rama (default main)
  stdout.write('🌿 3. ¿Cómo se llama tu rama principal? (Presiona Enter para "main"): ');
  String? branchName = stdin.readLineSync()?.trim();
  if (branchName == null || branchName.isEmpty) {
    branchName = 'main';
  }

  print('\n----------------------------------------------');
  print('⏳ Iniciando proceso de envío... por favor espera.');
  print('----------------------------------------------\n');

  try {
    // Inicializar git (por si no está inicializado)
    print('🔧 Inicializando Git...');
    await runCommand('git', ['init']);

    // Añadir todos los archivos
    print('➕ Añadiendo archivos...');
    await runCommand('git', ['add', '.']);

    // Crear el commit
    print('💾 Creando commit: "$commitMessage"...');
    await runCommand('git', ['commit', '-m', commitMessage]);

    // Configurar la rama principal
    print('🌿 Configurando rama "$branchName"...');
    await runCommand('git', ['branch', '-M', branchName]);

    // Configurar el repositorio remoto
    print('🔗 Conectando con GitHub...');
    // Intentamos añadir origin, si ya existe usamos set-url
    var remoteAdd = await Process.run('git', ['remote', 'add', 'origin', repoLink]);
    if (remoteAdd.exitCode != 0) {
      await runCommand('git', ['remote', 'set-url', 'origin', repoLink]);
    }

    // Subir a GitHub
    print('☁️  Subiendo archivos a GitHub (esto puede tardar un poco)...');
    var pushResult = await Process.run('git', ['push', '-u', 'origin', branchName]);

    if (pushResult.exitCode == 0) {
      print('\n==============================================');
      print('   ✅ ¡Felicidades! Tu código está en GitHub ✅   ');
      print('==============================================');
      print('Link: $repoLink');
    } else {
      print('\n❌ Hubo un problema al subir a GitHub:');
      print(pushResult.stderr);
      print('\nSugerencia: Asegúrate de que el repositorio esté vacío o que tus credenciales de GitHub sean correctas.');
    }
  } catch (e) {
    print('\n💥 Ocurrió un error inesperado: $e');
  }
}

/// Función auxiliar para ejecutar comandos de terminal de forma sencilla
Future<void> runCommand(String command, List<String> args) async {
  var result = await Process.run(command, args);
  if (result.exitCode != 0) {
    // Algunos comandos como 'git init' o 'git add' pueden fallar silenciosamente 
    // si ya se hicieron, pero imprimimos el error si es crítico.
    if (result.stderr.toString().isNotEmpty) {
      print('   [Aviso]: ${result.stderr.toString().trim()}');
    }
  }
}
