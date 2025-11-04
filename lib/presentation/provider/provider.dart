import 'dart:convert';
import 'package:api_provider/presentation/screens/employee_respons.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;



class EmployeeProvider with ChangeNotifier {
  List<Employee> _employeeList = [];
  bool _isLoading = false;

  List<Employee> get employeeList => _employeeList;
  bool get isLoading => _isLoading;

  Future<void> fetchEmployees() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://dummy.restapiexample.com/api/v1/employees'),
      );
      print("working");

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = Employeeresponse.fromJson(responseData).data;
        _employeeList = data;
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> createEmployee(Employee employee) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://dummy.restapiexample.com/api/v1/create'),
        body: jsonEncode({
          "name": employee.employeeName,
          "salary": employee.employeeSalary,
          "age":employee.employeeAge,
        })
      );
      print("response   $response   response body ${response.body}");


      if (response.statusCode == 200) {
   await  fetchEmployees();
      notifyListeners();

   

        // final responseData = jsonDecode(response.body);
        // final data = Employeeresponse.fromJson(responseData).data;
        // _employeeList = data;
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> updateEmployee({required int id,required Map<String, dynamic>body}) async {
    _isLoading = true;
    notifyListeners();

    try {


      print("body $body");
      final url='https://dummy.restapiexample.com/api/v1/update/$id';
      print("url $url");
      final response = await http.put(
        Uri.parse(url),
        body: body
      );
      print("response   $response   response body ${response.body}");

      if (response.statusCode == 200) {
    await   fetchEmployees();  
        // final responseData = jsonDecode(response.body);
        // final data = Employeeresponse.fromJson(responseData).data;
        // _employeeList = data;
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  Future<void> deleteEmployees({required int id,required Map<String,dynamic>   body}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.delete(
        Uri.parse('https://dummy.restapiexample.com/public/api/v1/delete/$id'),
       
      );
      print("working");   

      if (response.statusCode == 200) {
     await fetchEmployees();
        // final responseData = jsonDecode(response.body);
        // final data = Employeeresponse.fromJson(responseData).data;
        // _employeeList = data;
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // void deleteEmployee(int index) {
  //   _employeeList.removeAt(index);
  //   notifyListeners();
  // }

  // void addEmployee(Employee employee) {
  //   _employeeList.add(employee);
  //   notifyListeners();
  // }

  // void updateEmployee(int index, Employee updatedEmployee) {
  //   _employeeList[index] = updatedEmployee;
  //   notifyListeners();
  // }
}