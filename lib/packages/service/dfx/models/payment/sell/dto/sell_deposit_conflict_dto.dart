import 'package:realunit_wallet/packages/service/dfx/exceptions/api_exception.dart';

/// The 409 body of `PUT /v1/realunit/sell/{id}/unsigned-transactions` and of
/// the deposit `broadcast` while a deposit relayed for an earlier transaction
/// request of the same sell route is unconfirmed (DFXswiss/backend#6998).
///
/// [transactionRequestId] names the earlier request, [txHash] its live
/// deposit. Without [txHash] the API asks for a retry later; a body with only
/// `message` means another deposit check of the route is running.
class SellDepositConflictDto {
  final String? message;
  final int? transactionRequestId;
  final String? txHash;

  const SellDepositConflictDto({
    this.message,
    this.transactionRequestId,
    this.txHash,
  });

  factory SellDepositConflictDto.fromJson(Map<String, dynamic> json) {
    final requestId = json['transactionRequestId'];
    final txHash = json['txHash'];
    return SellDepositConflictDto(
      message: ApiException.userFacingMessageFromJson(json['message']),
      transactionRequestId: requestId is int ? requestId : null,
      txHash: txHash is String && txHash.isNotEmpty ? txHash : null,
    );
  }
}
