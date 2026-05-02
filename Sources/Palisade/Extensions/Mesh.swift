//
//  Mesh.swift
//  Palisade
//
//  Created by Zack Brown on 17/11/2025.
//

import Alluvium
import Bivouac
import Deltille
import Euclid

extension Mesh {
    
    public static func fence(_ segment: Segment,
                             _ rampart: Rampart,
                             _ colorPalette: ColorPalette) -> Self  {
        
        switch segment {
            
        case .doorwayCorner(let triangle,
                            let corner):
            
            return rampart.corner(doorway: corner,
                                  triangle)
            
        case .doorwayEdge(let triangle,
                          let edge,
                          let mirrored):
            
            return rampart.edge(doorway: edge,
                                triangle,
                                mirrored)
            
        case .wall(let wedge):
            
            switch wedge {
                
            case .corner(let triangle,
                         let corner):
                
                return rampart.corner(wall: corner,
                                      triangle)
                
            case .edge(let triangle,
                       let edge):
                
                return rampart.edge(wall: edge,
                                    triangle)
                
            case .tile(let triangle,
                       let corners):
                
                return rampart.tile(corners,
                                    triangle)
            }
        }
    }
}
