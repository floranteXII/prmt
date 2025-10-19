import 'package:args/command_runner.dart';
import 'dart:io';

class PubGetCommand extends Command<void> {
  @override
  final name = 'get';
  
  @override
  final description = 'Fetches all dependencies listed in pubspec.yaml (runs flutter pub get).';

  PubGetCommand() {
    // Optional: Add a flag to run it recursively in all sub-packages
    argParser.addFlag(
      'recursive',
      abbr: 'r',
      negatable: false,
      help: 'Runs pub get recursively in all sub-packages (if applicable).',
    );
  }

  @override
  Future<void> run() async {
    final bool isRecursive = argResults!['recursive'] as bool;
    
    // Base command and arguments
    final List<String> args = ['pub', 'get'];

    if (isRecursive) {
      // Add the recursive flag if it was passed
      args.add('--recursive');
      print('Running flutter pub get --recursive...');
    } else {
      print('Running flutter pub get...');
    }
    
    // Execute the 'flutter' command with the 'pub get' arguments
    final result = await Process.run('flutter', args);

    if (result.exitCode == 0) {
      print('Dependencies fetched successfully! 📦');
      stdout.write(result.stdout);
    } else {
      print('Failed to fetch dependencies! ❌');
      stderr.write(result.stderr);
      exit(result.exitCode);
    }
  }
}