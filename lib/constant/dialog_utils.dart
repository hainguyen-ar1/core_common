import 'package:com_common/ulti/dialog_manager.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

Future dialogUtils(BuildContext context, Exception value) async {
  return await GetIt.instance<DialogManager>().showErrorDialog(context, value);
}

Future dialogOptionUtils(BuildContext context, DialogOption option) async {
  return await GetIt.instance<DialogManager>()
      .showDialogWithOption(context, option);
}

Future handleDefaultAction(BuildContext context, Exception value) async {
  return await GetIt.instance<DialogManager>()
      .defaultButtonAction(context, value);
}
