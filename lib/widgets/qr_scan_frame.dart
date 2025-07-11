import 'package:cl_alco_ticketing_mobile/extensions/mediaquery_extensions.dart';
import 'package:flutter/material.dart';

class QrScanFrame extends StatelessWidget {
  const QrScanFrame({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.mediaQuery.width * 0.7,
      height: context.mediaQuery.width * 0.7,
      child: Stack(
        children: [
          // Top-left corner
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                border: Border(
                  top: BorderSide(color: Colors.white, width: 7),
                  left: BorderSide(color: Colors.white, width: 7),
                ),
              ),
            ),
          ),
          // Top-right corner
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                border: Border(
                  top: BorderSide(color: Colors.white, width: 7),
                  right: BorderSide(color: Colors.white, width: 7),
                ),
              ),
            ),
          ),
          // Bottom-left corner
          Positioned(
            bottom: 0,
            left: 0,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                border: Border(
                  bottom: BorderSide(color: Colors.white, width: 7),
                  left: BorderSide(color: Colors.white, width: 7),
                ),
              ),
            ),
          ),
          // Bottom-right corner
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),

                border: Border(
                  bottom: BorderSide(color: Colors.white, width: 7),
                  right: BorderSide(color: Colors.white, width: 7),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
