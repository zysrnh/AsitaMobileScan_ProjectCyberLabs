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
                                          Colors.blue.shade800,
                                          Colors.blue.shade400,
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
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ResultInfoText(
                                        label: "Kode Unik QR",
                                        value: registration.uniqueCode ?? '-',
                                      ),
                                      ResultInfoText(
                                        label: "Tipe",
                                        value:
                                            registration.extras?.type
                                                ?.toUpperCase() ??
                                            '-',
                                      ),
                                      registration.seat?.label?.isNotEmpty ??
                                              false
                                          ? ResultInfoText(
                                            label: "Kursi",
                                            value:
                                                registration.seat?.label ?? '-',
                                          )
                                          : SizedBox.shrink(),
                                      ResultInfoText(
                                        label: "Nama",
                                        value: registration.name ?? '-',
                                      ),
                                      registration.phone?.isNotEmpty ?? false
                                          ? ResultInfoText(
                                            label: "Nomor HP",
                                            value: registration.phone ?? '-',
                                          )
                                          : SizedBox.shrink(),
                                      ResultInfoText(
                                        label: "Email",
                                        value: registration.email ?? '-',
                                      ),
                                      registration
                                                  .extras
                                                  ?.jobTitle
                                                  ?.isNotEmpty ??
                                              false
                                          ? ResultInfoText(
                                            label: "Pekerjaan",
                                            value:
                                                registration.extras?.jobTitle ??
                                                '-',
                                          )
                                          : SizedBox.shrink(),
                                      registration
                                                  .extras
                                                  ?.organization
                                                  ?.isNotEmpty ??
                                              false
                                          ? ResultInfoText(
                                            label: "Institusi",
                                            value:
                                                registration
                                                    .extras
                                                    ?.organization ??
                                                '-',
                                          )
                                          : SizedBox.shrink(),
                                    ],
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
