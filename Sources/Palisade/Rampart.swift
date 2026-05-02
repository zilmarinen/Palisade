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
    
    case hedge
    
    public var id: String { rawValue.capitalized }
    
    internal func corner(doorway corner: Triangle.Corner,
                         _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .hedge:
            
            hedge(doorway: corner,
                  triangle)
        }
    }
    
    internal func edge(doorway edge: Triangle.Edge,
                       _ triangle: Triangle,
                       _ mirrored: Bool) -> Mesh {
        
        switch self {
            
        case .hedge:
            
            hedge(doorway: edge,
                  triangle,
                  mirrored)
        }
    }
    
    internal func corner(wall corner: Triangle.Corner,
                         _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .hedge:
            
            hedge(wall: corner,
                  triangle)
        }
    }
    
    internal func edge(wall edge: Triangle.Edge,
                       _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .hedge:
            
            hedge(wall: edge,
                  triangle)
        }
    }
    
    internal func tile(_ corners: [Triangle.Corner],
                       _ triangle: Triangle) -> Mesh {
        
        switch self {
            
        case .hedge:
            
            hedge(tile: corners,
                  triangle)
        }
    }
}

// MARK: Hedge

extension Rampart {
    
    internal func hedge(doorway corner: Triangle.Corner,
                        _ triangle: Triangle) -> Mesh {
        
        .empty
    }
    
    internal func hedge(doorway edge: Triangle.Edge,
                        _ triangle: Triangle,
                        _ mirrored: Bool) -> Mesh {
        
        let corners = triangle.corners.filter {
                    
            !edge.corners.contains($0)
        }
        
        guard let corner = corners.first,
              let lhs = edge.corners.first,
              let rhs = edge.corners.last  else { return .empty }
        
        let v0 = triangle.vertex(lhs).position(.tile)
        let v1 = triangle.vertex(rhs).position(.tile)
        let v2 = triangle.vertex(corner).position(.tile)
        
        let v3 = mirrored ? v0 : v1
        let v4 = mirrored ? v1 : v0
        let v5 = v3.lerp(v2, 0.25)
        let v6 = v3.lerp(v4, 0.25)
        
        let tile = Mesh.tile(triangle.vertices.position(.tile),
                             1.0,
                             .white)
        
        let base = Mesh.tile(mirrored ? [v3, v5, v6] : [v3, v6, v5],
                             0.1,
                             .init("#5C4F4A"))
        
        return base
    }
    
    internal func hedge(wall corner: Triangle.Corner,
                        _ triangle: Triangle) -> Mesh {
        
        let corners = corner.edges.flatMap {
                    
            $0.corners.filter { $0 != corner }
        }
        
        guard let lhs = corners.first,
              let rhs = corners.last else { return .empty }
        
        let v0 = triangle.vertex(lhs).position(.tile)
        let v1 = triangle.vertex(rhs).position(.tile)
        let v2 = triangle.vertex(corner).position(.tile)
        let v3 = v2.lerp(v0, 0.25)
        let v4 = v2.lerp(v1, 0.25)
        let v5 = v2.lerp(v0, 0.125)
        let v6 = v2.lerp(v1, 0.125)
        
        let base = Mesh.tile([v4, v3, v2],
                             0.1,
                             .init("#5C4F4A"))
        
        let part = Mesh.tile([v6, v5, v2],
                             0.5,
                             .init("#6FCF97"))
        
        return base.union(part)
    }
    
    internal func hedge(wall edge: Triangle.Edge,
                        _ triangle: Triangle) -> Mesh {
        
        let corners = triangle.corners.filter {
                    
            !edge.corners.contains($0)
        }
        
        guard let corner = corners.first,
              let lhs = edge.corners.first,
              let rhs = edge.corners.last  else { return .empty }
        
        let v0 = triangle.vertex(lhs).position(.tile)
        let v1 = triangle.vertex(rhs).position(.tile)
        let v2 = triangle.vertex(corner).position(.tile)
        let v3 = v0.lerp(v2, 0.25)
        let v4 = v1.lerp(v2, 0.25)
        let v5 = v0.lerp(v2, 0.125)
        let v6 = v1.lerp(v2, 0.125)
        
        let base = Mesh.tile([v3, v4, v1, v0],
                             0.1,
                             .init("#5C4F4A"))
        
        let part = Mesh.tile([v5, v6, v1, v0],
                             0.5,
                             .init("#6FCF97"))
        
        return base.union(part)
    }
    
    internal func hedge(tile corners: [Triangle.Corner],
                        _ triangle: Triangle) -> Mesh {
        
        let vertices = corners.map { triangle.vertex($0).position(.tile) }
                
        let polygons = Polygon.tile(vertices,
                                    0.1,
                                    .white)
        
        return Mesh(polygons)
    }
}
