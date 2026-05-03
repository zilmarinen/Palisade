//
//  Mesh+Hedge.swift
//  Palisade
//
//  Created by Zack Brown on 03/05/2026.
//

import Alluvium
import Bivouac
import Deltille
import Euclid

// MARK: Hedge

extension Rampart {
    
    internal func hedge(doorway corner: Triangle.Corner,
                        _ triangle: Triangle) -> Mesh {
        
        let corners = corner.edges.flatMap {
                    
            $0.corners.filter { $0 != corner }
        }
        
        guard let lhs = corners.first,
              let rhs = corners.last else { return .empty }
        
        let v0 = triangle.vertex(lhs).position(.tile)
        let v1 = triangle.vertex(rhs).position(.tile)
        let v2 = triangle.vertex(corner).position(.tile)
        
        let v3 = v2.lerp(v0, 0.125)
        let v4 = v2.lerp(v1, 0.125)
        
        let elevation = (v2 - v1).length
        let height = (v2 - v3).length
        
        let part = Mesh.tile([v4, v3, v2],
                             height,
                             colorPalette.secondary)
        
        return part.translated(by: Vector(0.0, elevation - height, 0.0))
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

        let focus = triangle.vertex(mirrored ? lhs : rhs).position(.tile)
        let adjacent = triangle.vertex(mirrored ? rhs : lhs).position(.tile)
        let opposite = triangle.vertex(corner).position(.tile)
        
        let v0 = focus.lerp(opposite, 0.25)
        let v1 = focus.lerp(adjacent, 0.25)
        let v2 = focus.lerp(opposite, 0.125)
        let v3 = focus.lerp(adjacent, 0.125)
        let v4 = adjacent.lerp(opposite, 0.125)
        
        let elevation = (focus - adjacent).length
        let height = (focus - v2).length
        
        let arc = Mesh.tile(mirrored ? [adjacent, v3, v2, v4] : [v4, v2, v3, adjacent],
                            height,
                            colorPalette.secondary).translated(by: .init(0.0, elevation - height, 0.0))
        
        let base = Mesh.tile(mirrored ? [focus, v0, v1] : [focus, v1, v0],
                             0.1,
                             colorPalette.primary)
        
        let part = Mesh.tile(mirrored ? [focus, v2, v3] : [focus, v3, v2],
                             elevation,
                             colorPalette.secondary)
        
        return base.union(part).union(arc)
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
                             colorPalette.primary)
        
        let part = Mesh.tile([v6, v5, v2],
                             0.5,
                             colorPalette.secondary)
        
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
                             colorPalette.primary)
        
        let part = Mesh.tile([v5, v6, v1, v0],
                             0.5,
                             colorPalette.secondary)
        
        return base.union(part)
    }
    
    internal func hedge(tile corners: [Triangle.Corner],
                        _ triangle: Triangle) -> Mesh {
        
        let vertices = corners.map { triangle.vertex($0).position(.tile) }
                
        let polygons = Polygon.tile(vertices,
                                    0.1,
                                    colorPalette.secondary)
        
        return Mesh(polygons)
    }
}

