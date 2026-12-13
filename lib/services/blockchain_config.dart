import 'config/app_config.dart';

/// Blockchain configuration for the on-chain halal certificate registry.
///
/// Phase 2: Read-only on-chain verification. The Flutter app only reads from
/// the chain — write operations (issuing/revoking certificates) are performed
/// by authorized certifiers through a backend relay (e.g., Cloud Function),
/// never from the mobile app.
///
/// All runtime values (RPC URL, feature flag) are loaded from `.env` via
/// [AppConfig] so no keys live in source control.
class BlockchainConfig {
  /// Whether blockchain verification is enabled (feature flag).
  static bool get enabled => AppConfig.blockchainEnabled;

  /// Polygon Amoy testnet RPC endpoint.
  /// Set BLOCKCHAIN_RPC_URL in `.env` with your own Infura/Alchemy/QuickNode
  /// endpoint for production.
  static String get rpcUrl => AppConfig.blockchainRpcUrl;

  /// Deployed HalalRegistry contract address (checksummed).
  /// Set after contract deployment; empty means "not yet deployed".
  static const String contractAddress = '';

  /// Chain ID for Polygon Amoy testnet.
  static const int chainId = 80002;

  /// Product ID namespace prefix — used to derive a deterministic bytes32
  /// productId from a barcode: keccak256("halal:barcode:<barcode>").
  static const String productIdNamespace = 'halal:barcode';
}
