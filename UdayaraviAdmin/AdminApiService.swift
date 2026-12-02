import Foundation

struct PendingQcProduct: Identifiable, Codable {
    let id: String
    let title: String
    let category_name: String?
    let price: Double?
    let stock_quantity: Int?
    let supplier_name: String?
}

struct ContactSettingsPayload: Codable {
    var phone_primary: String = "+919845012345"
    var phone_display: String = "+91 98450 12345 / +91 80 2345 6789"
    var whatsapp_number: String = "+919845012345"
    var email: String = "support@udayaravicreations.com"
    var address: String = "Udayaravi Creations Complex\n#42, 1st Cross, Silk Handloom Market, Chickpet\nBangalore, Karnataka - 560053, India"
    var business_hours: String = "Mon - Sat: 9:30 AM - 7:00 PM IST"
}

class AdminApiService: ObservableObject {
    @Published var authToken: String = UserDefaults.standard.string(forKey: "admin_auth_token") ?? ""
    private let baseUrl = "https://udayaravicreation.in/api"

    func fetchPendingQc(completion: @escaping ([PendingQcProduct]) -> Void) {
        guard let url = URL(string: "\(baseUrl)/product_qc.php?action=list_pending") else {
            completion([])
            return
        }
        var req = URLRequest(url: url)
        if !authToken.isEmpty {
            req.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        }
        URLSession.shared.dataTask(with: req) { data, _, _ in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let arr = json["data"] as? [[String: Any]],
                  let arrData = try? JSONSerialization.data(withJSONObject: arr),
                  let items = try? JSONDecoder().decode([PendingQcProduct].self, from: arrData) else {
                DispatchQueue.main.async { completion([]) }
                return
            }
            DispatchQueue.main.async { completion(items) }
        }.resume()
    }

    func updateProductQc(productId: String, approve: Bool, completion: @escaping (Bool, String) -> Void) {
        let action = approve ? "approve" : "reject"
        guard let url = URL(string: "\(baseUrl)/product_qc.php?action=\(action)") else {
            completion(false, "Invalid URL")
            return
        }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        if !authToken.isEmpty {
            req.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        }
        req.httpBody = "product_id=\(productId)".data(using: .utf8)

        URLSession.shared.dataTask(with: req) { data, _, err in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                DispatchQueue.main.async { completion(false, err?.localizedDescription ?? "Request failed") }
                return
            }
            let ok = (json["success"] as? Bool) ?? false
            let msg = (json["message"] as? String) ?? "Updated"
            DispatchQueue.main.async { completion(ok, msg) }
        }.resume()
    }

    func fetchContactSettings(completion: @escaping (ContactSettingsPayload) -> Void) {
        guard let url = URL(string: "\(baseUrl)/contact_settings.php?action=get") else {
            completion(ContactSettingsPayload())
            return
        }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let contact = json["contact"] as? [String: Any],
                  let cData = try? JSONSerialization.data(withJSONObject: contact),
                  let decoded = try? JSONDecoder().decode(ContactSettingsPayload.self, from: cData) else {
                DispatchQueue.main.async { completion(ContactSettingsPayload()) }
                return
            }
            DispatchQueue.main.async { completion(decoded) }
        }.resume()
    }

    func saveContactSettings(_ payload: ContactSettingsPayload, completion: @escaping (Bool, String) -> Void) {
        guard let url = URL(string: "\(baseUrl)/contact_settings.php?action=save") else {
            completion(false, "Invalid URL")
            return
        }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if !authToken.isEmpty {
            req.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        }
        req.httpBody = try? JSONEncoder().encode(payload)

        URLSession.shared.dataTask(with: req) { data, _, err in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                DispatchQueue.main.async { completion(false, err?.localizedDescription ?? "Save failed") }
                return
            }
            let ok = (json["success"] as? Bool) ?? false
            let msg = (json["message"] as? String) ?? "Saved"
            DispatchQueue.main.async { completion(ok, msg) }
        }.resume()
    }
}
