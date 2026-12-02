import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/service_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class ServicePage extends StatefulWidget {
  const ServicePage({super.key});

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  final FirestoreService _firestoreService = FirestoreService();
  final AuthService _authService = AuthService();

  late final Stream<List<ServiceModel>> _servicesStream;

  final Map<String, IconData> _categories = {
    'Photography': Icons.camera_alt_outlined,
    'Videography': Icons.videocam_outlined,
    'Catering': Icons.restaurant_outlined,
    'Decoration': Icons.local_florist_outlined,
    'Sound & Lighting': Icons.music_note_outlined,
    'Event Coordination': Icons.event_note_outlined,
    'Venue Rental': Icons.location_city_outlined,
    'Entertainment': Icons.celebration_outlined,
    'Other': Icons.miscellaneous_services_outlined,
  };

  @override
  void initState() {
    super.initState();
    _servicesStream = _firestoreService.getServices();
  }

  // Display success or error messages
  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppTheme.danger : AppTheme.success,
      ),
    );
  }

  // CREATE and UPDATE service
  Future<void> _showServiceForm({ServiceModel? service}) async {
    final formKey = GlobalKey<FormState>();

    String title = service?.title ?? '';
    String description = service?.description ?? '';
    double price = service?.price ?? 0;

    String selectedCategory = _categories.containsKey(service?.category)
        ? service!.category
        : 'Photography';

    final isEditing = service != null;
    bool isSaving = false;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return PopScope(
              canPop: !isSaving,
              child: AlertDialog(
                backgroundColor: AppTheme.cream,
                title: Text(
                  isEditing ? 'Edit Service' : 'Add New Service',
                  style: const TextStyle(
                    color: AppTheme.burgundy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                content: SizedBox(
                  width: 450,
                  child: SingleChildScrollView(
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Service icon preview
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppTheme.blush,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(
                              _categories[selectedCategory],
                              color: AppTheme.burgundy,
                              size: 42,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Service title
                          TextFormField(
                            initialValue: title,
                            enabled: !isSaving,
                            decoration: const InputDecoration(
                              labelText: 'Service Title',
                              prefixIcon: Icon(Icons.title_rounded),
                            ),
                            onSaved: (value) {
                              title = value!.trim();
                            },
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Enter a service title';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          // Service description
                          TextFormField(
                            initialValue: description,
                            enabled: !isSaving,
                            maxLines: 3,
                            decoration: const InputDecoration(
                              labelText: 'Description',
                              prefixIcon: Icon(Icons.description_outlined),
                            ),
                            onSaved: (value) {
                              description = value!.trim();
                            },
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Enter a description';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          // Service category and icon
                          DropdownButtonFormField<String>(
                            initialValue: selectedCategory,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Category / Icon',
                              prefixIcon: Icon(Icons.category_outlined),
                            ),
                            items: _categories.entries
                                .map(
                                  (entry) => DropdownMenuItem<String>(
                                    value: entry.key,
                                    child: Row(
                                      children: [
                                        Icon(
                                          entry.value,
                                          color: AppTheme.burgundy,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(child: Text(entry.key)),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: isSaving
                                ? null
                                : (value) {
                                    if (value != null) {
                                      setDialogState(() {
                                        selectedCategory = value;
                                      });
                                    }
                                  },
                          ),

                          const SizedBox(height: 16),

                          // Service price
                          TextFormField(
                            initialValue: service == null
                                ? ''
                                : price.toStringAsFixed(2),
                            enabled: !isSaving,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Price (RM)',
                              prefixIcon: Icon(Icons.payments_outlined),
                            ),
                            onSaved: (value) {
                              price = double.parse(value!.trim());
                            },
                            validator: (value) {
                              final amount = double.tryParse(
                                value?.trim() ?? '',
                              );

                              if (amount == null ||
                                  !amount.isFinite ||
                                  amount < 0) {
                                return 'Enter a valid price';
                              }

                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: isSaving
                        ? null
                        : () => Navigator.pop(dialogContext),
                    child: const Text('Cancel'),
                  ),

                  FilledButton(
                    onPressed: isSaving
                        ? null
                        : () async {
                            if (!formKey.currentState!.validate()) {
                              return;
                            }

                            formKey.currentState!.save();

                            setDialogState(() {
                              isSaving = true;
                            });

                            final newService = ServiceModel(
                              id: service?.id ?? '',
                              title: title,
                              description: description,
                              category: selectedCategory,
                              price: price,
                              createdAt: service?.createdAt ?? DateTime.now(),
                            );

                            try {
                              if (isEditing) {
                                await _firestoreService.updateService(
                                  newService,
                                );
                              } else {
                                await _firestoreService.addService(newService);
                              }

                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext);
                              }

                              _showMessage(
                                isEditing
                                    ? 'Service updated successfully!'
                                    : 'Service added successfully!',
                              );
                            } catch (e) {
                              _showMessage(
                                'Unable to save service. Try again.',
                                isError: true,
                              );

                              if (dialogContext.mounted) {
                                setDialogState(() {
                                  isSaving = false;
                                });
                              }
                            }
                          },
                    child: isSaving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(isEditing ? 'Save Changes' : 'Add Service'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // DELETE service with confirmation
  Future<void> _deleteService(ServiceModel service) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Service?'),
          content: Text(
            'Are you sure you want to delete '
            '"${service.title}"?\n\n'
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppTheme.danger),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      await _firestoreService.deleteService(service.id);
      _showMessage('Service deleted successfully!');
    } catch (e) {
      _showMessage('Unable to delete service.', isError: true);
    }
  }

  // Logout
  Future<void> _logout() async {
    try {
      await _authService.logout();

      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    } catch (e) {
      _showMessage('Logout failed.', isError: true);
    }
  }

  // Service card
  Widget _buildServiceCard(ServiceModel service) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppTheme.blush),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: AppTheme.blush,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _categories[service.category] ?? Icons.event_outlined,
                    color: AppTheme.burgundy,
                    size: 30,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.darkBurgundy,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        service.category,
                        style: const TextStyle(
                          color: AppTheme.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Text(
              service.description,
              style: const TextStyle(
                color: AppTheme.charcoal,
                fontSize: 14,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 14),

            const Divider(color: AppTheme.blush),

            Row(
              children: [
                Expanded(
                  child: Text(
                    'RM ${service.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: AppTheme.burgundy,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),

                IconButton(
                  tooltip: 'Edit Service',
                  color: AppTheme.burgundy,
                  onPressed: () {
                    _showServiceForm(service: service);
                  },
                  icon: const Icon(Icons.edit_outlined),
                ),

                IconButton(
                  tooltip: 'Delete Service',
                  color: AppTheme.danger,
                  onPressed: () {
                    _deleteService(service);
                  },
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('EVENTORA'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
          ),
          const SizedBox(width: 12),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showServiceForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add Service'),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),

            // READ - Real-time Firestore records
            child: StreamBuilder<List<ServiceModel>>(
              stream: _servicesStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Unable to load services. '
                        'Please check your connection.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final services = snapshot.data ?? [];

                return ListView(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
                  children: [
                    // Dashboard banner
                    Container(
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.burgundy, AppTheme.darkBurgundy],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.celebration_outlined,
                            color: AppTheme.gold,
                            size: 38,
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            'Manage Your Services',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Every detail. Every moment.',
                            style: TextStyle(
                              color: AppTheme.gold,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 24),

                          Text(
                            '${services.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text(
                            'Total Services',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Your Services',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.darkBurgundy,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'View, edit and organise your event services.',
                      style: TextStyle(color: AppTheme.grey),
                    ),

                    const SizedBox(height: 20),

                    // Empty state
                    if (services.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.event_busy_outlined,
                              color: AppTheme.gold,
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No services yet',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Add your first event service '
                              'to get started.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppTheme.grey),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => _showServiceForm(),
                              icon: const Icon(Icons.add),
                              label: const Text('Add First Service'),
                            ),
                          ],
                        ),
                      ),

                    // Display service records
                    ...services.map(_buildServiceCard),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
