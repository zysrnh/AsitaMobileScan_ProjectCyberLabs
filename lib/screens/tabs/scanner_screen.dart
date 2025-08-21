import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/config/app_routes.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/models/registration.dart';
import 'package:cl_alco_ticketing_mobile/services/network_service.dart';
import 'package:cl_alco_ticketing_mobile/widgets/qr_scan_frame.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with WidgetsBindingObserver {
  final MobileScannerController controller = MobileScannerController(
    autoStart: false,
    autoZoom: true,
  );

  bool _isProcessing = false;
  String _currentScannerType = 'attendance';

  final Map<String, String> _scannerModes = {
    'attendance': 'Konfirmasi Kehadiran',
    'identity': 'Identitas',
  };
  final Map<String, String> _scannerEndpoint = {
    'attendance': 'api/mark',
    'identity': 'api/mark',
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Reset processing state when app becomes active again
    // This handles cases where user might return from background
    if (state == AppLifecycleState.resumed && _isProcessing) {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  void _showErrorDialog(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.error, color: Colors.red, size: 80),
                SizedBox(height: 20),
                Text(
                  message ?? 'QR Telah di scan sebelumnya',
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Reset processing state to allow new scans
                      setState(() {
                        _isProcessing = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Tutup'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleDetectedQR(BarcodeCapture barcodes) async {
    // Prevent multiple simultaneous scans
    if (barcodes.barcodes.isEmpty || _isProcessing) {
      return;
    }

    final String qrValue = barcodes.barcodes.first.rawValue ?? '';
    if (qrValue.isEmpty) return;

    // Set processing state immediately
    setState(() {
      _isProcessing = true;
    });

    AppLogger.debug('QR Detected', qrValue);

    final endpoint = _scannerEndpoint[_currentScannerType]!;
    try {
      final response = await NetworkService().post(
        endpoint,
        {'qr_value': qrValue, 'unique_code': qrValue},
        {'override': _currentScannerType == 'identity' ? 'true' : 'false'},
      );

      AppLogger.debug(
        'Current Scan Type is Identity',
        _currentScannerType == 'identity' ? 'true' : 'false',
      );
      AppLogger.debug('RESPONSE STATUS CODE', response.statusCode);

      if (!mounted) return;

      if (!response.success) {
        // Show error toast and reset processing state
        setState(() {
          _isProcessing = false;
        });

        if (response.statusCode == 403 ||
            response.statusCode == 400 ||
            response.statusCode == 409) {
          _showErrorDialog(context, message: response.error);
        }

        // You can add toast/snackbar here for other errors
        return;
      }

      if (response.success) {
        var registration = Registration.fromJson(response.data!['data']);
        await Navigator.pushNamed(
          context,
          AppRoutes.scanResult,
          arguments: {
            'registration': registration,
            'is_claiming_prize': _currentScannerType == 'prize',
          },
        );

        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
        }
      }
    } catch (e) {
      // Handle network errors
      AppLogger.debug('Network Error', e.toString());
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        // You can show error toast/snackbar here
      }
    }
  }

  Widget _buildProcessingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.7),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade800),
              ),
              SizedBox(height: 16),
              Text(
                'Memproses QR Code...',
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showScannerModeSelector() {
    showModalBottomSheet(
      context: context,
      builder:
          (context) => Container(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pilih Mode Scanner',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(height: 16),
                ..._scannerModes.entries.map(
                  (entry) => ListTile(
                    title: Text(entry.value),
                    leading: Radio<String>(
                      value: entry.key,
                      groupValue: _currentScannerType,
                      onChanged: (value) {
                        setState(() {
                          _currentScannerType = value!;
                        });
                        Navigator.pop(context);
                      },
                    ),
                    onTap: () {
                      setState(() {
                        _currentScannerType = entry.key;
                      });
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Scan ${_scannerModes[_currentScannerType]}"),
        actions: [
          IconButton(
            icon: Icon(Icons.tune),
            onPressed: _showScannerModeSelector,
            tooltip: 'Ganti Mode Scanner',
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(onDetect: _handleDetectedQR),
          Center(child: QrScanFrame()),
          // Show processing overlay when processing
          if (_isProcessing) _buildProcessingOverlay(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    controller.dispose();
    super.dispose();
  }
}
