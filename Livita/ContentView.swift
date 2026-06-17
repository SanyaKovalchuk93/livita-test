import SwiftUI

// MARK: - App Entry

struct ContentView: View {
    var body: some View {
        NavigationStack {
            HomeView()
        }
    }
}

// MARK: - Home Screen

struct HomeView: View {
    var body: some View {
        ZStack {
            Color(hex: "#F3F2F1")
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Top bar
                HStack {
                    Button(action: {}) {
                        Text("GET PRO")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    colors: [Color(hex: "#FE9448"), Color(hex: "#B57BFF"), Color(hex: "#6981FF")],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .cornerRadius(96)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "person.crop.circle")
                        .font(.system(size: 24))
                        .foregroundColor(Color(hex: "#8C8C8F"))
                        .frame(width: 44, height: 44)
                    
                }
                .padding(.horizontal, 16)
                
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 8) {
                        FeatureCard(
                            title: "Redesign",
                            subtitle: "Refresh your space with a new interior look",
                            imageBefore: "img-before-1",
                            imageAfter: "img-after-1"
                            
                        )
                        
                        FeatureCard(
                            title: "Sketch to Render",
                            subtitle: "Refresh your space with a new interior look",
                            imageBefore: "img-before-2",
                            imageAfter: "img-after-2"
                        )
                        
                        FeatureCard(
                            title: "Design Transfer",
                            subtitle: "Refresh your space with a new interior look",
                            imageBefore: "img-before-3",
                            imageAfter: "img-after-3"
                        )
                        FeatureCard(
                            title: "Decor Staging",
                            subtitle: "Refresh your space with a new interior look",
                            imageBefore: "img-before-4",
                            imageAfter: "img-after-4"
                        )
                        
                        FeatureCard(
                            title: "Text to Design",
                            subtitle: "Refresh your space with a new interior look",
                            imageBefore: "img-before-5",
                            imageAfter: "img-after-5"
                        )
                        
                        FeatureCard(
                            title: "Upscale",
                            subtitle: "Refresh your space with a new interior look",
                            imageBefore: "img-before-6",
                            imageAfter: "img-after-6"
                        )
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, 80)
                }
            }
            
            VStack {
                Spacer()

                ZStack(alignment: .bottom) {

                    
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0),
                            Color.white.opacity(1)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 96)

                    
                    HStack(spacing: 0) {
                        Button {
                            
                        } label: {
                            TabBarItem(
                                icon: "sparkles",
                                label: "Tools",
                                isSelected: true
                            )
                        }
                        .buttonStyle(PressableStyle())

                        Button {
                            
                        } label: {
                            TabBarItem(
                                icon: "photo.on.rectangle",
                                label: "Gallery",
                                isSelected: false
                            )
                        }
                        .buttonStyle(PressableStyle())

                        Button {
                            
                        } label: {
                            TabBarItem(
                                icon: "safari.fill",
                                label: "Discover",
                                isSelected: false
                            )
                        }
                        .buttonStyle(PressableStyle())
                    }
                    .padding(.vertical, 5.5)
                    .background(
                        RoundedRectangle(cornerRadius: 96)
                            .fill(.white)
                            .shadow(
                                color: .black.opacity(0.04),
                                radius: 8,
                                x: 2,
                                y: 2
                            )
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 34)
                }
            }
            .ignoresSafeArea(edges: .bottom)
            
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Feature Card

struct FeatureCard: View {
    let title: String
    let subtitle: String
    let imageBefore: String
    let imageAfter: String
    var body: some View {
        VStack(spacing: 8) {
            NavigationLink {
                SketchToRenderView(
                    beforeImage: imageBefore,
                    afterImage: imageAfter
                )
            } label: {
                HStack(spacing: 2) {
                    GeometryReader { geo in
                        ZStack {
                            Image(imageAfter)
                                .resizable()
                                .scaledToFill()
                                .frame(width: geo.size.width, height: 129)
                            Rectangle()
                                .fill(Color.white)
                                .frame(width: 2)
                            
                            Image(imageBefore)
                                .resizable()
                                .scaledToFill()
                                .frame(width: geo.size.width, height: 129)
                                .mask(
                                    HStack(spacing: 0) {
                                        Rectangle()
                                            .frame(width: geo.size.width * 0.5)
                                        
                                        Spacer(minLength: 0)
                                    }
                                )
                        }
                        .clipped()
                    }
                    .frame(height: 129)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
            HStack(alignment: .bottom, spacing: 40) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.black)
                    Text(subtitle)
                        .font(.system(size: 14))
                        .foregroundColor(Color(hex: "#8C8C8F"))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .lineLimit(2)
                }
                NavigationLink {
                    SketchToRenderView(
                        beforeImage: imageBefore,
                        afterImage: imageAfter
                    )
                } label: {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .frame(width: 49, height: 32)
                        .background(Color.black)
                        .clipShape(Capsule())
                }
            }
        }
        .padding(12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        
        
    }
}

