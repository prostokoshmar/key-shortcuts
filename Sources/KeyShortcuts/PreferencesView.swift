import SwiftUI

struct PreferencesView: View {
    @ObservedObject var settings = AppSettings.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            Text("Preferences")
                .font(.title2.bold())

            Divider()

            // Trigger key
            VStack(alignment: .leading, spacing: 8) {
                Text("Trigger Key")
                    .font(.headline)
                Picker("", selection: $settings.triggerKey) {
                    ForEach(TriggerKey.allCases, id: \.self) { key in
                        Text(key.displayName).tag(key)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
            }

            // Trigger mode
            VStack(alignment: .leading, spacing: 8) {
                Text("Trigger Mode")
                    .font(.headline)
                Picker("", selection: $settings.triggerMode) {
                    ForEach(TriggerMode.allCases, id: \.self) { mode in
                        Text(mode.displayName).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
            }

            Divider()

            // Duration slider (context-sensitive)
            if settings.triggerMode == .hold {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Hold Duration")
                            .font(.headline)
                        Spacer()
                        Text("\(settings.holdDelay, specifier: "%.1f") s")
                            .foregroundStyle(.secondary)
                            .monospacedDigit()
                    }
                    Slider(value: $settings.holdDelay, in: 0.1...2.0, step: 0.1)
                    HStack {
                        Text("0.1 s")
                        Spacer()
                        Text("2.0 s")
                    }
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                }
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Double Press Window")
                            .font(.headline)
                        Spacer()
                        Text("\(Int(settings.doublePressInterval * 1000)) ms")
                            .foregroundStyle(.secondary)
                            .monospacedDigit()
                    }
                    Slider(value: $settings.doublePressInterval, in: 0.1...0.8, step: 0.05)
                    HStack {
                        Text("100 ms")
                        Spacer()
                        Text("800 ms")
                    }
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                }
            }
        }
        .padding(24)
        .frame(width: 400)
    }
}
