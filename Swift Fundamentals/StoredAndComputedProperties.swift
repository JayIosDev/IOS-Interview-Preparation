
// STORED AND COMPUTED PROPERTIES

// Stored Property

// Stored property is a propetrty that an actual value stored in memory as part of instance or type

struct User {
    var name: String = "Anonymous"
    var id: String = UUID().uuidString
}

// Mutable Stored Property
// Declared using var , value can change after initialization
struct User {
    var name: String = "Anonymous"
    var id: String = UUID().uuidString
}

// Constant Stored Property
// Declare using let, value cannot change after initialization
struct User {
    let name: String = "Anonymous"
    let id: String = UUID().uuidString
}


// Lazy Stored Property
// value initialized when accessing first time
struct  User {
    lazy var id: String = UUID().uuidString
}

// Computed Property

// Computed Property is a property whose value doesnt store in memory , instead it calculate and return value dynamically
struct Rectangle {
    var width: Double = 10
    var height: Double = 5

    var area: Double {
        return width * height
    }
}

let rectangle = Rectangle()

print(rectangle.area) // 50

//Computed Property with Getter and Setter
//Computed properties can have both get and set.

struct Temperature {
    var celsius: Double = 25

    var fahrenheit: Double {
        get {
            return (celsius * 9 / 5) + 32
        }

        set {
            celsius = (newValue - 32) * 5 / 9
        }
    }
}


var temperature = Temperature()

print(temperature.fahrenheit) // 77

temperature.fahrenheit = 100

print(temperature.celsius) // 37.777...



//                Stored Property                                                  Computed Property
//            Stores an actual value                                               Calculates a value
//         Uses memory for its stored value                                      Does not store its own value
//    Initialized during initialization, or lazily if declared lazy                Calculates when accessed
//            Can use let or var                                               Must be var when explicitly declared
//          Can have property observers                                            Can have getter and setter



//Important points for interview notes
//- Stored properties store actual values.
//- Computed properties calculate values.
//- Computed properties support get and set.
//- A computed property must be declared using var.
//- Computed properties can depend on other stored properties.
//- A lazy property is a stored property, not a computed property.
