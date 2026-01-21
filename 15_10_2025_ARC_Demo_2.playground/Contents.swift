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
    unowned let student : Student
    
    init(collegeName: String, student : Student) {
        print("init block of College Class is called")
        self.collegeName = collegeName
        self.student = student
    }
    
    deinit{
        print("deinit block of College Class is called")
    }
}

//here both student and college objects get deleted
//var s1 : Student?           //create student object as optional
//
//s1 = Student(studentName: "Aditi", studentRollNumber: 12022)
//
//s1?.college = College(collegeName:"Modern Educatio Society", student: s1!)
//
//s1 = nil


//the deinit block of student gets called, if you have to delete college then c1 has to be made nil
var s1 : Student?           //create student object as optional

s1 = Student(studentName: "Aditi", studentRollNumber: 12022)

var c1 : College? = College(collegeName: "Modern Education Society", student: s1!)

s1?.college = c1

s1 = nil
