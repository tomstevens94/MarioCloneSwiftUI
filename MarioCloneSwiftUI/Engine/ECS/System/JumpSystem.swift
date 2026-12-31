import SwiftUI

class JumpSystem: Updatable {
    private var inputManager: InputManager
    
    init(inputManager: InputManager) {
        self.inputManager = inputManager
    }
    
    func update(componentManager: ComponentManager, deltaTime: Double) {
        let entities = componentManager.entitiesWith(
            allOf: [
                InputComponent.self,
                WalkComponent.self,
                VelocityComponent.self
            ]
        )
        
        let activeInputs = self.inputManager.activeInputs
        
        for entity in entities {
            for activeInput in activeInputs {
                if let input = componentManager.get(InputComponent.self, for: entity),
                   var jump = componentManager.get(JumpComponent.self, for: entity),
                   var velocity = componentManager.get(VelocityComponent.self, for: entity) {
                    
                    
                    guard input.acceptedInputs.contains(.jump) && !jump.isJumping && activeInput == .jump else {
                        continue
                    }
                    
                    velocity.dy -= jump.power
                    jump.isJumping = true
                    
                    componentManager.add(velocity, to: entity)
                    componentManager.add(jump, to: entity)
                }
            }
        }
    }
}
