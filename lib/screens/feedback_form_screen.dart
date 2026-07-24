import 'package:flutter/material.dart';

class FeedbackFormScreen extends StatefulWidget {
  const FeedbackFormScreen({super.key});

  @override
  State<FeedbackFormScreen> createState() => _FeedbackFormScreenState();
}

class _FeedbackFormScreenState extends State<FeedbackFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _commentsController = TextEditingController();

  bool _isSubmitting = false;
  String? _successMessage;

  final List<Map<String, String>> _submittedFeedback = [];

  Future<void> _submitForm() async {
    // Step 1: ask the Form to validate itself
    final isValid = _formKey.currentState!.validate();
    if (!isValid) return; // stop here if any field failed validation

    setState(() {
      _isSubmitting = true;
      _successMessage = null;
    });

    // Simulate sending data to a server
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _submittedFeedback.add({
        'name': _nameController.text,
        'email': _emailController.text,
        'comments': _commentsController.text,
      });
      _isSubmitting = false;
      _successMessage = 'Thank you, your feedback was submitted!';

      _nameController.clear();
      _emailController.clear();
      _commentsController.clear();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _commentsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _commentsController,
                decoration: const InputDecoration(labelText: 'Comments'),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your feedback';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              _isSubmitting
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('Submit'),
                    ),
              if (_successMessage != null) ...[
                const SizedBox(height: 16),
                Text(
                  _successMessage!,
                  style: const TextStyle(color: Colors.green),
                ),
              ],
              const SizedBox(height: 24),
              if (_submittedFeedback.isNotEmpty) ...[
                const Text(
                  'Submitted Feedback',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                ..._submittedFeedback.map(
                  (entry) => Card(
                    child: ListTile(
                      title: Text(entry['name'] ?? ''),
                      subtitle: Text('${entry['email']}\n${entry['comments']}'),
                      isThreeLine: true,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
