class Employee:
    def __init__(self, name, basic_salary):
        self.name = name
        self.basic_salary = basic_salary
    def calc_salary(self):
        pass

class Dev(Employee):
    def calc_salary(self):
        total = self.basic_salary + (self.basic_salary * 0.20)  # 20% bonus
        print(f"The salary of {self.name} is {total}")
class Manager(Employee):
    def calc_salary(self):
        total = self.basic_salary + (self.basic_salary * 0.30)  # 30% bonus
        print(f"The salary of {self.name} is {total}")
class Intern(Employee):
    def calc_salary(self):
        total = self.basic_salary + (self.basic_salary * 0.10)  # 10% bonus
        print(f"The salary of {self.name} is {total}")
a = Dev("VICKY", 60000)
b = Manager("TOBEY", 70000)
c = Intern("RAM", 40000)
a.calc_salary()
b.calc_salary()
c.calc_salary()
