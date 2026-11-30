
// Type Casting


// What is Type Casting
// Types Casting is the process of converting one type to another

// Swift Provides 4 important keywords:
// is
// as
// as?
// as!



// is : TypeChecking

// The is Keyword checks whether instance belongs to particular type

class Animal {
    
}

class Dog: Animal {
    
}

let dog = Dog()
 
print(dog is Dog()) // true
print(dog is Animal) // true


// as: Upcasting
// Upcasting means converting sub class instance to its super class
// It is safe because every subclass instance is also an instance of its superclass.

class Animal {
    func eat() {
        print("Animal is eating")
    }
}

class Dog: Animal {
    func bark() {
        print("Dog is barking")
    }
}

let dog = Dog()

let animal: Animal = dog

animal.eat()

//Here:
//- Dog is the subclass.
//- Animal is the superclass.
//- We assign a Dog instance to an Animal reference.
//This is called upcasting.

//You can also write:
let animal = dog as Animal





//as! – Forced Downcasting
//as! performs a forced downcast.

//It assumes the conversion will succeed.
class Animal { }

class Dog: Animal {
    func bark() {
        print("Dog is barking")
    }
}

let animal: Animal = Dog()

let dog = animal as! Dog

dog.bark()


//This works because the actual instance is Dog.
//
//But if the instance is not Dog, the app crashes at runtime.
let animal: Animal = Animal()

let dog = animal as! Dog // Runtime crash

//Unsafe downcasting
//Prefer as? when you are not certain about the actual type.


// Important points about Type Casting
// 1. Type casting checks or converts an instance's type.
// 2. `is` checks whether an instance belongs to a particular type.
// 3. `as` is used for upcasting and guaranteed conversions.
// 4. Upcasting converts a subclass instance to its superclass type.
// 5. Downcasting converts a superclass reference to a subclass type.
// 6. `as?` performs safe conditional downcasting.
// 7. `as?` returns an optional value.
// 8. `as!` performs forced downcasting.
// 9. Forced downcasting can cause a runtime crash.
// 10. Prefer `as?` when the conversion might fail.
