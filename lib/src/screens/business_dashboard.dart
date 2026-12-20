// FogHarbor - Dashboard Screen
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
          loading: () => const Text('FogHarbor'),
          error: (_, __) => const Text('FogHarbor'),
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
              'FOG PIER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Palatino',
                letterSpacing: 2.4,
                fontSize: 12,
                color: KitTheme.amber,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Lanterns in the fog',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Palatino',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: KitTheme.navy,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Lanterns, pilots, and mooring returns stay on this device.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Palatino',
                fontSize: 15,
                color: Color(0xFF5A6774),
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
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _FogChip(label: 'Lanterns', value: '$total'),
                    _FogChip(label: 'Ready', value: '$ready'),
                    _FogChip(label: 'Out', value: '$held'),
                    _FogChip(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 8),
            rentalsAsync.when(
              data: (rentals) {
                final active = rentals
                    .where((r) => r.status == RentalConstants.statusActive)
                    .length;
                final overdue = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _FogChip(label: 'Open moorings', value: '$active'),
                    _FogChip(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _FogAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Lantern',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const EquipmentFormScreen())),
            ),
            const SizedBox(height: 8),
            _FogAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Mooring',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CreateRentalScreen())),
            ),
            const SizedBox(height: 8),
            _FogAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Pilot',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CustomerFormScreen())),
            ),
            const SizedBox(height: 8),
            _FogAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Lantern',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _FogChip extends StatelessWidget {
  final String label;
  final String value;
  const _FogChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: KitTheme.navy,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Palatino',
                  color: KitTheme.amber,
                  fontSize: 13)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Palatino',
                  color: KitTheme.fog,
                  fontSize: 24,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _FogAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _FogAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: KitTheme.navy,
          side: const BorderSide(color: KitTheme.navy, width: 1.4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: 'Palatino', fontWeight: FontWeight.w700)),
      ),
    );
  }
}
