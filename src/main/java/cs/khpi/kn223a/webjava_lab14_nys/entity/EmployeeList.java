package cs.khpi.kn223a.webjava_lab14_nys.entity;

import java.util.ArrayList;

public class EmployeeList extends ArrayList<Employee> {
    private static final long serialVersionUID = 1L;
    private static EmployeeList instance;
    private EmployeeList() {
    }
    public static EmployeeList getInstance() {
        if (instance == null) {
            instance = new EmployeeList();
            instance.add(new Employee("Alina Bondarenko", "14.03.1999", "female", 72000, "Java"));
            instance.add(new Employee("Maksym Vishnivskii", "02.11.1998", "male", 65000, ".NET"));
            instance.add(new Employee("Katya Melnyk", "27.07.1995", "female", 98000, "Java"));
            instance.add(new Employee("Dmytro Shevchenko", "18.01.1993", "male", 120000, "GO"));
            instance.add(new Employee("Oleksii Bondarenko", "09.05.2000", "male", 56000, "PHP"));
            instance.add(new Employee("Kateryna Ivanova", "22.12.1997", "female", 87000, "Java"));
            instance.add(new Employee("Dmitrii Tkachenko", "11.08.1996", "male", 91000, ".NET"));
            instance.add(new Employee("Sofia Marchenko", "30.04.2001", "female", 54000, "PHP"));
            instance.add(new Employee("Roman Savchenko", "05.10.1994", "male", 110000, "GO"));
            instance.add(new Employee("Viktoria Lysenko", "16.06.1998", "female", 76000, "Java"));
            instance.add(new Employee("Denys Koval", "21.09.1997", "male", 83000, ".NET"));
            instance.add(new Employee("Alina Danylko", "13.02.2002", "female", 52000, "Java"));
        }
        return instance;
    }

}

