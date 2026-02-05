import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/models/registration.dart';
import 'package:cl_alco_ticketing_mobile/widgets/result_info_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class ScanResultScreen extends StatefulWidget {
  const ScanResultScreen({super.key});

  @override
  State<ScanResultScreen> createState() => _ScanResultScreenState();
}

class _ScanResultScreenState extends State<ScanResultScreen> {
  late Registration registration;
  bool _isLocaleInitialized = false;

  // Warna tema Mitsubishi
  static const Color primaryRed = Color(0xFFCC0000);
  static const Color darkRed = Color(0xFF990000);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2C3E50);

  @override
  void initState() {
    super.initState();
    _initializeLocale();
  }

  Future<void> _initializeLocale() async {
    await initializeDateFormatting('id_ID', null);
    setState(() {
      _isLocaleInitialized = true;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    registration = args['registration'];
  }

  String _formatDateTime(DateTime? date) {
    if (date == null) return '-';
    if (!_isLocaleInitialized) {
      // Fallback jika locale belum ready
      return DateFormat('dd MMM yyyy HH:mm').format(date);
    }
    return DateFormat('dd MMM yyyy HH:mm', 'id_ID').format(date);
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    if (!_isLocaleInitialized) {
      // Fallback jika locale belum ready
      return DateFormat('dd MMM yyyy').format(date);
    }
    return DateFormat('dd MMM yyyy', 'id_ID').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: Text(
          'Detail Registrasi',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        backgroundColor: primaryRed,
        foregroundColor: white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Success Header Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryRed, darkRed],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: primaryRed.withOpacity(0.3),
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: white.withOpacity(0.2),
                        ),
                        child: Icon(
                          Icons.check_circle_rounded,
                          color: white,
                          size: 48,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Check-in Berhasil!',
                        style: GoogleFonts.poppins(
                          color: white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Selamat datang di Mitsubishi Test Drive',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: white.withOpacity(0.95),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),

                // Personal Information Card
                _buildInfoCard(
                  title: 'Informasi Peserta',
                  icon: Icons.person_rounded,
                  children: [
                    ResultInfoText(
                      label: "Kode Unik",
                      value: registration.uniqueCode ?? '-',
                    ),
                    SizedBox(height: 12),
                    ResultInfoText(
                      label: "Nama Lengkap",
                      value: registration.name ?? '-',
                    ),
                    if (registration.email?.isNotEmpty ?? false) ...[
                      SizedBox(height: 12),
                      ResultInfoText(
                        label: "Email",
                        value: registration.email ?? '-',
                      ),
                    ],
                    if (registration.phone?.isNotEmpty ?? false) ...[
                      SizedBox(height: 12),
                      ResultInfoText(
                        label: "Nomor HP",
                        value: registration.phone ?? '-',
                      ),
                    ],
                  ],
                ),

                SizedBox(height: 12),

                // Mitsubishi Specific Data Card
                if (_hasMitsubishiData()) ...[
                  _buildInfoCard(
                    title: 'Data Kendaraan & Dealer',
                    icon: Icons.directions_car_rounded,
                    children: [
                      if (registration.vehicle?.isNotEmpty ?? false) ...[
                        ResultInfoText(
                          label: "Tipe Kendaraan",
                          value: registration.displayVehicle,
                        ),
                        SizedBox(height: 12),
                      ],
                      if (registration.dealer?.isNotEmpty ?? false) ...[
                        ResultInfoText(
                          label: "Dealer",
                          value: registration.displayDealer,
                        ),
                        SizedBox(height: 12),
                      ],
                      if (registration.dealerBranch?.isNotEmpty ?? false) ...[
                        ResultInfoText(
                          label: "Cabang Dealer",
                          value: registration.displayDealerBranch,
                        ),
                        SizedBox(height: 12),
                      ],
                      if (registration.assistantSales?.isNotEmpty ?? false) ...[
                        ResultInfoText(
                          label: "Sales Assistant",
                          value: registration.displayAssistantSales,
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 12),
                ],

                // Attendance Info Card
                if (registration.attendedAt != null) ...[
                  _buildInfoCard(
                    title: 'Informasi Kehadiran',
                    icon: Icons.event_available_rounded,
                    children: [
                      ResultInfoText(
                        label: "Waktu Check-in",
                        value: _formatDateTime(registration.attendedAt),
                      ),
                      if (registration.isApproved == true) ...[
                        SizedBox(height: 12),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green.shade200),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                color: Colors.green.shade700,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Registrasi Disetujui',
                                style: GoogleFonts.poppins(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 12),
                ],

                // Additional Extras Data
                if (_hasAdditionalExtras()) ...[
                  _buildInfoCard(
                    title: 'Data Tambahan',
                    icon: Icons.info_outline_rounded,
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: lightGrey,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _buildExtrasList(),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                ],

                // Back Button
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back_rounded),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryRed,
                      foregroundColor: white,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    label: Text(
                      'Kembali ke Scanner',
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
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: lightGrey,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: primaryRed,
                  size: 22,
                ),
                SizedBox(width: 10),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: textDark,
                  ),
                ),
              ],
            ),
          ),
          // Card Content
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  bool _hasMitsubishiData() {
    return (registration.vehicle?.isNotEmpty ?? false) ||
        (registration.dealer?.isNotEmpty ?? false) ||
        (registration.dealerBranch?.isNotEmpty ?? false) ||
        (registration.assistantSales?.isNotEmpty ?? false);
  }

  bool _hasAdditionalExtras() {
    if (registration.extras == null || registration.extras!.isEmpty) {
      return false;
    }

    // Check if there are extras other than the standard Mitsubishi fields
    final standardFields = [
      'vehicle',
      'dealer',
      'dealer_branch',
      'assistant_sales',
    ];

    return registration.extras!.entries.any(
          (entry) => !standardFields.contains(entry.key),
    );
  }

  List<Widget> _buildExtrasList() {
    if (registration.extras == null) return [];

    final standardFields = [
      'vehicle',
      'dealer',
      'dealer_branch',
      'assistant_sales',
    ];

    return registration.extras!.entries
        .where((entry) => !standardFields.contains(entry.key))
        .map((entry) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              child: Text(
                entry.key.replaceAll('_', ' ').toUpperCase(),
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              ': ',
              style: GoogleFonts.poppins(fontSize: 12),
            ),
            Expanded(
              child: Text(
                entry.value?.toString() ?? '-',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: textDark,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }
}