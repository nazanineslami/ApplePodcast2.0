import SwiftUI

struct NowPlayingView: View {

    @State private var progress: Double = 0.12
    @State private var volume: Double = 0.35
    @State private var playbackSpeed: Double = 1.0

    let speedOptions: [Double] = [0.75, 1.0, 1.25, 1.5, 2.0]

    var body: some View {
        ZStack {

            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.80, green: 0.30, blue: 0.25),
                    Color(red: 0.55, green: 0.18, blue: 0.12)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {

                // Top grabber
                Capsule()
                    .fill(Color.white.opacity(0.35))
                    .frame(width: 90, height: 5)
                    .padding(.top, 8)

                Spacer(minLength: 0)

                // Main artwork
                Image("Podcast")
                    .resizable()
                    .aspectRatio(1, contentMode: .fill)
                    .frame(width: 320, height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 32))
                    .shadow(color: Color.black.opacity(0.35), radius: 18, y: 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 32)
                            .stroke(Color.white.opacity(0.08), lineWidth: 0.5)
                    )

                Spacer(minLength: 8)

                // Episode info
                VStack(alignment: .leading, spacing: 6) {

                    HStack(spacing: 12) {

                        Image("episode_art")
                            .resizable()
                            .frame(width: 44, height: 44)
                            .clipShape(RoundedRectangle(cornerRadius: 8))

                        VStack(alignment: .leading, spacing: 2) {

                            Text("3 NOVEMBER")
                                .font(.caption2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white.opacity(0.75))

                            Text("La pizzeria di Sophia Loren")
                                .font(.system(size: 22, weight: .semibold))
                                .foregroundColor(.white)

                            Text("Ascolta bene! Italian Listening Practice")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                        }

                        Spacer()

                        Image(systemName: "ellipsis")
                            .rotationEffect(.degrees(90))
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .padding(.horizontal, 24)

                // Progress bar
                VStack(spacing: 6) {

                    Slider(value: $progress)
                        .tint(.white)
                        .padding(.horizontal, 16)

                    HStack {
                        Text("0:00")
                        Spacer()
                        Text("9:41")
                    }
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.horizontal, 24)
                }

                // Playback Controls (with SPEED button)
                HStack(spacing: 45) {

                    // Speed button
                    Button { changeSpeed() } label: {
                        Text("\(cleanSpeed(playbackSpeed))×")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                    }

                    // Backward
                    Button { } label: {
                        Image(systemName: "gobackward.15")
                            .font(.system(size: 32))
                    }

                    // Play button
                    Button { } label: {
                        ZStack {
                            Circle()
                                .fill(Color.white)
                                .frame(width: 70, height: 70)
                                .shadow(radius: 8)

                            Image(systemName: "play.fill")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color(red: 0.75, green: 0.27, blue: 0.20))
                        }
                    }

                    // Forward
                    Button { } label: {
                        Image(systemName: "goforward.30")
                            .font(.system(size: 32))
                    }

                    // Sleep
                    Button { } label: {
                        Image(systemName: "moon.zzz.fill")
                            .font(.system(size: 26))
                    }
                }
                .foregroundColor(.white)
                .padding(.top, 8)

                // Volume bar with icons (NEW)
                HStack(spacing: 16) {

                    Image(systemName: "speaker.fill")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 18))

                    Slider(value: $volume)
                        .tint(.white)

                    Image(systemName: "speaker.wave.3.fill")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 20))
                }
                .padding(.horizontal, 24)
                .padding(.top, 4)

                // Bottom bar icons
                HStack {
                    Image(systemName: "text.bubble")
                        .font(.system(size: 22))

                    Spacer()

                    Image(systemName: "airplayaudio")
                        .font(.system(size: 24))

                    Spacer()

                    Image(systemName: "list.bullet")
                        .font(.system(size: 24))
                }
                .foregroundColor(.white.opacity(0.9))
                .padding(.horizontal, 60)
                .padding(.bottom, 12)

                // Home indicator
                Capsule()
                    .fill(Color.white.opacity(0.8))
                    .frame(width: 140, height: 5)
                    .padding(.bottom, 8)
            }
        }
        .preferredColorScheme(.dark)
    }

    // FORMAT SPEED LABEL
    func cleanSpeed(_ speed: Double) -> String {
        speed == floor(speed) ? String(Int(speed)) : String(speed)
    }

    // CYCLE BETWEEN SPEED OPTIONS
    func changeSpeed() {
        if let idx = speedOptions.firstIndex(of: playbackSpeed) {
            playbackSpeed = speedOptions[(idx + 1) % speedOptions.count]
        }
    }
}

#Preview {
    NowPlayingView()
        .previewDevice("iPhone 17 Pro")
}

