import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/constants.dart';
import 'package:weather_app/features/weather/domain/entities/region_entity.dart';

class RegionSelectorSheet extends StatelessWidget {
  const RegionSelectorSheet({super.key, this.selectedRegionName});

  final String? selectedRegionName;

  static Future<RegionEntity?> show(
    BuildContext context, {
    String? selectedRegionName,
  }) {
    return showModalBottomSheet<RegionEntity>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          RegionSelectorSheet(selectedRegionName: selectedRegionName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final regions = kUzbekistanRegions
        .map(
          (r) => RegionEntity(
            name: r['name'] as String,
            lat: r['lat'] as double,
            lon: r['lon'] as double,
          ),
        )
        .toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(Icons.location_city, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Viloyatni tanlang',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Divider(),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: regions.length,
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemBuilder: (context, index) {
                  final region = regions[index];
                  final isSelected = region.name == selectedRegionName;

                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 4,
                    ),
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.location_on,
                        color: isSelected
                            ? Colors.white
                            : Theme.of(context).colorScheme.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      region.name,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(
                            Icons.check_circle,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(region),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
