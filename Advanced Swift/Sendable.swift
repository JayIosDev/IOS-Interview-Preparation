

// Sendable

// What is Sendable?
// Sendable is protocol that indicates a type can transferred between different concurrency domains , such as tasks actors without causing data races

/// Sendable helps us safely shares or transfers data between concurrent tasks


func processUserData(_ name: String) async {
    await Task.detached {
        print(name)
    }.value
}
// String conforms to Sendable, so it can safely be transferred to another concurrency context.

// Why do we need Sendable?
// Imagine two concurrent tasks accessing same type simulataneously
// It causes data race
//A data race happens when multiple concurrent operations access shared mutable data, and at least one operation modifies it without proper synchronization.
//
//Example of a potentially unsafe type:
class User {
    var name = "John"
}
//If multiple tasks access and modify the same User instance simultaneously, it can cause a data race.
//
//We need concurrency safety to prevent this.


// Types that conform to Sendable
// Swift provides sendable conformance for a wide range of types.
//Examples:
//- String
//- Int
//- Bool
//- Value types whose stored properties are all Sendable.

class User: Sendable {
    var name: String
    var age: Int
}
// Here both stored properties conform to sendable


// Sendable with Classes
// Classes are reference types , so multiple parts of program can share same instance
class User {
    var name: String
}

class User: @unchecked Sendable {
    var name: String
    
}
// One way to make a class Sendable is to use @unchecked Sendable, but you must ensure thread safety yourself.

//            Sendable                                                                    @Sendable
//            Protocol                                                                 Closure Attribute
//        Used for Types                                                               Used for Closures
//Indicates a type can safey transfer between concurrent tasks                   Requires Closure captures to satisfy concurrent safety rules
//            
                    
struct User: Sendable {
    let name: String
}

let operation: @Sendable () -> Void = {
    print("Hello")
}


