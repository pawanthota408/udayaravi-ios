import SwiftUI

struct AdminNavigationView: View {
    @EnvironmentObject var api: AdminApiService
    @State private var isLoggedIn: Bool = !(UserDefaults.standard.string(forKey: "admin_auth_token") ?? "").isEmpty

    var body: some View {
        if !isLoggedIn {
            AdminLoginView(onLoginSuccess: { isLoggedIn = true })
        } else {
            NavigationView {
                List {
                    Section(header: Text("Core Operations")) {
                        NavigationLink("Dashboard", destination: AdminDashboardView())
                        NavigationLink("Orders", destination: AdminOrdersView())
                        NavigationLink("Catalog & Product QC", destination: ProductQcView())
                        NavigationLink("Categories", destination: AdminCategoriesView())
                        NavigationLink("Offers & Coupons", destination: AdminOffersView())
                    }

                    Section(header: Text("People & Partners")) {
                        NavigationLink("Customers", destination: AdminCustomersView())
                        NavigationLink("Suppliers", destination: AdminSuppliersView())
                        NavigationLink("Employees", destination: AdminEmployeesView())
                        NavigationLink("Manage Admins", destination: AdminManageAdminsView())
                        NavigationLink("Roles & Permissions", destination: AdminRolesView())
                    }

                    Section(header: Text("Logistics & Support")) {
                        NavigationLink("Logistics & Shipping", destination: AdminLogisticsView())
                        NavigationLink("Live Support Chat", destination: AdminLiveChatView())
                        NavigationLink("Diagnostics", destination: AdminDiagnosticsView())
                    }

                    Section(header: Text("Account & Settings")) {
                        NavigationLink("Buyer Contact Us Details", destination: ContactSettingsView())
                        NavigationLink("Admin Settings", destination: AdminSettingsView())
                        NavigationLink("Admin Profile", destination: AdminProfileView(onLogout: {
                            api.authToken = ""
                            UserDefaults.standard.removeObject(forKey: "admin_auth_token")
                            isLoggedIn = false
                        }))
                    }
                }
                .navigationTitle("Udayaravi Admin")
            }
        }
    }
}
