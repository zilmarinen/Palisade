//
//  AppViewModel.swift
//  Palisade Viewer
//
//  Created by Zack Brown on 17/11/2025.
//

import Bivouac
import Alluvium
import Combine
import Deltille
import Euclid
import Foundation
import Palisade
import SceneKit
import SwiftUI

@MainActor
internal class AppViewModel: ObservableObject {
    
    @Published internal var rampart: Rampart = .hedge {
               
        didSet {

            guard oldValue != rampart else { return }

            updateScene()
        }
    }
    
    internal let triangle = Triangle.zero
    internal let vertex = Triangle.Vertex(-1, 1, 1)
    
    internal var vertices: [Triangle.Vertex] {
        
        Array(Set(triangle.perimeter.flatMap {
            
            $0.vertices
            
        }).subtracting(triangle.vertices))
    }
    
    internal var tiles: [Triangle] {
        
        Array(Set(vertices.flatMap {
            
            $0.tiles
        }))
    }
    
    internal let scene = SCNScene()
    
    internal let gridColor: NSColor = .grid
    internal let gridAlternateColor: NSColor = .gridAlternate
    
    internal let model = SCNNode()
    internal let wireframe = SCNNode()
    internal let surface = SCNNode()
    
    internal init() {
        
        updateScene()
        
        scene.rootNode.addChildNode(model)
        scene.rootNode.addChildNode(surface)
        
        model.addChildNode(wireframe)
    }
}

extension AppViewModel {
    
    private func updateScene() {
        
        updateModel()
        
        updateSurface()
    }
    
    private func updateModel() {
        
        var mesh = Mesh.empty
        
        for tile in tiles {
                 
            let vertices = tile.vertices.filter { self.vertices.contains($0) }
            
            let wedge = Wedge(tile,
                              vertices)
            
            let segment: Segment = {
                
                guard vertices.contains(vertex) else {
                    
                    return .wall(wedge: wedge)
                }
                
                switch wedge {
                    
                case .corner(let triangle,
                             let corner):
                    
                    return .doorwayCorner(triangle: triangle,
                                          corner: corner)
                    
                case .edge(let triangle,
                           let edge):
                    
                    let mirrored = vertices.first == vertex
                    
                    return .doorwayEdge(triangle: triangle,
                                        edge: edge,
                                        mirrored: mirrored)
                    
                default: fatalError("Invalid wedge")
                }
            }()
            
            let part = Mesh.fence(segment,
                                  rampart,
                                  .init(NSColor.red,
                                        NSColor.green))
            
            mesh = mesh.merge(part)
        }
        
        model.geometry = .init(mesh)
        wireframe.geometry = .init(wireframe: mesh)
    }
    
    private func updateSurface() {
        
        var mesh = Mesh.empty
        
        for tile in tiles {
            
            let color = tile.isPointy ? gridColor : gridAlternateColor
            
            guard let surface = Mesh.surface(tile.vertices.position(.tile),
                                             .init(color)) else { continue }
            
            mesh = mesh.merge(surface)
        }
        
        surface.geometry = .init(mesh)
    }
}
