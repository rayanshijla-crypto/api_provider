import 'package:api_provider/presentation/provider/provider.dart';
import 'package:api_provider/presentation/screens/form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
    
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<EmployeeProvider>(context, listen: false).fetchEmployees();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployeeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Employees ",style: TextStyle(color: Colors.white),),backgroundColor: Colors.blueAccent,),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.employeeList.isEmpty
              ? const Center(child: Text("No data available"))
              : Consumer(
                builder: (context, value, child) => 
                ListView.separated(
                    padding: const EdgeInsets.all(10),
                    itemCount: provider.employeeList.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final employee = provider.employeeList[index];
                      return Dismissible(
                        key: UniqueKey(),
                        direction: DismissDirection.endToStart, 
                        onDismissed: (_) {
                          provider.deleteEmployees(id:employee.id, body: {});
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                "${employee.employeeName} deleted",
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        },
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 2,
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(10),
                            leading: CircleAvatar(
                              backgroundColor: const Color.fromARGB(255, 29, 115, 220),
                              child: Text(employee.employeeName[0],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                            ),
                            title: Text(employee.employeeName,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Age: ${employee.employeeAge}"),
                                Text("salary: ${employee.employeeSalary}"),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => EmployeeFormScreen(
                                      isEdit: true,
                                      index: index,
                                      existingEmployee: employee,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              ),
      floatingActionButton: FloatingActionButton(
        backgroundColor:Colors.amber ,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EmployeeFormScreen(isEdit: false),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}