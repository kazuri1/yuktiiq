import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:telephony/telephony.dart';
import 'package:financial_app/core/utils/sms_parser.dart';
import 'package:financial_app/presentation/providers/data_providers.dart';
import 'package:financial_app/data/models/transaction_draft.dart';
import 'package:flutter/foundation.dart';

final smsServiceProvider = Provider<SmsService>((ref) {
  return SmsService(ref);
});

class SmsService {
  final Ref _ref;
  final Telephony? _telephony = kIsWeb ? null : Telephony.instance;

  SmsService(this._ref);

  Future<void> requestPermissions() async {
    if (_telephony == null) return;
    bool? permissionsGranted = await _telephony!.requestSmsPermissions;
    if (permissionsGranted == true) {
      _startListening();
    }
  }

  void _startListening() {
    if (_telephony == null) return;
    _telephony!.listenIncomingSms(
      onNewMessage: (SmsMessage message) {
        _processSms(message);
      },
      listenInBackground: true,
      onBackgroundMessage: backGroundMessageHandler,
    );
  }

  void _processSms(SmsMessage message) {
    if (message.body == null) return;

    final draft = SmsParser.parse(message.body!);
    if (draft != null) {
      _ref.read(draftsProvider.notifier).addDraft(draft);
      print('Detected Transaction: ${draft.amount} at ${draft.merchant}');
    }
  }
}

// Background handler must be top-level
@pragma('vm:entry-point')
void backGroundMessageHandler(SmsMessage message) {
  // Handle background SMS if needed. 
  // Important: This runs in a separate isolate.
}
