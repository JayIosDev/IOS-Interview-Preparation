

// Property Observers
// WillSet and DidSet

// What is Property Observer?
// Property Observers allows us to observe and respond to change in stored property's value

//Swift provides two Property Observers
//- WillSet
//- DidSet

// WillSet
// WillSet Called just before value changes
class User {
    var name: String = "John" {
        willSet {
            print("Old name: \(name)")
            print("New name: \(newValue)")
        }
    }
}

let user = User()
user.name = "David"


// DidSet
// DidSet executes after value changes
class User {
    var name: String = "John" {
        didSet {
            print("Old name: \(oldValue)")
            print("Updated name: \(name)")
        }
    }
}

let user = User()
user.name = "David"

//Using willSet and didSet Together
//You can use both observers on the same stored property.
class User {
    var age: Int = 25 {
        willSet {
            print("New age: \(newValue)")
        }

        didSet {
            print("Previous age: \(oldValue)")
        }
    }
}

let user = User()
user.age = 30








