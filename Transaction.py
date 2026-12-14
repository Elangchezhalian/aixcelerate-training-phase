from abc import ABC, abstractmethod
class pay(ABC):
    @abstractmethod
    def process_pay(self, amt):  
        pass
    def disp_msg(self):       
        print("PAYMENT PROCESSING...........")
class upi(pay):
    def process_pay(self, amt):
        self.disp_msg()        
        amt = amt + (amt * 0.02)
        return amt
class cc(pay):
    def process_pay(self, amt):
        self.disp_msg()
        amt = amt + (amt * 0.05)
        return amt
class nb(pay):
    def process_pay(self, amt):
        self.disp_msg()
        print("-------------NO CHARGES APPLICABLE--------------")
        return amt
a = int(input("ENTER TOTAL BILL AMOUNT : "))
b = upi()
c = cc()
d = nb()
ch = int(input("ENTER CHOICE \n 1.UPI \n 2.CREDIT CARD \n 3.NET BANKING \n"))
if ch == 1:
    print("FINAL AMOUNT:", b.process_pay(a))
elif ch == 2:
    print("FINAL AMOUNT:", c.process_pay(a))
elif ch == 3:
    print("FINAL AMOUNT:", d.process_pay(a))
else:
    print("ERROR")
