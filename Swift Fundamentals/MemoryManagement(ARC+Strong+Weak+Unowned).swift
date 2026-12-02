
//1. Memory Management
//2. ARC (Automatic Reference Counting)
//3. Strong, Weak, and Unowned References
//4. Retain Cycles and Memory Leaks

// What is Memory Management?
// Memory management is the process of allocating and releasing memory used by objects while application runs

class User {
    var name: String
    init(name: String) {
        self.name = name
    }
}

var user: User? = User()

//Swift allocates memory for the User instance.
//When the instance is no longer needed, its memory should be released.

//Why is memory management important?
//-To Avoid unneccessary memory usage
//-Helps to avoid memory leaks
//-Improves application performance
//-Prevents objects staying in memory longer than necessary





//What is ARC in Swift?
//ARC stands for Automatic Reference Counting.
//ARC Automatically Manages the lifecycle of class instances
//It tracks how many strong references point to an instance.
//- When a strong reference is created, the instance is kept alive.
//- When a strong reference is removed, the instance may become eligible for deallocation.
//- When no strong references remain, ARC automatically deallocates the instance.

                
class User {
    var name = "John"

    deinit {
        print("User instance deallocated")
    }
}

var user1: User? = User()
var user2 = user1

user1 = nil
print("First reference removed")

user2 = nil
print("Second reference removed")


//Output:
//First reference removed
//User instance deallocated
//Second reference removed

//Strong, Weak, and Unowned References
//These three keywords define how references affect the lifetime of class instances.
//A. Strong Reference
//A strong reference keeps an instance alive.

//Strong is the default reference type in Swift.
class User {
    var name = "John"

    deinit {
        print("User deallocated")
    }
}

var user1: User? = User()
var user2 = user1

user1 = nil
// Instance is still alive because user2 holds a strong reference.

user2 = nil
// Now the instance is deallocated.


//Important: Strong references increase the instance's reference count and keep it alive.



//B. Weak Reference
//A weak reference does not keep an instance alive.

//When the referenced instance is deallocated, a weak reference automatically becomes nil.
class User {
    var name = "John"

    deinit {
        print("User deallocated")
    }
}

var user1: User? = User()
weak var user2 = user1

user1 = nil

print(user2 as Any) // nil


//Important points:
//- A weak reference does not increase the strong reference count.
//- It must be declared using var.
//- It is always optional.
//- It automatically becomes nil when the instance is deallocated.
//- Commonly used for delegates and avoiding retain cycles.


//C. Unowned Reference
//An unowned reference also does not keep an instance alive.
//
//Unlike weak, an unowned reference is non-optional by default and assumes the referenced instance will still exist whenever it is accessed.
class User {
    var name = "John"
}

class Profile {
    unowned let user: User

    init(user: User) {
        self.user = user
    }
}

let user = User()
let profile = Profile(user: user)

print(profile.user.name) // John


//Important points:
//- Does not keep the instance alive.
//- Non-optional by default.
//- Use it when the referenced instance is guaranteed to outlive the reference.
//- Accessing it after the referenced instance is deallocated causes a runtime crash.

//Weak vs Unowned vs Strong
//            Feature                      Strong                Weak                 Unowned
//      Keeps instance alive                Yes                   No                    No
//            Optional                    Not inherently         Always              No, by default
//    Becomes nil automatically              No                   Yes                   No
//            Typical use             Normal ownership          Delegates       Guaranteed lifetime relationship



//What is a Retain Cycle?
//A retain cycle happens when two or more class instances hold strong references to each other.
//
//Because each instance keeps the other alive, ARC cannot deallocate them—even if the application no longer needs them.
//Example: Retain Cycle
class Person {
    var apartment: Apartment?

    deinit {
        print("Person deallocated")
    }
}

class Apartment {
    var tenant: Person?

    deinit {
        print("Apartment deallocated")
    }
}

var person: Person? = Person()
var apartment: Apartment? = Apartment()

person?.apartment = apartment
apartment?.tenant = person

person = nil
apartment = nil


//Problem: Neither deinit message gets printed.
//
//Why?
//
//- Person strongly references Apartment.
//- Apartment strongly references Person.
//- Even after setting both external variables to nil, the two instances still reference each other.
//- Their strong reference counts never reach zero.
//This is called a retain cycle.
//How do we fix it?
//Make one of the references weak.
class Person {
    var apartment: Apartment?
}

class Apartment {
    weak var tenant: Person?
}

//Now the Apartment doesn't keep Person alive, so ARC can deallocate both when their remaining strong references are removed.


//What is a Memory Leak?
//A memory leak occurs when memory remains allocated even though the application no longer needs it.
//
//A retain cycle is one common cause of memory leaks in Swift.
//
//Other causes can include keeping unnecessary strong references to objects.



//Retain Cycles with Closures
//This is particularly important in iOS interviews.
//
//A closure can capture self strongly and create a retain cycle.
class ViewController {
    var completion: (() -> Void)?

    func setup() {
        completion = {
            self.loadData()
        }
    }

    func loadData() {
        print("Loading data")
    }

    deinit {
        print("ViewController deallocated")
    }
}


//Here:
//- ViewController strongly owns its completion closure.
//- The closure strongly captures self.
//- They keep each other alive.

//Solution: Capture List with Weak Self


//Important iOS Interview Points
//1. ARC stands for Automatic Reference Counting.
//2. ARC manages the lifetime of class instances.
//3. Strong references keep instances alive.
//4. Weak references don't keep instances alive and automatically become nil.
//5. Unowned references don't keep instances alive and assume the instance still exists when accessed.
//6. Retain cycles prevent instances from being deallocated.
//7. [weak self] is commonly used to prevent closure-related retain cycles.
//8. deinit is called just before a class instance is deallocated.
