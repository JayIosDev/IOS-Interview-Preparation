

// Defer

// What is Defer?

// Defer statement is used to execute block of code before current scope exits
// In simple words, defer makes sure certain code runs when the current scope finishes.

func example() {
    print("Start")

    defer {
        print("Defer executed")
    }

    print("End")
}

example()

//Output:
//Start
//End
//Defer executed


//Why do we use defer?
//We use defer mainly for cleanup operations.
//
//Common use cases:
//- Closing files.
//- Releasing resources.
//- Unlocking locks.
//- Cleaning up temporary states.
//- Resetting loading indicators.

func loadData() {
    print("Loading started")

    defer {
        print("Loading finished")
    }

    print("Fetching data...")
}

loadData()

//Loading started
//Fetching data...
//Loading finished


//When does a defer block execute?
//A defer block executes when execution leaves the scope in which it was declared.
//
//It executes when:
//- The function finishes normally.
//- The function returns early.
//- An error is thrown out of the scope

func checkAge(_ age: Int) {
    defer {
        print("Age checking completed")
    }

    if age < 18 {
        print("Not eligible")
        return
    }

    print("Eligible")
}

checkAge(15)

//Not eligible
//Age checking completed


// Even though the function returns early, defer still executes.



//Multiple defer Statements
//Swift allows multiple defer blocks in the same scope.
//
//Important: Multiple defer blocks execute in reverse order (Last In, First Out).
//
//Example:
func example() {
    defer {
        print("First defer")
    }

    defer {
        print("Second defer")
    }

    defer {
        print("Third defer")
    }

    print("Main function")
}

example()


//Output:
//Main function
//Third defer
//Second defer
//First defer
//
//
//Remember:
//
//LIFO
// Last In, First Out.



// Important points about defer
// 1. defer executes when the current scope exits.
// 2. defer is commonly used for cleanup operations.
// 3. defer executes even when a function returns early.
// 4. Multiple defer blocks execute in reverse order.
// 5. defer follows LIFO (Last In, First Out).
// 6. A defer block cannot transfer control out of its enclosing scope
//    using return, break, or continue.
// 7. defer does not execute immediately when it is declared.
// 8. defer executes only when execution leaves its enclosing scope.





