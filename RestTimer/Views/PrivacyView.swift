import SwiftUI

struct PrivacyView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Rest between sets.").foregroundStyle(.secondary)
                    Text("Privacy").font(.headline)
                    Text("privacy_app")
                    Text("On your watch").font(.headline)
                    Text("privacy_local")
                    Text("Support").font(.headline)
                    Text("privacy_support")
                    Text(verbatim: "sys.dll+resttimer@gmail.com")
                    Text("Full policy").font(.headline)
                    Text(verbatim: "https://resttimer.artfaal.ru/privacy/")
                }
                .font(.footnote)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            }
            .navigationTitle("RestTimer")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
