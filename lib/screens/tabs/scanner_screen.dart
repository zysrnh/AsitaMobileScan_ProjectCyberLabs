import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/config/app_routes.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/models/registration.dart';
import 'package:cl_alco_ticketing_mobile/services/network_service.dart';
import 'package:cl_alco_ticketing_mobile/widgets/qr_scan_frame.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:google_fonts/google_fonts.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with WidgetsBindingObserver {
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
  );

  bool _isProcessing = false;

  // Warna tema Alcomedia
  static const Color primaryBlue = Color(0xFF28377a);
  static const Color lightBlue = Color(0xFF3d4d9a);
  static const Color accentBlue = Color(0xFF5068c7);
  static const Color white = Color(0xFFFFFFFF);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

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
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red.shade50,
                  ),
                  child: Icon(
                    Icons.error_outline,
                    color: Colors.red.shade700,
                    size: 40,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Terjadi Kesalahan',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins().copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryBlue,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  message ?? 'Terjadi kesalahan',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins().copyWith(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() {
                        _isProcessing = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: white,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      'Tutup',
                      style: GoogleFonts.poppins().copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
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
    if (barcodes.barcodes.isEmpty || _isProcessing) {
      return;
    }

    final String qrValue = barcodes.barcodes.first.rawValue ?? '';
    if (qrValue.isEmpty) return;

    setState(() {
      _isProcessing = true;
    });

    AppLogger.debug('QR Detected', qrValue);

    try {
      final response = await NetworkService().post(
        'api/mark-attendance',
        {'unique_code': qrValue},
        {},
      );

      AppLogger.debug('RESPONSE STATUS CODE', response.statusCode);

      if (!mounted) return;

      if (!response.success) {
        setState(() {
          _isProcessing = false;
        });

        _showErrorDialog(context, message: response.error);
        return;
      }

      if (response.success) {
        var registration = Registration.fromJson(response.data!['data']);
        await Navigator.pushNamed(
          context,
          AppRoutes.scanResult,
          arguments: {
            'registration': registration,
          },
        );

        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
        }
      }
    } catch (e) {
      AppLogger.debug('Network Error', e.toString());
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _showErrorDialog(context, message: 'Gagal terhubung ke server');
      }
    }
  }

  Widget _buildProcessingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.75),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentBlue,
                    width: 3,
                  ),
                ),
                child: Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(primaryBlue),
                    strokeWidth: 3,
                  ),
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Memproses QR Code...',
                style: GoogleFonts.poppins().copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: primaryBlue,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Jangan tutup aplikasi',
                style: GoogleFonts.poppins().copyWith(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.qr_code_scanner,
              color: white,
              size: 22,
            ),
            SizedBox(width: 10),
            Text(
              "Scan Kehadiran",
              style: GoogleFonts.poppins().copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ],
        ),
        backgroundColor: primaryBlue,
        foregroundColor: white,
        elevation: 2,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: _handleDetectedQR,
          ),

          Center(child: QrScanFrame()),

          if (!_isProcessing)
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: accentBlue.withOpacity(0.5),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.center_focus_strong,
                        color: white,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Arahkan kamera ke QR Code',
                        style: GoogleFonts.poppins().copyWith(
                          color: white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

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