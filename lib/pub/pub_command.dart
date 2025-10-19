import 'package:args/command_runner.dart';
import 'package:prmt/pub/build_command.dart';
import 'package:prmt/pub/clean_command.dart';
import 'package:prmt/pub/get_command.dart';

class PubCommand extends Command {
  PubCommand() {
    addSubcommand(BuildCommand());
    addSubcommand(CleanCommand());
    addSubcommand(PubGetCommand());
  }
  @override
  String get description => 'List of pub command [build][clean][get]';

  @override
  String get name => 'pub';
}
