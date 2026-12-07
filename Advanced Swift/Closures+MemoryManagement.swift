
// Closures + Memory Management

// How Closures captures values

// A Closure can capture and use variable or constants in surrounding scope , even after that scope has finished execution

func incrementCount() -> () -> Int {
    var count = 0
    
    let counter = {
        count += 1
        return count
    }
    
    return counter
}
let counter = incrementCount()
print(counter()) // 1
print(counter()) // 2
//How does this work?
//1. createCounter() creates a local variable count.
//2. The closure captures count.
//3. createCounter() returns the closure.
//4. Even though the function has finished, the closure can still access and modify the captured variable.
//This is called capturing values.



// How closure create retain cycle

class ViewController: UIViewController {
    var delegate: (() -> Void)?
    
    func callDelegate() {
        delegate = {
            self.doSomething("Delegate called")
        }
    }
    
    func doSomething(_ message: String) {
        print(message)
    }
    
    deinit {
        print("View Controller deallocated")
    }
    
}

// Here viewController holds delegate strongly
// closure capturing self strongly
// so both referencing strongly retain cycle occurs


// How [weak self] solves problem
// We use weak capture to prevent the closure from strongly retaining its owner
class ViewController {
    var completion: (() -> Void)?

    func setup() {
        completion = { [weak self] in
            self?.doSomething()
        }
    }

    func doSomething() {
        print("Doing something")
    }

    deinit {
        print("ViewController deallocated")
    }
}

//Real-world iOS example — Network completion handler
class UserViewController {

    func fetchUser() {
        NetworkManager.shared.fetchUser { [weak self] user in
            guard let self else { return }

            self.updateUI(with: user)
        }
    }

    func updateUI(with user: String) {
        print("User:", user)
    }
}

//
//Why use [weak self]?
//
//The network operation may finish after the view controller has been dismissed. We don't want its completion closure to unnecessarily keep the view controller alive.


//Important interview points
//1. Closures capture values from their surrounding context.
//2. Closures can keep captured reference types alive.
//3. A retain cycle can occur when an object strongly retains a closure that strongly captures that object.
//4. [weak self] prevents the closure from strongly retaining self.
//5. [unowned self] is appropriate only when the referenced object's lifetime is guaranteed.
//6. deinit helps verify when a class instance is deallocated.


