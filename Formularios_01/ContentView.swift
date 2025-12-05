//
//  ContentView.swift
//  Formularios_01
//
//  Created by DAMII on 30/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var nombre = ""
    @State private var ciudad = ""
    @State private var edad = 32
    
    var body: some View {
        NavigationView{
            Form {
                Section(header: Text("Informacion Personal")) {
                    TextField("Nombre:", text: $nombre)
                    
                    TextField("Nombre:", text: $ciudad)
                    
                    Stepper("Edad: \(edad)", value: $edad, in: 0...100)
                        
                    
                }
                
                Section{
                    
                    Button(action:{
                        print("Nombre: \(nombre)")
                        print("Ciudad: \(ciudad)")
                        print("Edad: \(edad)")
                    }) {
                        Text("Guardar")
                    }
                    Button("Guardar") {
                        print("Nombre: \(nombre)")
                        print("Ciudad: \(ciudad)")
                        print("Edad: \(edad)")
                    }
                }
                
            }
            .navigationTitle("Registro de Usuario")
        }
    }
}
