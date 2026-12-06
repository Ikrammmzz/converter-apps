import 'package:flutter/material.dart';

import '../../../state/converter_controller.dart';

class CurrencyRateStatus extends StatelessWidget {
  const CurrencyRateStatus({super.key, required this.controller});

  final ConverterController controller;
  static String _twoDigits(int value) => value.toString().padLeft(2, '0');

  static String _date(DateTime date) {
    return '${_twoDigits(date.day)}/${_twoDigits(date.month)}/${date.year}';
  }

  static String _dateRange(List<DateTime> dates) {
    if (dates.isEmpty) return '';
    if (dates.first == dates.last) return _date(dates.first);
    return '${_date(dates.first)} – ${_date(dates.last)}';
  }

  static String _checkedTime(DateTime date) {
    return '${_date(date)} ${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      final snapshot = controller.currencyRates;
      // Tanggal referensi bisa berbeda antar mata uang. Urutkan sebelum merangkum.
      final dates = snapshot?.dates.values.toList() ?? [];
      dates.sort();

      final dateLabel = _dateRange(dates);
      final error = controller.rateError;
      final isLoading = controller.isLoadingRates;

      return Column(
        children: [
          if (isLoading) ...[
            const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(height: 8),
            const Text('Memperbarui kurs…'),
          ],
          if (error != null) Text(error, textAlign: TextAlign.center),
          if (snapshot != null) ...[
            Text(
              'Frankfurter • Kurs referensi\nTanggal kurs: $dateLabel',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              'Diperiksa: ${_checkedTime(snapshot.checkedAt.toLocal())}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          TextButton.icon(
            onPressed: isLoading ? null : controller.refreshRates,
            icon: const Icon(Icons.refresh, size: 18),
            label: Text(error != null ? 'Coba lagi' : 'Perbarui kurs'),
          ),
        ],
      );
    },
  );
}
