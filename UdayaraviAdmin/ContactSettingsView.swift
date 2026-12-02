import SwiftUI

struct ContactSettingsView: View {
    @EnvironmentObject var api: AdminApiService
    @State private var form = ContactSettingsPayload()
    @State private var isSaving = false
    @State private var statusMessage = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Phone & WhatsApp")) {
                    TextField("Primary Dial Number", text: $form.phone_primary)
                    TextField("Display Phone Numbers", text: $form.phone_display)
                    TextField("WhatsApp Number", text: $form.whatsapp_number)
                }

                Section(header: Text("Email & Hours")) {
                    TextField("Support Email", text: $form.email)
                    TextField("Business Hours", text: $form.business_hours)
                }

                Section(header: Text("Store / Office Address")) {
                    TextEditor(text: $form.address)
                        .frame(minHeight: 80)
                }

                Section {
                    Button(action: save) {
                        if isSaving {
                            ProgressView()
                        } else {
                            Text("Save Contact Details")
                                .fontWeight(.bold)
                        }
                    }
                    .disabled(isSaving)
                }

                if !statusMessage.isEmpty {
                    Section {
                        Text(statusMessage)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Buyer Contact Us")
            .onAppear {
                api.fetchContactSettings { loaded in
                    form = loaded
                }
            }
        }
    }

    private func save() {
        isSaving = true
        api.saveContactSettings(form) { _, msg in
            isSaving = false
            statusMessage = msg
        }
    }
}
