//
//  Segment.swift
//  Palisade
//
//  Created by Zack Brown on 02/05/2026.
//

import Bivouac
import Deltille

public enum Segment: Codable,
                     Hashable,
                     Identifiable,
                     Sendable {
    
    case doorwayCorner(triangle: Triangle,
                 corner: Triangle.Corner)
    case doorwayEdge(triangle: Triangle,
                     edge: Triangle.Edge,
                     mirrored: Bool)
    
    case wall(wedge: Wedge)
    
    public var id: String {
        
        switch self {
            
        case .doorwayCorner: "Doorway Corner"
        case .doorwayEdge: "Doorway Edge"
        case .wall(let wedge): "Wall \(wedge.id)"
        }
    }
}
