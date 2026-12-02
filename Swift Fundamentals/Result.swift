
// Result


// What is Result?
// Result is a generic enum in swift that represents either success or failure

// It has two cases:
// .success(Value)
// .failure(Error)

enum Result<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)
}

//Success represents the successful return type.
//Failure represents the error type.

// Why do we use Result
// We use result type to represent both success and failure with single return value
//For example, when calling an API:
//- If the API succeeds, we receive data.
//- If the API fails, we receive an error.

enum LoginError: Error {
    case invalidCredentials
}

func login(username: String, password: String) -> Result<String, LoginError> {

    if username == "admin" && password == "1234" {
        return .success("Login successful")
    } else {
        return .failure(.invalidCredentials)
    }
}

//Handling Result Using Switch
//We commonly use switch to handle both cases.
switch result {

case .success(let message):
    print(message)

case .failure(let error):
    print("Login failed:", error)
}


//Output:
//Login successful

//If the credentials are incorrect, the .failure case executes instead.



// Result vs do-catch

            throws and do-catch                                     Result
           Uses throwing functions                             Returns a Result value
        Handles errors with do-catch                         Handles cases using switch
Errors propagate through callers using throws      Success or failure is explicitly represented in the return type


// Important points about Result
// 1. Result is a generic enum in Swift.
// 2. It represents success or failure.
// 3. It has two cases: success and failure.
// 4. Result uses two generic parameters: Success and Failure.
// 5. Failure must conform to the Error protocol.
// 6. .success contains the successful value.
// 7. .failure contains the error.
// 8. We commonly handle Result using switch.
// 9. Result can be used for networking and API operations.
// 10. Result makes success and failure explicit in the function return type.
