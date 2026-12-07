
// some Vs any


// what is some ?
// some used to represent opaque Type

// In Simple terms
// The actual type hidden from the caller
// compiler still knows actual concrete type
// The returned value must have one consistent underlying type

protocol Animal {
    func makeSound()
}

struct Dog: Animal {
    func makeSound() {
        print("Bark")
    }
}

func createAnimal() -> some Animal {
    return Dog()
}

let animal = createAnimal()
animal.makeSound()

// Bark



