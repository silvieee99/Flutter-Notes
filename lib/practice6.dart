//ENUMS - ENUMERATIONS
//Enums help us improve boundaries in our applications
void main() {
  final employee1 = Employee('Barbara', EmployeeRoleEnum.swe);
  final employee2 = Employee('Grant', EmployeeRoleEnum.backend_Engineer);
  final employee3 = Employee('Tim', EmployeeRoleEnum.customer_relations_expert);

  employee1.employeeFunction();
  employee2.employeeFunction();
  employee3.employeeFunction();
}

//DECLARING THE ENUM
enum EmployeeRoleEnum {
  swe(100000),
  backend_Engineer(200000),
  customer_relations_expert(50000);

  //In enhanced Enums, you can pass values alongside enum values
  // in this case, let's pass value of salary of each role
  final int salary;
  const EmployeeRoleEnum(this.salary);
}

class Employee {
  final String employeeName;
  //final String employeeRole;
  //Replace string with the Enum name
  //You can use implements with enum
  final EmployeeRoleEnum employeeRole;
  Employee(this.employeeName, this.employeeRole);

  void employeeFunction() {
    switch (employeeRole) {
      case EmployeeRoleEnum.swe:
        print('Software Engineer');
        break;
      case EmployeeRoleEnum.backend_Engineer:
        print('Backend Engineer');
        break;
      case EmployeeRoleEnum.customer_relations_expert:
        print('Customer Relations Expert');
        break;
    }

    print(employeeRole.salary);
  }
}
