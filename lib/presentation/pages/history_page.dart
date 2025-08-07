import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/barcode_provider.dart';
import '../widgets/barcode_list_tile.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/custom_button.dart';
import '../../core/utils/data_formatter.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final barcodes = ref.watch(barcodeProvider);
    final barcodeNotifier = ref.read(barcodeProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan History'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          if (barcodes.isNotEmpty)
            PopupMenuButton<String>(
              onSelected: (value) async {
                switch (value) {
                  case 'export':
                    try {
                      await barcodeNotifier.exportToCsv();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('CSV file exported successfully!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Failed to export CSV: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                    break;
                  case 'clear':
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Clear All'),
                        content: const Text('Are you sure you want to delete all scanned barcodes?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              barcodeNotifier.clearAllBarcodes();
                              Navigator.pop(context);
                            },
                            child: const Text('Clear', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                    break;
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'export',
                  child: Row(
                    children: [
                      Icon(Icons.file_download),
                      SizedBox(width: 8),
                      Text('Export to CSV'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'clear',
                  child: Row(
                    children: [
                      Icon(Icons.delete_forever, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Clear All', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: barcodes.isEmpty
          ? EmptyStateWidget(
              title: 'No Scanned Barcodes',
              message: 'Start scanning barcodes to see them here.',
              icon: Icons.qr_code,
              actionText: 'Start Scanning',
              onActionPressed: () => Navigator.pop(context),
            )
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.grey[100],
                  child: Row(
                    children: [
                      Icon(Icons.history, color: Colors.grey[600]),
                      const SizedBox(width: 8),
                      Text(
                        '${barcodes.length} scanned barcode${barcodes.length == 1 ? '' : 's'}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 120,
                        child: CustomButton(
                          text: 'Export CSV',
                          onPressed: () async {
                            try {
                              await barcodeNotifier.exportToCsv();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('CSV file exported successfully!'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Failed to export CSV: $e'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            }
                          },
                          backgroundColor: Colors.orange,
                          textColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: barcodes.length,
                    itemBuilder: (context, index) {
                      final barcode = barcodes[index];
                      return BarcodeListTile(
                        barcode: barcode,
                        onDelete: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Delete Barcode'),
                              content: Text('Are you sure you want to delete "${barcode.code}"?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    barcodeNotifier.deleteBarcode(index);
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            ),
                          );
                        },
                        onTap: () {
                          _showBarcodeDetails(context, barcode);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  void _showBarcodeDetails(BuildContext context, barcode) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Barcode Details'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow('Code', barcode.code),
              const SizedBox(height: 12),
              _buildDetailRow('Type', barcode.type),
              const SizedBox(height: 12),
              _buildDetailRow('Scanned At', DataFormatter.formatDateTime(barcode.scannedAt)),
              const SizedBox(height: 8),
              _buildDetailRow('Relative Time', DataFormatter.getRelativeTime(barcode.scannedAt)),
              if (barcode.description != null && barcode.description!.isNotEmpty) ...[
                const SizedBox(height: 12),
                _buildDetailRow('Description', barcode.description!),
              ],
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Additional Info',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('ID: ${barcode.id}'),
                    const SizedBox(height: 4),
                    Text('Length: ${barcode.code.length} characters'),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
