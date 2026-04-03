import 'dart:convert';
import 'package:cl_alco_ticketing_mobile/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/config/app_routes.dart';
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

  // Warna tema Asita
  static const Color primaryBlue = Color(0xFF2A348D);
  static const Color darkGray = Color(0xFF2C2C2C);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Reset processing flag when app resumes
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
      builder: (BuildContext dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Error Icon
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
                    size: 44,
                  ),
                ),
                SizedBox(height: 24),

                // Title
                Text(
                  'Terjadi Kesalahan',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: darkGray,
                  ),
                ),
                SizedBox(height: 12),

                // Message
                Text(
                  message ?? 'Terjadi kesalahan saat memproses QR Code',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: 28),

                // Close Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                      setState(() {
                        _isProcessing = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: white,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      'Tutup',
                      style: GoogleFonts.poppins(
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
    // Prevent multiple simultaneous scans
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

      AppLogger.debug('Response Status', response.statusCode);

      if (!mounted) return;

      // Handle error response
      if (!response.success) {
        setState(() {
          _isProcessing = false;
        });

        _showErrorDialog(context, message: response.error);
        return;
      }

      // Handle success response
      if (response.success) {
        var registration = Registration.fromJson(response.data!['data']);

        // Save local history for CamScanner-like experience per account
        try {
          final prefs = await SharedPreferences.getInstance();
          final userJsonStr = context.read<AuthProvider>().userData;
          String userId = 'guest';
          if (userJsonStr != null) {
            final userJson = jsonDecode(userJsonStr);
            userId = userJson['id']?.toString() ?? 'guest';
          }
          final historyKey = 'scan_history_$userId';
          final historyStr = prefs.getString(historyKey);

          List<dynamic> historyList = [];
          if (historyStr != null) {
            historyList = jsonDecode(historyStr);
          }

          historyList.insert(0, registration.toJson());
          if (historyList.length > 50) historyList.removeLast();

          await prefs.setString(historyKey, jsonEncode(historyList));
        } catch (e) {
          AppLogger.error('Err saving local history', e);
        }

        // Navigate to result screen
        await Navigator.pushNamed(
          context,
          AppRoutes.scanResult,
          arguments: {
            'registration': registration,
          },
        );

        // Reset processing flag after returning
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
        }
      }
    } catch (e, stacktrace) {
      AppLogger.error('Network Error', e, stacktrace);

      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _showErrorDialog(
          context,
          message: 'Gagal terhubung ke server. Periksa koneksi internet Anda.',
        );
      }
    }
  }

  Widget _buildProcessingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.75),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Loading Indicator
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: primaryBlue.withOpacity(0.2),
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

              // Loading Text
              Text(
                'Memproses QR Code...',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: darkGray,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Mohon tunggu sebentar',
                style: GoogleFonts.poppins(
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
              "Scan QR Code",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ],
        ),
        backgroundColor: primaryBlue,
        foregroundColor: white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // QR Scanner
          MobileScanner(
            controller: controller,
            onDetect: _handleDetectedQR,
          ),

          // Scan Frame
          Center(child: QrScanFrame()),

          // Instruction Text
          if (!_isProcessing)
            Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: primaryBlue.withOpacity(0.5),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.center_focus_strong,
                        color: white,
                        size: 22,
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Arahkan kamera ke QR Code',
                        style: GoogleFonts.poppins(
                          color: white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Processing Overlay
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