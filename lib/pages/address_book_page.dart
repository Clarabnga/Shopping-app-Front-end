import 'package:flutter/material.dart';
import 'package:shopping_app/core/address_service.dart';
import 'package:shopping_app/models/address_model.dart';
import 'package:shopping_app/pages/shipping_options_page.dart';
import 'add_address_page.dart';

class AddressBookPage extends StatefulWidget {
  const AddressBookPage({super.key});

  @override
  State<AddressBookPage> createState() => _AddressBookPageState();
}

class _AddressBookPageState extends State<AddressBookPage> {
  final AddressService _addressService = AddressService();
  List<Address> _addresses = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  Future<void> _loadAddresses() async {
    final loadedAddresses = await _addressService.loadAddresses();
    setState(() {
      _addresses = loadedAddresses;
      _isLoading = false;
    });
  }

  Future<void> _saveAddresses() async {
    await _addressService.SaveAddress(_addresses);
  }


  void _navigateAndAddAddress() async {
    final newAddress = await Navigator.push<Address>(
      context,
      MaterialPageRoute(builder: (context) => const AddAddressPage()),
    );

    if (newAddress != null) {
      setState(() {
        _addresses.add(newAddress);
      });
      await _saveAddresses();
    }
  }

  void _navigateAndEditAddress(int index) async {
    final updatedAddress = await Navigator.push<Address>(
      context,
      MaterialPageRoute(builder: (context) => AddAddressPage(addressToEdit: _addresses[index])),
    );

    if (updatedAddress != null) {
      setState(() {
        _addresses[index] = updatedAddress;
      });
      await _saveAddresses();
    }
  }

  void _deleteAddress(int index) {
    setState(() {
      _addresses.removeAt(index);
    });
    _saveAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Address Book')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _addresses.isEmpty
              ? const Center(child: Text('No addresses saved yet.'))
              : ListView.builder(
                  itemCount: _addresses.length,
                  itemBuilder: (context, index) {
                    final address = _addresses[index];
                    return ListTile(
                      onTap: () {
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const ShippingPage()));
                      },
                      title: Text(address.street),
                      subtitle: Text('${address.city}, ${address.postalCode}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit), onPressed: () => _navigateAndEditAddress(index)),
                          IconButton(icon: const Icon(Icons.delete), color: Colors.red, onPressed: () => _deleteAddress(index)),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateAndAddAddress,
        child: const Icon(Icons.add),
      ),
    );
  }
}
