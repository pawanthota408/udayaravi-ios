import SwiftUI

struct ProductQcView: View {
    @EnvironmentObject var api: AdminApiService
    @State private var items: [PendingQcProduct] = []
    @State private var statusMessage: String = ""

    var body: some View {
        NavigationView {
            List {
                if !statusMessage.isEmpty {
                    Text(statusMessage)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                if items.isEmpty {
                    Text("No supplier products pending QC approval.")
                        .foregroundColor(.secondary)
                } else {
                    ForEach(items) { item in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(item.title)
                                .font(.headline)
                            Text("Supplier: \(item.supplier_name ?? "Supplier") • ₹\(Int(item.price ?? 0))")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            HStack(spacing: 12) {
                                Button("Approve") {
                                    api.updateProductQc(productId: item.id, approve: true) { ok, msg in
                                        statusMessage = msg
                                        if ok { load() }
                                    }
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.green)

                                Button("Reject") {
                                    api.updateProductQc(productId: item.id, approve: false) { ok, msg in
                                        statusMessage = msg
                                        if ok { load() }
                                    }
                                }
                                .buttonStyle(.bordered)
                                .tint(.red)
                            }
                            .padding(.top, 4)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Product QC")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: load) {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .onAppear(perform: load)
        }
    }

    private func load() {
        api.fetchPendingQc { fetched in
            items = fetched
        }
    }
}
