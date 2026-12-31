import Foundation

enum Input {
 case left, right, jump
}

class InputManager {
    private(set) var activeInputs: Set<Input> = []
    
    func beginInput(input: Input) {
        activeInputs.insert(input)
    }
    
    func endInput(input: Input) {
        activeInputs.remove(input)
    }
}
