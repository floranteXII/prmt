import 'package:args/command_runner.dart';
import 'dart:io';

class CleanCommand extends Command<void> {
  @override
  final name = 'clean';
  
  @override
  final description = 'Deletes generated files and build artifacts (like .dart_tool and build folders).';

  @override
  Future<void> run() async {
    print('Cleaning build artifacts...');

    // Directories and files to delete
    final List<String> targets = ['build', '.dart_tool'];

    for (final target in targets) {
      final directory = Directory(target);
      if (await directory.exists()) {
        await directory.delete(recursive: true);
        print('  Deleted $target/ successfully.');
      } else {
        print('  $target/ directory not found, skipping.');
      }
    }
    
    print('Clean process complete. ✨');
  }
}