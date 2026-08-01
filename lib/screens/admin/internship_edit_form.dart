import 'package:flutter/material.dart';
import '../../models/internship_model.dart';
import '../../services/internship_service.dart';
import 'home.dart';

class InternshipEditForm extends StatefulWidget {
  final Internship? internship;

  const InternshipEditForm({super.key, this.internship});

  @override
  State<InternshipEditForm> createState() => _InternshipEditFormState();
}

class _InternshipEditFormState extends State<InternshipEditForm> {
  final _formKey = GlobalKey<FormState>();
  final InternshipService _service = InternshipService();

  late TextEditingController _titleController;
  late TextEditingController _roleController;
  late TextEditingController _descriptionController;
  late TextEditingController _scholarshipController;
  late TextEditingController _durationController;
  late TextEditingController _skillsController;
  late TextEditingController _supportedByController;
  late TextEditingController _rewardsController;

  DateTime _applicationDeadline = DateTime.now().add(const Duration(days: 14));
  DateTime _startDate = DateTime.now().add(const Duration(days: 30));

  bool _isSaving = false;

  bool get _isEditing => widget.internship != null;

  @override
  void initState() {
    super.initState();
    final i = widget.internship;
    _titleController = TextEditingController(text: i?.title ?? '');
    _roleController = TextEditingController(text: i?.role ?? '');
    _descriptionController = TextEditingController(text: i?.description ?? '');
    _scholarshipController = TextEditingController(text: i?.scholarship ?? '');
    _durationController = TextEditingController(text: i?.duration ?? '');
    _skillsController = TextEditingController(text: i?.skills.join(', ') ?? '');
    _supportedByController = TextEditingController(text: i?.supportedBy ?? '');
    _rewardsController = TextEditingController(text: i?.rewards ?? '');
    if (i != null) {
      _applicationDeadline = i.applicationDeadline;
      _startDate = i.startDate;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _roleController.dispose();
    _descriptionController.dispose();
    _scholarshipController.dispose();
    _durationController.dispose();
    _skillsController.dispose();
    _supportedByController.dispose();
    _rewardsController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isDeadline}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isDeadline ? _applicationDeadline : _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        if (isDeadline) {
          _applicationDeadline = picked;
        } else {
          _startDate = picked;
        }
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final internship = Internship(
      id: widget.internship?.id,
      title: _titleController.text.trim(),
      role: _roleController.text.trim(),
      description: _descriptionController.text.trim(),
      scholarship: _scholarshipController.text.trim(),
      duration: _durationController.text.trim(),
      skills: _skillsController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList(),
      supportedBy: _supportedByController.text.trim(),
      rewards: _rewardsController.text.trim(),
      applicationDeadline: _applicationDeadline,
      startDate: _startDate,
    );

    try {
      if (_isEditing) {
        await _service.updateInternship(widget.internship!.id!, internship);
      } else {
        await _service.addInternship(internship);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to save: $e')));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F1F8),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [adminPurple, ratePink],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        title: Text(
          _isEditing ? 'Edit Internship' : 'Add Internship',
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _roleController,
              decoration: const InputDecoration(labelText: 'Role'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _supportedByController,
              decoration: const InputDecoration(labelText: 'Supported By'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rewardsController,
              decoration: const InputDecoration(labelText: 'Rewards'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _scholarshipController,
              decoration: const InputDecoration(labelText: 'Scholarship'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _durationController,
              decoration: const InputDecoration(labelText: 'Duration'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _skillsController,
              decoration: const InputDecoration(
                labelText: 'Skills (comma separated)',
                hintText: 'e.g. Python, SQL, Communication',
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 20),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Application Deadline'),
              subtitle: Text(
                '${_applicationDeadline.year}-${_applicationDeadline.month.toString().padLeft(2, '0')}-${_applicationDeadline.day.toString().padLeft(2, '0')}',
              ),
              trailing: const Icon(Icons.calendar_today, color: adminPurple),
              onTap: () => _pickDate(isDeadline: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Start Date'),
              subtitle: Text(
                '${_startDate.year}-${_startDate.month.toString().padLeft(2, '0')}-${_startDate.day.toString().padLeft(2, '0')}',
              ),
              trailing: const Icon(Icons.calendar_today, color: adminPurple),
              onTap: () => _pickDate(isDeadline: false),
            ),
            const SizedBox(height: 24),
            _isSaving
                ? const Center(
                    child: CircularProgressIndicator(color: adminPurple),
                  )
                : ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: adminPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(_isEditing ? 'Save Changes' : 'Add Internship'),
                  ),
          ],
        ),
      ),
    );
  }
}