// MARK: - Sketch to Render Screen

struct SketchToRenderView: View {
    
    let beforeImage: String
    let afterImage: String
    
    @State private var sliderPosition: CGFloat = 0.5
    
    var body: some View {
        ZStack {
            Color(hex: "#F3F2F1")
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // Before / After comparison area
                GeometryReader { geo in
                    
                    ZStack {
                        
                        Image(afterImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: geo.size.width, height: 436)
                            .clipped()
                        
                        Image(beforeImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: geo.size.width, height: 436)
                            .clipped()
                            .mask(
                                HStack(spacing: 0) {
                                    Rectangle()
                                        .frame(width: geo.size.width * sliderPosition)
                                    
                                    Spacer(minLength: 0)
                                }
                            )
                            .overlay(alignment: .top) {
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#000000").opacity(0.3),
                                        Color(hex: "#000000").opacity(0)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                                .frame(height: 55)
                                .clipShape(
                                        UnevenRoundedRectangle(
                                            topLeadingRadius: 24,
                                            topTrailingRadius: 24
                                        )
                                    )
                            }
                        
                        // Before / After labels
                        VStack {
                            HStack {
                                Text("Before")
                                    .font(.system(size: 14, weight: .semibold))
                                    .padding(6)
                                    .foregroundStyle(.black)
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(96)
                                    .padding(.leading, 16)
                                
                                Spacer()
                                
                                Text("After")
                                    .font(.system(size: 14, weight: .semibold))
                                    .padding(6)
                                    .foregroundStyle(.black)
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(96)
                                    .padding(.trailing, 16)
                            }
                            .padding(.top, 16)
                            Spacer()
                        }
                        
                        // Divider line
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 4)
                            .offset(x: geo.size.width * (sliderPosition - 0.5))
                        
                        // Drag handle
                        Circle()
                            .fill(Color.white)
                            .frame(width: 44, height: 44)
                            .shadow(color: .black.opacity(0.25), radius: 4, y: 4)
                            .overlay(
                                Image(systemName: "chevron.up.chevron.down")
                                    .font(.system(size: 20, weight: .regular))
                                    .foregroundColor(.black)
                                    .rotationEffect(.degrees(90))
                                
                            )
                            .offset(x: geo.size.width * (sliderPosition - 0.5))
                        
                    }
                    .frame(width: geo.size.width, height: 436)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let newPosition = value.location.x / geo.size.width
                                sliderPosition = min(max(newPosition, 0), 1)
                            }
                    )
                    .frame(width: geo.size.width, height: 436)
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                // Bottom buttons
                VStack(spacing: 16) {
                    HStack(spacing: 8) {
                        // Resize
                        Button(action: {}) {
                            HStack(spacing: 6) {
                                Image(systemName: "arrow.up.and.down.and.sparkles")
                                    .font(.system(size: 14))
                                Text("Resize")
                                    .font(.system(size: 14, weight: .medium))
                            }
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 48)
                            .background(Color.white)
                            .cornerRadius(40)
                            .overlay(
                                RoundedRectangle(cornerRadius: 40)
                                    .stroke(Color(hex: "#CECED0"), lineWidth: 1)
                            )
                        }
                        
                        // Save
                        Button(action: {}) {
                            HStack(spacing: 6) {
                                Image(systemName: "square.and.arrow.down")
                                    .font(.system(size: 14))
                                Text("Save")
                                    .font(.system(size: 14, weight: .medium))
                            }
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 48)
                            .background(Color.white)
                            .cornerRadius(40)
                            .overlay(
                                RoundedRectangle(cornerRadius: 40)
                                    .stroke(Color(hex: "#CECED0"), lineWidth: 1)
                            )
                        }
                    }
                    
                    // Regenerate
                    Button(action: {}) {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.counterclockwise")
                                .font(.system(size: 16, weight: .semibold))
                            Text("Regenerate")
                                .font(.system(size: 16, weight: .medium))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.black)
                        .cornerRadius(40)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
        }
    }
}

// MARK: - Tab Bar Item

struct TabBarItem: View {
    let icon: String
    let label: String
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 3) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(isSelected ? .black : Color(hex: "#ADACB1"))
            
            Text(label)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(isSelected ? .black : Color(hex: "#ADACB1"))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 5.5)
        .padding(.horizontal, 25)
        
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        
        self.init(red: r, green: g, blue: b)
    }
}

struct PressableStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1)
            .opacity(configuration.isPressed ? 0.8 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}
