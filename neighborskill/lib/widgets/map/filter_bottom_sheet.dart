import 'package:flutter/material.dart';
import 'package:neighborskill/config/theme.dart';
import 'package:neighborskill/models/skill_model.dart';

class FilterBottomSheet extends StatefulWidget {
  final String selectedCategory;
  final double selectedDistance;
  final List<String> selectedAvailability;
  final Function(String, double, List<String>) onApplyFilters;

  const FilterBottomSheet({
    Key? key,
    required this.selectedCategory,
    required this.selectedDistance,
    required this.selectedAvailability,
    required this.onApplyFilters,
  }) : super(key: key);

  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String _selectedCategory;
  late double _selectedDistance;
  late List<String> _selectedAvailability;

  final List<Map<String, dynamic>> _availabilityOptions = [
    {'id': 'pazartesi_sabah', 'name': 'Pazartesi Sabah'},
    {'id': 'pazartesi_öğle', 'name': 'Pazartesi Öğle'},
    {'id': 'pazartesi_akşam', 'name': 'Pazartesi Akşam'},
    {'id': 'salı_sabah', 'name': 'Salı Sabah'},
    {'id': 'salı_öğle', 'name': 'Salı Öğle'},
    {'id': 'salı_akşam', 'name': 'Salı Akşam'},
    {'id': 'çarşamba_sabah', 'name': 'Çarşamba Sabah'},
    {'id': 'çarşamba_öğle', 'name': 'Çarşamba Öğle'},
    {'id': 'çarşamba_akşam', 'name': 'Çarşamba Akşam'},
    {'id': 'perşembe_sabah', 'name': 'Perşembe Sabah'},
    {'id': 'perşembe_öğle', 'name': 'Perşembe Öğle'},
    {'id': 'perşembe_akşam', 'name': 'Perşembe Akşam'},
    {'id': 'cuma_sabah', 'name': 'Cuma Sabah'},
    {'id': 'cuma_öğle', 'name': 'Cuma Öğle'},
    {'id': 'cuma_akşam', 'name': 'Cuma Akşam'},
    {'id': 'cumartesi_sabah', 'name': 'Cumartesi Sabah'},
    {'id': 'cumartesi_öğle', 'name': 'Cumartesi Öğle'},
    {'id': 'cumartesi_akşam', 'name': 'Cumartesi Akşam'},
    {'id': 'pazar_sabah', 'name': 'Pazar Sabah'},
    {'id': 'pazar_öğle', 'name': 'Pazar Öğle'},
    {'id': 'pazar_akşam', 'name': 'Pazar Akşam'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
    _selectedDistance = widget.selectedDistance;
    _selectedAvailability = List.from(widget.selectedAvailability);
  }

  void _resetFilters() {
    setState(() {
      _selectedCategory = '';
      _selectedDistance = 5.0;
      _selectedAvailability = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Filtreleme',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: _resetFilters,
                child: const Text('Temizle'),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Kategoriler
          const Text(
            'Kategori',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCategoryChip('', 'Tümü'),
                ...SkillModel.categories.map((category) {
                  return _buildCategoryChip(
                    category,
                    SkillModel.categoryNames[category] ?? 'Kategori',
                    icon: SkillModel.categoryIcons[category],
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Mesafe
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mesafe',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '${_selectedDistance.toStringAsFixed(1)} km',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          Slider(
            value: _selectedDistance,
            min: 0.5,
            max: 10.0,
            divisions: 19,
            activeColor: AppTheme.primaryColor,
            inactiveColor: AppTheme.primaryColor.withOpacity(0.2),
            label: '${_selectedDistance.toStringAsFixed(1)} km',
            onChanged: (value) {
              setState(() {
                _selectedDistance = value;
              });
            },
          ),
          const SizedBox(height: 20),

          // Müsaitlik
          const Text(
            'Müsaitlik',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: _availabilityOptions.map((option) {
              final bool isSelected = _selectedAvailability.contains(option['id']);
              return FilterChip(
                label: Text(option['name']),
                selected: isSelected,
                selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                checkmarkColor: AppTheme.primaryColor,
                backgroundColor: Colors.grey[200],
                labelStyle: TextStyle(
                  color: isSelected ? AppTheme.primaryColor : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedAvailability.add(option['id']);
                    } else {
                      _selectedAvailability.remove(option['id']);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 30),

          // Uygula butonu
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                widget.onApplyFilters(
                  _selectedCategory,
                  _selectedDistance,
                  _selectedAvailability,
                );
              },
              child: const Text(
                'Filtreleri Uygula',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String value, String label, {String? icon}) {
    final bool isSelected = _selectedCategory == value;
    
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Text(icon),
              const SizedBox(width: 4),
            ],
            Text(label),
          ],
        ),
        selected: isSelected,
        selectedColor: AppTheme.primaryColor.withOpacity(0.2),
        backgroundColor: Colors.grey[200],
        labelStyle: TextStyle(
          color: isSelected ? AppTheme.primaryColor : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        onSelected: (selected) {
          setState(() {
            _selectedCategory = selected ? value : '';
          });
        },
      ),
    );
  }
}