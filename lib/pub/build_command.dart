import 'package:args/command_runner.dart';
import 'dart:io';

class BuildCommand extends Command<void> {
  @override
  final name = 'build';
  
  @override
  final description = 'Runs the build_runner to generate files and prepares the project.';

  BuildCommand() {
    argParser.addFlag(
      'watch',
      abbr: 'w',
      negatable: false,
      help: 'Run build_runner in watch mode for continuous generation.',
    );
  }

  @override
  Future<void> run() async {
    final bool isWatch = argResults!['watch'] as bool;
    
    // Determine the build command and arguments
    final String buildCommand = isWatch ? 'watch' : 'build';
    final List<String> args = [
      'run',
      'build_runner',
      buildCommand,
      '--delete-conflicting-outputs',
    ];
    
    print('Starting Dart build runner ($buildCommand mode)...');

    // Execute the command using a system process
    final result = await Process.run('dart', args);

    if (result.exitCode == 0) {
      print('Build runner completed successfully! 🎉');
    } else {
      print('Build runner failed! ❌');
      stderr.write(result.stderr);
      exit(result.exitCode);
    }
  }
}