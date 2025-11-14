import SwiftUI

struct NowPlayingView: View {
    @State private var progress: Double = 0.12
    @State private var volume: Double = 0.35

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

                // Top grabber (the little bar under the time)
                VStack(spacing: 8) {
                    Capsule()
                        .fill(Color.white.opacity(0.35))
                        .frame(width: 90, height: 5)
                }
                .padding(.top, 8)

                Spacer(minLength: 0)

                // Big artwork
                // Big artwork
                Image("Podcast")
                    .resizable()
                    .aspectRatio(1, contentMode: .fill)
                    .frame(width: 320, height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                    .shadow(color: Color.black.opacity(0.35), radius: 18, x: 0, y: 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 32, style: .continuous)
                            .stroke(Color.white.opacity(0.08), lineWidth: 0.5)
                    )

                    
                Spacer(minLength: 8)

                // Podcast info row
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 12) {

                        Image("episode_art") // add this image to Assets.xcassets
                            .resizable()
                            .frame(width: 44, height: 44)
                            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                        VStack(alignment: .leading, spacing: 2) {
                            Text("3 NOVEMBER")
                                .font(.caption2)
                                .fontWeight(.semibold)
                                .kerning(1.4)
                                .foregroundColor(.white.opacity(0.75))

                            Text("La pizzeria di Sophia Loren")
                                .font(.system(size: 22, weight: .semibold))
                                .foregroundColor(.white)
                                .lineLimit(1)

                            Text("Ascolta bene! Italian Listening Practice")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                                .lineLimit(1)
                        }

                        Spacer()

                        Image(systemName: "ellipsis")
                            .rotationEffect(.degrees(90))
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .padding(.horizontal, 24)

                // Progress bar + time labels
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

                // Playback controls
                HStack(spacing: 60) {
                    Button {
                        // skip back 15s
                    } label: {
                        Image(systemName: "gobackward.15")
                            .font(.system(size: 32))
                    }

                    Button {
                        // play / pause
                    } label: {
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

                    Button {
                        // skip forward 30s
                    } label: {
                        Image(systemName: "goforward.30")
                            .font(.system(size: 32))
                    }

                    Button {
                        // sleep timer
                    } label: {
                        Image(systemName: "moon.zzz.fill")
                            .font(.system(size: 26))
                    }
                }
                .foregroundColor(.white)
                .padding(.top, 8)

                // Volume slider
                VStack(spacing: 8) {
                    Slider(value: $volume)
                        .tint(.white)
                        .padding(.horizontal, 24)
                }
                .padding(.top, 4)

                // Bottom buttons
                HStack {
                    Button {
                        // comments
                    } label: {
                        Image(systemName: "text.bubble")
                            .font(.system(size: 22))
                    }

                    Spacer()

                    Button {
                        // AirPlay
                    } label: {
                        Image(systemName: "airplayaudio")
                            .font(.system(size: 24))
                    }

                    Spacer()

                    Button {
                        // playlist
                    } label: {
                        Image(systemName: "list.bullet")
                            .font(.system(size: 24))
                    }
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
}

struct NowPlayingView_Previews: PreviewProvider {
    static var previews: some View {
        NowPlayingView()
            .previewDevice("iPhone 17 Pro")
    }
}

