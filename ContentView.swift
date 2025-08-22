import SwiftUI

struct ContentView: View {
    @StateObject private var networkHelper = NetworkHelper()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                List {
                    HStack {
                        Text("Public IP:")
                            .font(.headline)
                        Spacer()
                        Text(networkHelper.publicIP)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Wi-Fi IP:")
                            .font(.headline)
                        Spacer()
                        Text(networkHelper.wifiIP)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                }
                .listStyle(InsetGroupedListStyle())
                
                Button(action: {
                    networkHelper.refreshNetworkInfo()
                }) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                        Text("Yenile")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationTitle("Network Info")
            .onAppear {
                networkHelper.refreshNetworkInfo()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
