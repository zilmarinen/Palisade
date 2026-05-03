//
//  Rampart.swift
//  Palisade
//
//  Created by Zack Brown on 02/05/2026.
//

import Alluvium
import Bivouac
import Deltille
import Euclid

public enum Rampart: String,
                     CaseIterable,
                     Codable,
                     Identifiable,
                     Sendable {
    
    case fence
    case hedge
    
    public var id: String { rawValue.capitalized }
    
    //TODO: Refactor into asset library
    internal var colorPalette: ColorPalette {
        
        switch self {
            
        case .fence: .init(.init("#CAAA98"),
                           .init("#8ACBD0"))
            
        case .hedge: .init(.init("#5C4F4A"),
                           .init("#6FCF97"))
        }
    }
    
    internal func corner(doorway corner: Triangle.Corner,
                         _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .fence:
            
            fence(doorway: corner,
                  triangle)
            
        case .hedge:
            
            hedge(doorway: corner,
                  triangle)
        }
    }
    
    internal func edge(doorway edge: Triangle.Edge,
                       _ triangle: Triangle,
                       _ mirrored: Bool) -> Mesh {
        
        switch self {
        
        case .fence:
            
            fence(doorway: edge,
                  triangle,
                  mirrored)
            
        case .hedge:
            
            hedge(doorway: edge,
                  triangle,
                  mirrored)
        }
    }
    
    internal func corner(wall corner: Triangle.Corner,
                         _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .fence:
            
            fence(wall: corner,
                  triangle)
            
        case .hedge:
            
            hedge(wall: corner,
                  triangle)
        }
    }
    
    internal func edge(wall edge: Triangle.Edge,
                       _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .fence:
            
            fence(wall: edge,
                  triangle)
            
        case .hedge:
            
            hedge(wall: edge,
                  triangle)
        }
    }
    
    internal func tile(_ corners: [Triangle.Corner],
                       _ triangle: Triangle) -> Mesh {
        
        switch self {
        
        case .fence:
            
            fence(tile: corners,
                  triangle)
            
        case .hedge:
            
            hedge(tile: corners,
                  triangle)
        }
    }
}
