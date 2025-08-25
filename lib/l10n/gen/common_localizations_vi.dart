import 'common_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class CommonLocalizationsVi extends CommonLocalizations {
  CommonLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get errorMsgConnection => 'Kết nối Wifi/3G/GPRS bị gián đoạn, bạn vui lòng kiểm tra lại';

  @override
  String get errorMsg400 => 'Yêu cầu không hợp lệ, bạn vui lòng kiểm tra lại';

  @override
  String get errorMsg401 => 'Yêu cầu cần xác thực để tiếp tục, bạn vui lòng kiểm tra lại';

  @override
  String get errorMsg403 => 'Bạn không có quyền truy cập, bạn vui lòng kiểm tra lại';

  @override
  String get errorMsg404 => 'Không tìm thấy yêu cầu địa chỉ tại máy chủ, bạn vui lòng kiểm tra lại';

  @override
  String get errorMsg500 => 'Lỗi xử lý phía máy chủ, bạn vui lòng kiểm tra lại';

  @override
  String get errorMsg503 => 'Xin lỗi bạn vì sự bất tiện này. Hiện tại chúng tôi đang triển khai bảo trì hệ thống. Vui lòng thử lại sau!';

  @override
  String get errorMsg503Title => 'Chúng tôi sẽ trở lại sớm!';

  @override
  String get errorTitle => 'Rất tiếc';

  @override
  String get errorButton => 'OK';

  @override
  String get understand => 'Đã hiểu';

  @override
  String get serverError => 'Hệ thống đã xảy ra lỗi. Vui lòng thử lại sau.';
}
