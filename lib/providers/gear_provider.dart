import 'package:flutter/material.dart';
import '../models/gear_model.dart';
import '../services/db_helper.dart';

class GearProvider with ChangeNotifier {
  List<GearModel> _gears = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _selectedFilter = 'Semua';

  List<GearModel> get gears {
    if (_selectedFilter == 'Semua') {
      return _gears;
    }
    return _gears.where((gear) => gear.status == _selectedFilter).toList();
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedFilter => _selectedFilter;

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  Future<void> loadGears() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _gears = await DbHelper.instance.getAllGears();
    } catch (e) {
      _errorMessage = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addGear(GearModel gear) async {
    try {
      await DbHelper.instance.insertGear(gear);
      await loadGears();
    } catch (e) {
      _errorMessage = 'Gagal menambah data: $e';
      notifyListeners();
    }
  }

  Future<void> updateGear(GearModel gear) async {
    try {
      await DbHelper.instance.updateGear(gear);
      await loadGears();
    } catch (e) {
      _errorMessage = 'Gagal memperbarui data: $e';
      notifyListeners();
    }
  }

  Future<void> deleteGear(int id) async {
    try {
      await DbHelper.instance.deleteGear(id);
      await loadGears();
    } catch (e) {
      _errorMessage = 'Gagal menghapus data: $e';
      notifyListeners();
    }
  }
}
