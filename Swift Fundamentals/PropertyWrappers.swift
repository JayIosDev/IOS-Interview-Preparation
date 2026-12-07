

// Property Wrappers

// What is Property Wrapper ?
// A property wrapper allows us to add reusable logics to property without repeating same code

//In simple words:
//
//Suppose you have multiple properties that need the same validation or modification logic. Instead of writing that logic separately for every property, you can create a Property Wrapper and reuse it.

@propertyWrapper
struct Uppercased {
    
    var name: String
    
    var wrappedValue: String {
        get {
            name
        }
        set {
          name = newValue.uppercased()
        }
    }
    
    init(name: String) {
        self.name = name
    }
}
// Usage
struct User {
    @UpperCased var name: String
}
let user = User(name: "jay")
print(user.name) // JAY

//Why do we use Property Wrappers?
//We use property wrappers to:
//- Reuse property-related logic.
//- Avoid repeating validation code.
//- Automatically transform or manage property values.
//- Keep code clean and organized.

// wrappedValue defines how the property's value is accessed and modified.

@propertyWrapper
struct PositiveNumber {
    private var value: Int = 0

    var wrappedValue: Int {
        get {
            value
        }
        set {
            value = max(0, newValue)
        }
    }
}
struct Product {
    @PositiveNumber var price: Int
}

var product = Product()

product.price = 100
print(product.price) // 100

product.price = -50
print(product.price) // 0


//            Term                                    Meaning
//      @propertyWrapper                  Declares a property wrapper type
//        wrappedValue                    Defines the property's main value
//       projectedValue            Provides an additional value or functionality through $property
//      @PositiveNumber                       Applies the wrapper to a property


// What is projectedValue?

// A property wrapper can expose additional functionality through projectedValue.

@propertyWrapper
struct PositiveNumber {
    private var value: Int = 0

    var wrappedValue: Int {
        get { value }
        set { value = max(0, newValue) }
    }

    var projectedValue: Bool {
        value > 0
    }
}

struct Product {
    @PositiveNumber var price: Int
}

var product = Product()

product.price = 100

print(product.price)  // 100
print(product.$price) // true

//Here:
//- product.price accesses wrappedValue.
//- product.$price accesses projectedValue.


//Real-world iOS examples
//SwiftUI uses property wrappers extensively:
//- @State – manages local view state.
//- @Binding – connects a view to a value owned elsewhere.
//- @StateObject – manages an observable reference-type object in a view.
//- @Environment – reads values from the environment.
//- @AppStorage – connects a property to UserDefaults.
//Note: These SwiftUI wrappers have specific behaviors; they are not simply interchangeable with the custom wrapper above.


//Important interview points
//1. Property wrappers help reuse property logic.
//2. Declare them using @propertyWrapper.
//3. They must provide a wrappedValue.
//4. projectedValue is optional.
//5. Access projected values using $property.
//6. SwiftUI uses property wrappers extensively.
