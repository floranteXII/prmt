import 'package:args/command_runner.dart';
import 'package:prmt/pub/pub_command.dart';

void main(List<String> arguments) async {
  final runner = CommandRunner('prmt', 'Custom tooling for Pigeon Race Master')
    ..addCommand(PubCommand());
  try {
    await runner.run(arguments);
  } on UsageException catch (e) {
    print(e.message);
    print('');
    print(runner.usage); // Use runner.usage to display the full help
  }
}
