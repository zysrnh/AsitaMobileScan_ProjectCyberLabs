import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/extensions/mediaquery_extensions.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/models/registration.dart';
import 'package:cl_alco_ticketing_mobile/widgets/result_info_text.dart';
import 'package:flutter/material.dart';

class ScanResultScreen extends StatefulWidget {
  const ScanResultScreen({super.key});

  @override
  State<ScanResultScreen> createState() => _ScanResultScreenState();
}

class _ScanResultScreenState extends State<ScanResultScreen> {
  late Registration registration;
  late bool _isClaimingPrize;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
    ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    registration = args['registration'];
    _isClaimingPrize = args['is_claiming_prize'];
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
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.red.shade700,
                                          Colors.red.shade700,
                                        ],
                                        begin: Alignment.topCenter,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 20,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              'Scan Berhasil',
                                              style: context
                                                  .textTheme
                                                  .headlineSmall
                                                  ?.copyWith(
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text(
                                              _isClaimingPrize
                                                  ? 'Berhasil Klaim Doorprize'
                                                  : 'Kehadiran telah dikonfirmasi.',
                                              style: context
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        ResultInfoText(
                                          label: "Kode Unik",
                                          value: registration.uniqueCode ?? '-',
                                        ),
                                        SizedBox(height: 8),
                                        ResultInfoText(
                                          label: "Nama",
                                          value: registration.name ?? '-',
                                        ),
                                        if (registration.phone?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 8),
                                          ResultInfoText(
                                            label: "Nomor HP",
                                            value: registration.phone ?? '-',
                                          ),
                                        ],
                                        if (registration.companyName?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 8),
                                          ResultInfoText(
                                            label: "Nama Perusahaan",
                                            value: registration.companyName ?? '-',
                                          ),
                                        ],
                                        if (registration.businessClassification?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 8),
                                          ResultInfoText(
                                            label: "Klasifikasi Usaha",
                                            value: registration.businessClassificationLabel ??
                                                registration.businessClassification ?? '-',
                                          ),
                                        ],
                                        if (registration.businessType?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 8),
                                          ResultInfoText(
                                            label: "Jenis Usaha",
                                            value: registration.businessTypeLabel ??
                                                registration.businessType ?? '-',
                                          ),
                                        ],
                                        if (registration.sponsorName?.isNotEmpty ?? false) ...[
                                          SizedBox(height: 8),
                                          ResultInfoText(
                                            label: "Diundang Oleh",
                                            value: registration.sponsorName ?? '-',
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ElevatedButton.icon(
                                          onPressed:
                                              () => Navigator.pop(context),
                                          icon: Icon(Icons.arrow_back),
                                          label: Text(
                                            'Kembali',
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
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