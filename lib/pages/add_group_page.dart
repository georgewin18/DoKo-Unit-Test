import 'package:flutter/material.dart';
import 'package:app/models/task_group_model.dart';
import 'package:app/db/task_group_db_helper.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddGroupPage extends StatefulWidget {
  const AddGroupPage({super.key});

  @override
  State<AddGroupPage> createState() => _AddGroupPageState();
}

class _AddGroupPageState extends State<AddGroupPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _groupNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _memberController = TextEditingController();

  final List<Map<String, String>> members = [
    {"name": "You", "role": "Owner"},
  ];

  void _addMember() {
    if (_memberController.text.trim().isEmpty) return;
    setState(() {
      members.add({"name": _memberController.text.trim(), "role": "Member"});
      _memberController.clear();
    });
  }

  void _removeMember(int index) {
    setState(() {
      members.removeAt(index);
    });
  }

  Future<void> _saveGroup(BuildContext context) async {
    final title = _groupNameController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Group name cannot be empty")),
      );
      return;
    }

    final newGroup = TaskGroup(
      name: title,
      description: description.isNotEmpty ? description : "No description",
      createdAt: DateTime.now().toIso8601String(),
    );

    int newGroupId;
    try {
      newGroupId = await TaskGroupDBHelper.insertTaskGroup(newGroup);
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Group name must be unique",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: const Color(0xFFFF5454),
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return;
    }

    if (newGroupId != 0) {
      final TaskGroup? newlyCreatedGroup =
          await TaskGroupDBHelper.getTaskGroupById(newGroupId);

      if (newlyCreatedGroup != null && mounted) {
        Navigator.pop(context, newlyCreatedGroup);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Error: Could not retrieve the created group.")),
          );
          Navigator.pop(context);
        }
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to save the group.")),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Add Group",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const Text(
                  "Group Name ",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _groupNameController,
                  decoration: InputDecoration(
                    hintText: "Add Group Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? "Group name cannot be empty"
                          : null,
                ),
                const SizedBox(height: 16),

                const Text(
                  "Description",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const Text(
                  "Add Group Member",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _memberController,
                        decoration: InputDecoration(
                          hintText: "Type member's email or username",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                const SizedBox(height: 24),

                ...members.asMap().entries.map((entry) {
                  final index = entry.key;
                  final member = entry.value;
                  final isOwner = member["role"] == "Owner";
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(member["name"]![0]),
                    ),
                    title: Text(member["name"]!),
                    subtitle: Text(member["role"]!),
                    trailing: !isOwner
                        ? TextButton(
                            onPressed: () => _removeMember(index),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFFFF9292),
                              side: const BorderSide(color: Color(0xFFFF9292)),
                            ),
                            child: const Text("Remove"),
                          )
                        : null,
                  );
                }),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          height: 45,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7B6EF2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _saveGroup(context);
              }
            },
            child: const Text(
              "Save",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
