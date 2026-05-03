//
//  Mesh+Fence.swift
//  Palisade
//
//  Created by Zack Brown on 03/05/2026.
//

import Alluvium
import Bivouac
import Deltille
import Euclid

// MARK: Fence

extension Rampart {
    
    internal func fence(doorway corner: Triangle.Corner,
                        _ triangle: Triangle) -> Mesh {
        
        .empty
    }
    
    internal func fence(doorway edge: Triangle.Edge,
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
        let v7 = v3.lerp(v2, 0.125)
        let v8 = v3.lerp(v4, 0.125)
        
        let tile = Mesh.tile(triangle.vertices.position(.tile),
                             1.0,
                             .white)
        
        let base = Mesh.tile(mirrored ? [v3, v5, v6] : [v3, v6, v5],
                             0.1,
                             colorPalette.primary)
        
        let part = Mesh.tile(mirrored ? [v3, v7, v8] : [v3, v8, v7],
                             0.5,
                             colorPalette.secondary)
        
        return base.union(part)
    }
    
    internal func fence(wall corner: Triangle.Corner,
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
                             colorPalette.primary)
        
        let part = Mesh.tile([v6, v5, v2],
                             0.5,
                             colorPalette.secondary)
        
        return base.union(part)
    }
    
    internal func fence(wall edge: Triangle.Edge,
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
                             colorPalette.primary)
        
        let part = Mesh.tile([v5, v6, v1, v0],
                             0.5,
                             colorPalette.secondary)
        
        return base.union(part)
    }
    
    internal func fence(tile corners: [Triangle.Corner],
                        _ triangle: Triangle) -> Mesh {
        
        let vertices = corners.map { triangle.vertex($0).position(.tile) }
                
        let polygons = Polygon.tile(vertices,
                                    0.1,
                                    colorPalette.secondary)
        
        return Mesh(polygons)
    }
}

