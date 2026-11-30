
// Error Handling

//What is Error Handling in Swift?
//Error Handling is the process of identifying, handling, and responding to errors that occur during program execution.
//
//In simple words, it helps us handle failures without unexpectedly terminating the application.
//
//For example:
//- API request failure.
//- Invalid user input.
//- File not found.
//- JSON decoding failure.
//- Network connection failure.
//What is the Error Protocol?
//Swift provides a built-in Error protocol.

//We use this protocol to define custom errors.

//Example:
enum LoginError: Error {
    case invalidUsername
    case invalidPassword
    case userNotFound
}


//Here:
//- LoginError is an enum.
//- It conforms to the Error protocol.
//- It defines possible errors in our login process.
//Important: The Error protocol acts as a marker protocol for error types.
//What is throw?
//The throw keyword is used to generate or throw an error.

//Example:
enum LoginError: Error {
    case invalidPassword
}

func login(password: String) throws {
    if password.isEmpty {
        throw LoginError.invalidPassword
    }

    print("Login successful")
}


//Here:
//- throw generates an error.
//- LoginError.invalidPassword is the error being thrown.
//What is throws?
//The throws keyword indicates that a function can throw an error.

//Example:
func checkAge(age: Int) throws {
    if age < 18 {
        throw LoginError.invalidPassword
    }

    print("Eligible")
}


//Notice the difference:
//- throw → Actually throws an error.
//- throws → Declares that a function can throw an error.
//A throwing function must be handled by its caller.
//What is do-catch?
//We use do-catch to handle errors thrown by a function.
//
//Example:
enum LoginError: Error {
    case invalidPassword
}

func login(password: String) throws {
    if password.isEmpty {
        throw LoginError.invalidPassword
    }

    print("Login successful")
}

do {
    try login(password: "")
} catch {
    print("Login failed:", error)
}


//How it works:
//1. do contains the code that may throw an error.
//2. try calls the throwing function.
//3. If an error occurs, execution moves to catch.
//4. The error can be inspected and handled inside catch.

//What is try?
//The try keyword is used when calling a throwing function.
//
//Swift provides three ways to use it:
//- try
//- try?
//- try!
//Let's understand their differences.


//A. try
//Used with do-catch to handle errors explicitly.
do {
    try login(password: "")
} catch {
    print("Error:", error)
}


//B. try?
//Converts the result of a throwing expression into an optional.
//
//If the operation succeeds, it returns the result wrapped in an optional.
//
//If it fails, it returns nil.
let result = try? someThrowingFunction()


//For example:
func getNumber() throws -> Int {
    return 100
}

let number = try? getNumber()

print(number) // Optional(100)


//C. try!
//Forcefully executes a throwing expression.
//
//If an error occurs, the application crashes at runtime.
let number = try! getNumber()

print(number) // 100


//Use carefully
//Avoid try! unless you are absolutely certain the operation cannot fail.


//7. Difference Between try, try?, and try!
        Keyword                                         Behavior
          try                   Propagates errors to the caller or handles them with do-catch
          try?                                  Converts failure into nil
          try!                                  Crashes if an error occurs




// Important points about Error Handling
// 1. Error handling helps manage runtime failures.
// 2. Swift provides the Error protocol.
// 3. We can create custom errors using enums.
// 4. throw is used to throw an error.
// 5. throws indicates that a function can throw errors.
// 6. try is used to call a throwing function.
// 7. do-catch is used to handle thrown errors.
// 8. try? converts an error into nil.
// 9. try! forcefully executes a throwing expression.
// 10. try! can cause a runtime crash.
