import Foundation
import Network
import SystemConfiguration

class NetworkHelper: ObservableObject {
    @Published var publicIP: String = "Yükleniyor..."
    @Published var wifiIP: String = "Yükleniyor..."
    
    func refreshNetworkInfo() {
        fetchPublicIP()
        fetchWifiIP()
    }
    
    private func fetchPublicIP() {
        guard let url = URL(string: "https://api.ipify.org?format=text") else {
            publicIP = "Hata"
            return
        }
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.publicIP = "Hata: \(error.localizedDescription)"
                    return
                }
                
                if let data = data, let ipString = String(data: data, encoding: .utf8) {
                    self?.publicIP = ipString.trimmingCharacters(in: .whitespacesAndNewlines)
                } else {
                    self?.publicIP = "Bilinmiyor"
                }
            }
        }.resume()
    }
    
    private func fetchWifiIP() {
        var ifaddr: UnsafeMutablePointer<ifaddrs>?
        
        guard getifaddrs(&ifaddr) == 0 else {
            wifiIP = "Hata"
            return
        }
        
        defer { freeifaddrs(ifaddr) }
        
        var ptr = ifaddr
        while ptr != nil {
            defer { ptr = ptr?.pointee.ifa_next }
            
            let interface = ptr?.pointee
            let addrFamily = interface?.ifa_addr.pointee.sa_family
            
            if addrFamily == UInt8(AF_INET) {
                let name = String(cString: (interface?.ifa_name)!)
                if name == "en0" {
                    var hostname = [CChar](repeating: 0, count: Int(NI_MAXHOST))
                    getnameinfo(interface?.ifa_addr,
                              socklen_t((interface?.ifa_addr.pointee.sa_len)!),
                              &hostname,
                              socklen_t(hostname.count),
                              nil,
                              0,
                              NI_NUMERICHOST)
                    wifiIP = String(cString: hostname)
                    return
                }
            }
        }
        
        wifiIP = "Wi-Fi bağlantısı yok"
    }
}
