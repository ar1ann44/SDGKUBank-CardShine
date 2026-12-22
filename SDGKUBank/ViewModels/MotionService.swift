//
//  MotionService.swift
//  SDGKUBank
//
//  Created by Ariana Osuna  on 14/12/26.
//

import Foundation
import CoreMotion
import SwiftUI


//Observable Object Protocol

@Observable
class MotionService{
    
    private let manager = CMMotionManager()
    
    //
    private var reference:CMAttitude?
    
    // pitch = Y axis
    // Roll = X axis
    var pitch:Double = 0
    var roll:Double = 0
    
    
    func start(){
        
        guard manager.isDeviceMotionAvailable else {
            print ("There is no sensor in this device...")
            return
        }
        
        // How often we update the sensor
        manager.deviceMotionUpdateInterval = 1.0 / 60.0
                
        manager.startDeviceMotionUpdates(to: .main) { [weak self] motion,error in
            
            guard let self, let motion else {return}
            
            let attitude = motion.attitude
            
            // the view sets a "flat" reference
            if reference == nil {
                reference = attitude.copy() as? CMAttitude
            }
            
            
            //
            if let reference {
                attitude.multiply(byInverseOf: reference)
            }
            
            
            // 0.6 radians == 34 deg
            // 1 radian = 57 deg
            pitch = clamp(motion.attitude.pitch, 0.6)
            roll = clamp(motion.attitude.roll, 0.6)
            
            
            
            
            
        }
        
        
    }
    
    func clamp(_ value:Double,_ limit:Double)-> Double{
        
        min(max(value, -limit), limit)
        
    }
    
    func recenter(){
        reference = nil
    }
    
    func stop(){
        manager.stopDeviceMotionUpdates()
    }

}
