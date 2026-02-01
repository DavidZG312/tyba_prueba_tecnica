import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../domain/entities/university.dart';
import '../bloc/university_bloc.dart';
import '../bloc/university_bloc_state.dart';

class UniversityDetailPage extends StatefulWidget {
  final University university;

  const UniversityDetailPage({super.key, required this.university});

  @override
  State<UniversityDetailPage> createState() => _UniversityDetailPageState();
}

class _UniversityDetailPageState extends State<UniversityDetailPage> {
  late TextEditingController _studentCountController;
  final _formKey = GlobalKey<FormState>();
  String? _localImagePath;

  @override
  void initState() {
    super.initState();
    _studentCountController = TextEditingController(
      text: widget.university.studentCount?.toString() ?? '',
    );
    _localImagePath = widget.university.imagePath;
  }

  @override
  void dispose() {
    _studentCountController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _localImagePath = pickedFile.path;
      });
      _saveChanges();
    }
  }

  void _saveChanges() {
    final studentCount = int.tryParse(_studentCountController.text);
    final updatedUniversity = widget.university.copyWith(
      imagePath: _localImagePath,
      studentCount: studentCount,
    );
    context.read<UniversityBloc>().add(UpdateUniversity(updatedUniversity));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Detalles de la Universidad'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(),
            const SizedBox(height: 24),
            _buildHeaderSection(),
            const SizedBox(height: 24),
            _buildInfoGrid(),
            const SizedBox(height: 24),
            _buildStudentCountForm(),
            const SizedBox(height: 24),
            _buildDomainsSection(),
            const SizedBox(height: 24),
            _buildWebPagesSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.university.name,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.location_on, size: 16, color: Color(0xFF6366F1)),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '${widget.university.country}${widget.university.stateProvince != null ? ', ${widget.university.stateProvince}' : ''}',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: const Color(0xFF64748B)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoGrid() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildInfoItem(
            icon: Icons.flag_outlined,
            label: 'Código de País',
            value: widget.university.alphaTwoCode,
          ),
          Container(height: 40, width: 1, color: Colors.grey[200]),
          _buildInfoItem(
            icon: Icons.people_outline,
            label: 'Estudiantes',
            value: widget.university.studentCount?.toString() ?? 'N/A',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF6366F1)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    return Center(
      child: Stack(
        children: [
          Hero(
            tag: 'university_image_${widget.university.name}',
            child: Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: _localImagePath != null
                  ? Image.file(File(_localImagePath!), fit: BoxFit.cover)
                  : Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.indigo.shade400,
                            Colors.purple.shade400,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(
                        Icons.school,
                        size: 80,
                        color: Colors.white,
                      ),
                    ),
            ),
          ),
          Positioned(
            bottom: 12,
            right: 12,
            child: Row(
              children: [
                _buildCircularButton(
                  icon: Icons.camera_alt,
                  onPressed: () => _pickImage(ImageSource.camera),
                ),
                const SizedBox(width: 8),
                _buildCircularButton(
                  icon: Icons.photo_library,
                  onPressed: () => _pickImage(ImageSource.gallery),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: const Color(0xFF6366F1), size: 20),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildStudentCountForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Estadísticas de la universidad',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Form(
          key: _formKey,
          child: TextFormField(
            controller: _studentCountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Ingrese el número de estudiantes',
              prefixIcon: const Icon(Icons.people_outline),
              labelText: 'Número de estudiantes',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return null;
              final number = int.tryParse(value);
              if (number == null) return 'Ingrese un valor numérico';
              if (number < 0) return 'No puede ingresar un valor negativo';
              return null;
            },
            onChanged: (value) {
              if (_formKey.currentState!.validate()) {
                _saveChanges();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDomainsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dominios',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.university.domains
              .map(
                (domain) => Chip(
                  label: Text(domain),
                  backgroundColor: const Color(0xFFEEF2FF),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelStyle: const TextStyle(
                    color: Color(0xFF4338CA),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildWebPagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sitios web oficiales',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        ...widget.university.webPages.map(
          (url) => Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: ListTile(
              leading: const Icon(Icons.language, color: Color(0xFF6366F1)),
              title: Text(
                url,
                style: const TextStyle(color: Color(0xFF1E293B)),
              ),
              trailing: const Icon(
                Icons.open_in_new,
                size: 18,
                color: Colors.grey,
              ),
              onTap: () {
                // Future: Launch URL
              },
            ),
          ),
        ),
      ],
    );
  }
}
