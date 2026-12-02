
// Lazy Property

// A lazy property is property whose value not initialized until its accessed for first time

// Normally, stored properties are initialized when an instance is created. But a lazy property waits until you actually need it.

class User {
    lazy var message: String = {
        print("Lazy property initialized")
        return "Hello, Swift!"
    }()

    init() {
        print("User instance created")
    }
}

let user = User()
print("Before accessing lazy property")

print(user.message)
print(user.message)


//User instance created
//Before accessing lazy property
//Lazy property initialized
//Hello, Swift!
//Hello, Swift!


//Why do we use Lazy Properties?
//- To avoid unnecessary initialization.
//- To improve performance when initialization is expensive.
//- To initialize a property only when required.
//- Useful when a property depends on other properties that are initialized during instance creation.


class DataManager {
    lazy var items: [String] = {
        print("Loading data...")
        return ["Apple", "Banana", "Orange"]
    }()
}

let manager = DataManager()

print("Manager created")

print(manager.items)


//Important Points About Lazy Properties
//1. Use the lazy keyword with stored properties.
//2. Lazy properties are initialized only when accessed for the first time.
//3. They must be declared using var, not let.
//4. They are useful for expensive initialization.
//5. They can access other instance properties during initialization.
//6. Lazy initialization is not guaranteed to happen only once under concurrent access; don't rely on it for thread safety.
