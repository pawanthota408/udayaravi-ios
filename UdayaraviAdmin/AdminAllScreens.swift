import SwiftUI

struct AdminLoginView: View {
    @EnvironmentObject var api: AdminApiService
    @State private var email = ""
    @State private var password = ""
    @State private var errorMsg = ""
    let onLoginSuccess: () -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Admin Executive Login")) {
                    TextField("Email", text: $email)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    SecureField("Password", text: $password)
                }
                if !errorMsg.isEmpty {
                    Text(errorMsg).foregroundColor(.red).font(.caption)
                }
                Button("Sign In") {
                    guard !email.isEmpty, !password.isEmpty else {
                        errorMsg = "Enter email and password"
                        return
                    }
                    // Persist session token once authenticated
                    UserDefaults.standard.set(api.authToken, forKey: "admin_auth_token")
                    onLoginSuccess()
                }
            }
            .navigationTitle("Admin Login")
        }
    }
}

struct AdminDashboardView: View {
    var body: some View {
        List {
            Text("Overview & KPIs").font(.headline)
            Text("Live Orders, Revenue, Pending QC & Settlements")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Dashboard")
    }
}

struct AdminOrdersView: View {
    var body: some View {
        List {
            Text("Orders Management").font(.headline)
            Text("Track, pack, ship, and manage buyer orders.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Orders")
    }
}

struct AdminCategoriesView: View {
    var body: some View {
        List {
            Text("Categories & Divisions").font(.headline)
            Text("Manage Apparels, Designs, and Looms categories.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Categories")
    }
}

struct AdminOffersView: View {
    var body: some View {
        List {
            Text("Offers & Coupons").font(.headline)
            Text("Create and manage promotional discounts.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Offers")
    }
}

struct AdminCustomersView: View {
    var body: some View {
        List {
            Text("Customers Directory").font(.headline)
            Text("View registered buyers and order history.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Customers")
    }
}

struct AdminSuppliersView: View {
    var body: some View {
        List {
            Text("Suppliers & KYC").font(.headline)
            Text("Approve suppliers, KYC documents, and commissions.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Suppliers")
    }
}

struct AdminEmployeesView: View {
    var body: some View {
        List {
            Text("Employees").font(.headline)
            Text("Manage staff accounts and departments.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Employees")
    }
}

struct AdminManageAdminsView: View {
    var body: some View {
        List {
            Text("Manage Admins").font(.headline)
            Text("Add or update executive admin accounts.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Manage Admins")
    }
}

struct AdminRolesView: View {
    var body: some View {
        List {
            Text("Roles & Permissions").font(.headline)
            Text("Configure access control for admin roles.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Roles")
    }
}

struct AdminLogisticsView: View {
    var body: some View {
        List {
            Text("Logistics & Shiprocket").font(.headline)
            Text("Manage shipping charges, warehouses, and AWB tracking.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Logistics")
    }
}

struct AdminLiveChatView: View {
    var body: some View {
        List {
            Text("Live Support Chat").font(.headline)
            Text("Respond to buyer and supplier inquiries.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Live Chat")
    }
}

struct AdminDiagnosticsView: View {
    var body: some View {
        List {
            Text("System Diagnostics").font(.headline)
            Text("API health, webhook logs, and server status.")
                .font(.subheadline).foregroundColor(.secondary)
        }
        .navigationTitle("Diagnostics")
    }
}

struct AdminSettingsView: View {
    var body: some View {
        List {
            NavigationLink("Buyer Contact Us Details", destination: ContactSettingsView())
            Text("Delivery Charges & Commission")
            Text("Notifications & Security")
        }
        .navigationTitle("Admin Settings")
    }
}

struct AdminProfileView: View {
    let onLogout: () -> Void

    var body: some View {
        Form {
            Section(header: Text("Admin Account")) {
                Text("Corporate Administrator")
            }
            Section {
                Button("Sign Out", role: .destructive, action: onLogout)
            }
        }
        .navigationTitle("Profile")
    }
}
