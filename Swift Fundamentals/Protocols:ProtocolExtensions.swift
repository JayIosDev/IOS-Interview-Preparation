

// Protocols

// Protocol-Oriented Programming (POP)
// Protocol Oriented Programming is a programming approach where we design our code with protocols rather than depending only on classes and inheritance

// It helps us write reusable, flexible, and loosely coupled code.

protocol Flyable {
    func fly()
}

struct Bird: Flyable {
    func fly() {
        print("Bird is flying")
    }
}

struct Airplane: Flyable {
    func fly() {
        print("Airplane is flying")
    }
}

// Both Bird and Airplane follow the same protocol but provide their own implementation.
//
// Interview point: Protocols allow unrelated types to share common behavior without requiring class inheritance.

// Protocol Composition
// Protocol Composition allows a type to comfirm multiple protocols at the same time

// We use & to combine protocols
protocol Nameable {
    var name: String { get }
}

protocol Ageable {
    var age: Int { get }
}

struct User: Nameable, Ageable {
    var name: String
    var age: Int
}

func displayUser(_ user: Nameable & Ageable) {
    print(user.name, user.age)
}

let user = User(name: "John", age: 25)
displayUser(user)

//Here:
//- Nameable requires a name.
//- Ageable requires an age.
//- User conforms to both.
//- Nameable & Ageable means the argument must satisfy both protocols.

//Protocol Inheritance
//One protocol can inherit from another protocol.
protocol Animal {
    func eat()
}

protocol Pet: Animal {
    func play()
}

struct Dog: Pet {
    func eat() {
        print("Dog is eating")
    }

    func play() {
        print("Dog is playing")
    }
}

// Protocol Extensions and Default Implementations
// Protocol Extensions allow us to provide default implementation for protocol methods

protocol Vehicle {
    func start()
    func stop()
}

extension Vehicle {
    func start() {
        print("Vehicle started")
    }
}

struct Car: Vehicle {
    func stop() {
        print("Car stopped")
    }
}

let car = Car()
car.start()
car.stop()

// Protocols with some and any
protocol Animal {
    func makeSound()
}

struct Dog: Animal {
    func makeSound() {
        print("Bark")
    }
}

// Opaque type
func createAnimal() -> some Animal {
    Dog()
}

// Existential type
var animal: any Animal = Dog()
animal = Cat()

//Important interview points
//1. Protocols define requirements for conforming types.
//2. Structs, classes, and enums can conform to protocols.
//3. Protocol composition uses &.
//4. Protocol inheritance allows one protocol to inherit from multiple protocols.
//5. Protocol extensions provide default implementations.
//6. Protocol-oriented programming promotes reusable and loosely coupled code.
//7. Delegation is a common real-world use of protocols in iOS.
//8. some represents an opaque type; any represents an existential type.
