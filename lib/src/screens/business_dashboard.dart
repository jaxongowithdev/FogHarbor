// KelpCrate - Dashboard Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import '../utils/kit_theme.dart';
import '../utils/rental_constants.dart';
import 'app_preferences.dart';
import 'equipment_form_screen.dart';
import 'customer_form_screen.dart';
import 'create_rental_screen.dart';
import 'rental_list_view.dart';

class BusinessDashboard extends ConsumerWidget {
  const BusinessDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipmentAsync = ref.watch(equipmentListProvider);
    final rentalsAsync = ref.watch(rentalOrdersProvider);
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: settingsAsync.when(
          data: (settings) => Text(settings.businessName),
          loading: () => const Text('KelpCrate'),
          error: (_, __) => const Text('KelpCrate'),
        ),
        actions: [
          IconButton(
            key: const ValueKey('settings_button'),
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AppPreferences()));
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(equipmentListProvider);
          ref.invalidate(rentalOrdersProvider);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const Text(
              'KELP DOCK',
              style: TextStyle(
                fontFamily: 'Georgia',
                letterSpacing: 2.2,
                fontSize: 12,
                color: KitTheme.tide,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Fronds on the tide line',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: KitTheme.kelp,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Fronds, divers, and crate returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 15,
                color: Color(0xFF4A655A),
              ),
            ),
            const SizedBox(height: 16),
            equipmentAsync.when(
              data: (equipment) {
                final total = equipment.length;
                final ready = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentAvailable)
                    .length;
                final held = equipment
                    .where((e) => e.status == RentalConstants.equipmentRented)
                    .length;
                final rest = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentMaintenance)
                    .length;
                return Column(
                  children: [
                    _TideRow(label: 'Fronds in crate', value: '$total'),
                    _TideRow(label: 'Ready on the dock', value: '$ready'),
                    _TideRow(label: 'Out with divers', value: '$held'),
                    _TideRow(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            rentalsAsync.when(
              data: (rentals) {
                final active = rentals
                    .where((r) => r.status == RentalConstants.statusActive)
                    .length;
                final overdue = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                return Column(
                  children: [
                    _TideRow(label: 'Open crates', value: '$active'),
                    _TideRow(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _KelpAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Frond',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const EquipmentFormScreen())),
            ),
            const SizedBox(height: 8),
            _KelpAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Crate',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CreateRentalScreen())),
            ),
            const SizedBox(height: 8),
            _KelpAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Diver',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CustomerFormScreen())),
            ),
            const SizedBox(height: 8),
            _KelpAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Frond',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _TideRow extends StatelessWidget {
  final String label;
  final String value;
  const _TideRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: KitTheme.line),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 28,
            decoration: BoxDecoration(
              color: KitTheme.kelp,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontFamily: 'Georgia',
                    color: Color(0xFF4A655A),
                    fontSize: 15)),
          ),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Georgia',
                  color: KitTheme.kelp,
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _KelpAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _KelpAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: KitTheme.kelp,
          foregroundColor: KitTheme.foam,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: 'Georgia', fontWeight: FontWeight.w700)),
      ),
    );
  }
}
