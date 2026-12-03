import 'package:flutter/material.dart';

import '../l10n/ug.dart';
import '../services/diyanet_api.dart';
import '../services/prayer_api.dart';

/// Üç basamaklı seçim: 1) Dövlet/ülke  2) Vilayet/büyük şehir  3) İlçe/küçük yer.
/// Yazarak arama yapılabilir (listenin üstüne yazınca süzülür). Elle yazmak gerekmez.
class LocationPicker extends StatefulWidget {
  /// Kullanıcı "Bu yeri kullan"a basınca çağrılır.
  final Future<void> Function(SavedLocation loc) onPicked;
  const LocationPicker({super.key, required this.onPicked});

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  List<Place> _countries = [], _cities = [], _districts = [];
  Place? _country, _city, _district;
  bool _loadC = true, _loadCity = false, _loadD = false, _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  String _short(Object e) => Ug.loadFailed(e);

  Future<void> _loadCountries() async {
    setState(() {
      _loadC = true;
      _error = null;
    });
    try {
      _countries = await DiyanetApi.countries();
    } catch (e) {
      _error = '${Ug.listFailed}. ${_short(e)}';
    }
    if (mounted) setState(() => _loadC = false);
  }

  Future<void> _pickCountry(Place? p) async {
    if (p == null) return;
    setState(() {
      _country = p;
      _city = null;
      _district = null;
      _cities = [];
      _districts = [];
      _loadCity = true;
      _error = null;
    });
    try {
      _cities = await DiyanetApi.cities(p.id);
    } catch (e) {
      _error = '${Ug.listFailed}. ${_short(e)}';
    }
    if (!mounted) return;
    setState(() => _loadCity = false);
    if (_cities.length == 1) await _pickCity(_cities.first);
  }

  Future<void> _pickCity(Place? p) async {
    if (p == null) return;
    setState(() {
      _city = p;
      _district = null;
      _districts = [];
      _loadD = true;
      _error = null;
    });
    try {
      _districts = await DiyanetApi.districts(p.id);
    } catch (e) {
      _error = '${Ug.listFailed}. ${_short(e)}';
    }
    if (!mounted) return;
    setState(() {
      _loadD = false;
      if (_districts.length == 1) _district = _districts.first;
    });
  }

  Future<void> _use() async {
    final d = _district, c = _city, k = _country;
    if (d == null || c == null || k == null) return;
    final parts = <String>[d.name];
    if (c.name != d.name) parts.add(c.name);
    parts.add(k.name);
    setState(() => _busy = true);
    try {
      await widget.onPicked(SavedLocation.diyanet(d.id, parts.join('، ')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _menu({
    required Key key,
    required String label,
    required List<Place> items,
    required Place? value,
    required bool enabled,
    required bool loading,
    required ValueChanged<Place?> onSelected,
  }) {
    return DropdownMenu<Place>(
      key: key,
      enabled: enabled && !loading,
      expandedInsets: EdgeInsets.zero,
      label: Text(loading ? Ug.listLoading : label),
      initialSelection: value,
      enableFilter: true,
      requestFocusOnTap: true,
      menuHeight: 320,
      dropdownMenuEntries: [
        for (final p in items) DropdownMenuEntry<Place>(value: p, label: p.label),
      ],
      onSelected: onSelected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _menu(
        key: ValueKey('country-${_countries.length}'),
        label: Ug.countryPick,
        items: _countries,
        value: _country,
        enabled: _countries.isNotEmpty,
        loading: _loadC,
        onSelected: _pickCountry,
      ),
      const SizedBox(height: 10),
      _menu(
        key: ValueKey('city-${_country?.id}-${_cities.length}'),
        label: _country == null ? Ug.pickCountryFirst : Ug.regionLabel,
        items: _cities,
        value: _city,
        enabled: _country != null && _cities.isNotEmpty,
        loading: _loadCity,
        onSelected: _pickCity,
      ),
      const SizedBox(height: 10),
      _menu(
        key: ValueKey('dist-${_city?.id}-${_districts.length}'),
        label: _city == null ? Ug.pickRegionFirst : Ug.districtLabel,
        items: _districts,
        value: _district,
        enabled: _city != null && _districts.isNotEmpty,
        loading: _loadD,
        onSelected: (p) => setState(() => _district = p),
      ),
      if (_error != null)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(children: [
            Expanded(child: Text(_error!, style: const TextStyle(color: Colors.red))),
            TextButton(
              onPressed: _country == null
                  ? _loadCountries
                  : (_city == null ? () => _pickCountry(_country) : () => _pickCity(_city)),
              child: Text(Ug.retry),
            ),
          ]),
        ),
      const SizedBox(height: 10),
      FilledButton(
        onPressed: (_district == null || _busy) ? null : _use,
        child: Text(Ug.useThisPlace),
      ),
    ]);
  }
}
