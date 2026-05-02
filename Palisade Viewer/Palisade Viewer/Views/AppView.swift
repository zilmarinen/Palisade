//
//  ContentView.swift
//  Palisade Viewer
//
//  Created by Zack Brown on 17/11/2025.
//

import Bivouac
import Deltille
import Palisade
import SceneKit
import SwiftUI

struct AppView: View {
    
    @ObservedObject private var viewModel = AppViewModel()
    
    var body: some View {
            
        #if os(iOS)
            NavigationStack {
        
                viewer
            }
        #else
            viewer
        #endif
    }
    
    var viewer: some View {
        
        ZStack(alignment: .bottomTrailing) {
            
            sceneView
        }
    }
    
    var sceneView: some View {
        
        SceneView(scene: viewModel.scene,
                  options: [.allowsCameraControl,
                            .autoenablesDefaultLighting])
        .toolbar {
            
            ToolbarItemGroup {
                
                toolbar
            }
        }
        .navigationTitle("Palisade")
    }
    
    @ViewBuilder
    var toolbar: some View {
        
        Picker("Rampart",
               selection: $viewModel.rampart) {
            
            ForEach(Rampart.allCases, id: \.self) { rampart in
                
                Text(rampart.id)
                    .id(rampart)
            }
        }
    }
}
