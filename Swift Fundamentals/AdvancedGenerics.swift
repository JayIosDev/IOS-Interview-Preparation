
// Advanced Generics

// Generic Constraints

// Generic Constraints allows to restrict the types that can be passed to generic functions

func display<T>(_ value: T) {
    print(value)
}
// Here we can pass any type Int , String
// Suppose if we want to check == or > conditions we cant do directly
// Here we need Constraint

func findMaximum<T: Comparable>(_ a: T, _ b: T) -> T {
    return a > b ? a : b
}

print(findMaximum(10, 20))       // 20
print(findMaximum("Apple", "Banana")) // Banana

// Here:
//- T is the generic type parameter.
//- Comparable is the constraint.
//- Only types conforming to Comparable can be used.

//Common Generic Constraints

//Constraint                                        Purpose
//---------------------------------------------------------------------------------
//Equatable                               Compare equality using == and !=
//Comparable                              Compare ordering using <, >, etc.
//Hashable                                Support hashing and equality
//Codable                                 Support encoding and decoding
//Identifiable                            Provide a stable identity


//where Clause in Generics
//The where clause allows us to specify additional requirements for generic types.
//
//Example:
func compareValues<T>(_ a: T, _ b: T) -> Bool
where T: Equatable {
    return a == b
}

print(compareValues(10, 10)) // true


//This is similar to writing:
func compareValues<T: Equatable>(_ a: T, _ b: T) -> Bool {
    return a == b
}


//Both versions are valid.


//Generics with Protocols
//Generics and protocols work together to create reusable and type-safe code.
//
//Example:
protocol Storage {
    associatedtype Item

    func save(_ item: Item)
}

struct StringStorage: Storage {
    func save(_ item: String) {
        print("Saving:", item)
    }
}

struct IntStorage: Storage {
    func save(_ item: Int) {
        print("Saving:", item)
    }
}


//Here:
//- Storage is a protocol.
//- Item is an associated type.
//- StringStorage uses String.
//- IntStorage uses Int.
//Now let's use generics with this protocol:
func saveItem<S: Storage>(_ storage: S, item: S.Item) {
    storage.save(item)
}

let stringStorage = StringStorage()
saveItem(stringStorage, item: "Hello")

let intStorage = IntStorage()
saveItem(intStorage, item: 100)


//Notice this important syntax:
//
//S: Storage means S must conform to Storage.
//
//S.Item refers to the associated type belonging to that particular storage type.
