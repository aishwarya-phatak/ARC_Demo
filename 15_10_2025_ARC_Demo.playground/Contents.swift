import Cocoa
//Automatic reference count -- objects count 0 -- means object is not in use -- they are supposed to be deleted
class Student{
    var studentName : String
    var studentRollNumber : Int
    var college : College?
    
    init(studentName: String, studentRollNumber: Int) {
        print("init block of Student Class is called")
        self.studentName = studentName
        self.studentRollNumber = studentRollNumber
    }
    
    deinit{
        print("deinit block of Student Class is called")
    }
}

class College{
    var collegeName : String
    weak var student : Student?
    
    init(collegeName: String) {
        print("init block of College Class is called")
        self.collegeName = collegeName
    }
    
    deinit{
        print("deinit block of College Class is called")
    }
}

var c1 : College?
var s1 : Student?

c1 = College(collegeName: "Bitcode")

s1 = Student(studentName: "Aditi", studentRollNumber: 12022)

c1?.student = s1
s1?.college = c1

s1 = nil
c1 = nil
