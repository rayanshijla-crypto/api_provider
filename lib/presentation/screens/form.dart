import 'package:api_provider/presentation/provider/provider.dart';
import 'package:api_provider/presentation/screens/employee_respons.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class EmployeeFormScreen extends StatefulWidget {
  final bool isEdit;
  final int? index;
  final Employee? existingEmployee;

  const EmployeeFormScreen({
    super.key,
    required this.isEdit,
    this.index,
    this.existingEmployee,
  });

  @override
  State<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _salaryController;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.existingEmployee?.employeeName ?? '');
    _ageController =
        TextEditingController(text: widget.existingEmployee?.employeeAge ?? '');
    _salaryController = TextEditingController(
        text: widget.existingEmployee?.employeeSalary ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployeeProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? "Edit Employee" : "Add Employee"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Employee Name"),
                validator: (v) =>
                    v!.isEmpty ? "Please enter employee name" : null,
              ),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(labelText: "Age"),
                validator: (v) => v!.isEmpty ? "Please enter age" : null,
              ),
              TextFormField(
                controller: _salaryController,
                decoration: const InputDecoration(labelText: "Salary"),
                validator: (v) => v!.isEmpty ? "Please enter salary" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newEmployee = Employee(
                      id: DateTime.now().millisecondsSinceEpoch,
                      employeeName: _nameController.text,
                      employeeSalary: _salaryController.text,
                      employeeAge: _ageController.text, profileImage: '',
                    );

                    if (widget.isEdit) {
                      final body = {"name":_nameController.text,"salary":_salaryController.text,"age":_ageController.text};
                     provider.updateEmployee(id: widget.existingEmployee!.id,body:body );
                    } else {
                      provider.createEmployee(newEmployee);
                    }

                    Navigator.pop(context);

                  }
                },
                child:
                    Text(widget.isEdit ? "Update Employee" : "Add Employee"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
