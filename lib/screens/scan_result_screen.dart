import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/extensions/mediaquery_extensions.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/models/registration.dart';
import 'package:cl_alco_ticketing_mobile/widgets/result_info_text.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ScanResultScreen extends StatefulWidget {
  const ScanResultScreen({super.key});

  @override
  State<ScanResultScreen> createState() => _ScanResultScreenState();
}

class _ScanResultScreenState extends State<ScanResultScreen> {
  late Registration registration;

  // Warna tema Alcomedia
  static const Color primaryBlue = Color(0xFF28377a);
  static const Color lightBlue = Color(0xFF3d4d9a);
  static const Color accentBlue = Color(0xFF5068c7);
  static const Color white = Color(0xFFFFFFFF);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
    ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    registration = args['registration'];
  }

  String _formatDateTime(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMM yyyy HH:mm').format(date);
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMM yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 12,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Header Success
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          primaryBlue,
                                          primaryBlue.withOpacity(0.85),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(12),
                                        topRight: Radius.circular(12),
                                      ),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 24,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Column(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color:
                                                white.withOpacity(0.2),
                                              ),
                                              child: Icon(
                                                Icons.check_circle,
                                                color: white,
                                                size: 40,
                                              ),
                                            ),
                                            SizedBox(height: 12),
                                            Text(
                                              'Kehadiran Berhasil',
                                              style: context.textTheme.headlineSmall
                                                  ?.copyWith(
                                                color: white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              'Kehadiran telah dikonfirmasi',
                                              style: context.textTheme.titleMedium
                                                  ?.copyWith(
                                                color: white.withOpacity(0.9),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Content
                                  Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        // Basic Info
                                        ResultInfoText(
                                          label: "Kode Unik",
                                          value: registration.uniqueCode ?? '-',
                                        ),

                                        SizedBox(height: 12),
                                        ResultInfoText(
                                          label: "Nama",
                                          value: registration.name ?? '-',
                                        ),

                                        // Email
                                        if (registration.email?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Email",
                                            value: registration.email ?? '-',
                                          ),
                                        ],

                                        // Phone
                                        if (registration.phone?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Nomor HP",
                                            value: registration.phone ?? '-',
                                          ),
                                        ],

                                        // Region (dari extras)
                                        if (registration.region?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Region",
                                            value: registration.region ?? '-',
                                          ),
                                        ],

                                        // Organization (dari extras)
                                        if (registration.organization?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Organisasi",
                                            value: registration.organization ?? '-',
                                          ),
                                        ],

                                        // Position (dari extras)
                                        if (registration.position?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Posisi",
                                            value: registration.position ?? '-',
                                          ),
                                        ],

                                        // Shirt Number (dari extras)
                                        if (registration.shirtNumber?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Nomor Jersey",
                                            value: registration.shirtNumber ?? '-',
                                          ),
                                        ],

                                        // Event Name (dari extras)
                                        if (registration.eventName?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Nama Event",
                                            value: registration.eventName ?? '-',
                                          ),
                                        ],

                                        // Type (dari extras)
                                        if (registration.type?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Tipe",
                                            value: registration.type ?? '-',
                                          ),
                                        ],

                                        // Has Session (dari extras)
                                        if (registration.hasSession != null) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Memiliki Sesi",
                                            value: registration.hasSession == true ? 'Ya' : 'Tidak',
                                          ),
                                        ],

                                        // Attendance Info
                                        if (registration.attendedAt != null) ...[
                                          SizedBox(height: 16),
                                          Divider(),
                                          SizedBox(height: 16),
                                          Text(
                                            'Informasi Kehadiran',
                                            style: context.textTheme.titleMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: primaryBlue,
                                            ),
                                          ),
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Waktu Kehadiran",
                                            value: _formatDateTime(registration.attendedAt),
                                          ),
                                        ],

                                        // Approval Info
                                        if (registration.isApproved == true) ...[
                                          SizedBox(height: 12),
                                          ResultInfoText(
                                            label: "Status Approval",
                                            value: "Disetujui",
                                          ),
                                          if (registration.approvedAt != null) ...[
                                            SizedBox(height: 12),
                                            ResultInfoText(
                                              label: "Waktu Approval",
                                              value: _formatDateTime(registration.approvedAt),
                                            ),
                                          ],
                                        ],
                                      ],
                                    ),
                                  ),

                                  // Extras Data Section (if has additional extras)
                                  if (registration.extras != null &&
                                      registration.extras!.isNotEmpty) ...[
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Divider(),
                                          SizedBox(height: 16),
                                          Text(
                                            'Data Tambahan',
                                            style: context.textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: primaryBlue,
                                            ),
                                          ),
                                          SizedBox(height: 12),
                                          Container(
                                            padding: EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: lightBlue.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(
                                                color: lightBlue.withOpacity(0.3),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: registration.extras!.entries
                                                  .where((entry) =>
                                              entry.key != 'region' &&
                                                  entry.key != 'organization' &&
                                                  entry.key != 'position' &&
                                                  entry.key != 'shirt_number' &&
                                                  entry.key != 'event_name' &&
                                                  entry.key != 'type' &&
                                                  entry.key != 'has_session')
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
                                                          style: context.textTheme.bodySmall?.copyWith(
                                                            color: Colors.grey[600],
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(': ', style: context.textTheme.bodySmall),
                                                      Expanded(
                                                        child: Text(
                                                          entry.value?.toString() ?? '-',
                                                          style: context.textTheme.bodyMedium?.copyWith(
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                  ],

                                  // Button
                                  Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            onPressed: () => Navigator.pop(context),
                                            icon: Icon(Icons.arrow_back),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: primaryBlue,
                                              foregroundColor: white,
                                              padding: EdgeInsets.symmetric(
                                                vertical: 14,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              elevation: 2,
                                            ),
                                            label: Text(
                                              'Kembali',
                                              style: context.textTheme.labelLarge?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: white,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}