import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/task_entity.dart';
import '../controllers/home_controller.dart';

class AddEditTaskPage extends StatefulWidget {
  final TaskEntity? task;

  const AddEditTaskPage({super.key, this.task});

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage> {
  final _formKey = GlobalKey<FormState>();

  late String _title;
  late String? _description;
  late DateTime? _reminderDateTime;
  final HomeController _homeController = Get.find();

  @override
  void initState() {
    super.initState();
    _title = widget.task?.title ?? '';
    _description = widget.task?.description;
    _reminderDateTime = widget.task?.reminderDateTime;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        elevation: 0,
        title: Text(
          widget.task == null ? "Create Task" : "Edit Task",
          style: const TextStyle(fontSize: 18),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),

      // BODY
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card Section
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Task Details",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Fill in the information for your new task",
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),

                      // TITLE FIELD
                      const Text(
                        "Task Title *",
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        maxLength: 200,
                        initialValue: _title,
                        decoration: InputDecoration(
                          hintText: "Enter task title",
                          counterText: "",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (value) =>
                        value == null || value.isEmpty
                            ? "Please enter a title"
                            : null,
                        onSaved: (value) => _title = value!,
                      ),
                      const SizedBox(height: 20),

                      // DESCRIPTION FIELD
                      const Text(
                        "Description (Optional)",
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        maxLength: 1000,
                        initialValue: _description,
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText: "Enter task description",
                          counterText: "",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onSaved: (value) => _description = value,
                      ),
                      const SizedBox(height: 20),

                      // REMINDER DATE & TIME
                      const Text(
                        "Reminder Date & Time (Optional)",
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      InkWell(
                        onTap: _pickDateTime,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 14),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Text(
                                _reminderDateTime == null
                                    ? "Select date & time"
                                    : DateFormat("MM/dd/yyyy  hh:mm a")
                                    .format(_reminderDateTime!),
                                style: const TextStyle(fontSize: 15),
                              ),
                              const Spacer(),
                              const Icon(Icons.calendar_today_outlined),
                              const SizedBox(width: 10),
                              const Icon(Icons.access_time),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: _saveTask,
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: const Text(
                      "Save Task",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // PICK DATE & TIME
  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _reminderDateTime ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      if (!mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(
          _reminderDateTime ?? DateTime.now(),
        ),
      );

      if (time != null) {
        setState(() {
          _reminderDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  // SAVE TASK
  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (widget.task == null) {
        _homeController.addTask(_title, _description, _reminderDateTime);
      } else {
        _homeController.updateTask(TaskEntity(
          id: widget.task!.id,
          title: _title,
          description: _description,
          isCompleted: widget.task!.isCompleted,
          reminderDateTime: _reminderDateTime,
        ));
      }

      Get.back();
    }
  }
}
