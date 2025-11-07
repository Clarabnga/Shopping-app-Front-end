import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shopping_app/models/address_model.dart';

class AddAddressPage extends StatefulWidget {
  final Address? addressToEdit;

  const AddAddressPage({super.key, this.addressToEdit});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  final _formKey = GlobalKey<FormState>();
  final _streetController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _countryController = TextEditingController();
  final _cityController = TextEditingController();
  bool _isGettingLocation = false;

  @override
  void dispose() {
    _streetController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  void initState(){
    super.initState();
    if(widget.addressToEdit != null){
       _streetController.text = widget.addressToEdit!.street;
      _cityController.text = widget.addressToEdit!.city;
      _postalCodeController.text = widget.addressToEdit!.postalCode;
      _countryController.text = widget.addressToEdit!.country;
    }
    }

  Future<void> _getCurrentLocationAndFillForm() async {
    setState(() {
      _isGettingLocation = true;
    });
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Location permission denied.')));
          return;
        }
      }
      final Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      final List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks.first;

        _streetController.text = place.street ?? '';
        _cityController.text = place.locality ?? '';
        _postalCodeController.text = place.postalCode ?? '';
        _countryController.text = place.country ?? '';
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error getting location $e')));
    } finally {
      setState(() {
        _isGettingLocation = false;
      });
    }
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final newAddress = Address(
          street: _streetController.text,
          postalCode: _postalCodeController.text,
          country: _countryController.text,
          city: _cityController.text);
      Navigator.of(context).pop(newAddress);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Address')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                onPressed:
                    _isGettingLocation ? null : _getCurrentLocationAndFillForm,
                icon: _isGettingLocation
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.my_location),
                label: const Text('Use My Current Location'),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _streetController,
                decoration: const InputDecoration(labelText: 'Street Address'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a street' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _cityController,
                decoration: const InputDecoration(labelText: 'City'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a city' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _postalCodeController,
                decoration: const InputDecoration(labelText: 'Postal Code'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a postal code' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _countryController,
                decoration: const InputDecoration(labelText: 'Country'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a country' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveAddress,
                child: const Text('Save Address'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
