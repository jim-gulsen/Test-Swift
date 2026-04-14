import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    VStack(spacing: 6) {
                        Text("ActionFooter")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.black)
                        Text("Component variants showcase")
                            .font(.system(size: 15))
                            .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 32)
                    .padding(.horizontal, 24)
                    
                    // Variants Grid
                    VStack(spacing: 24) {
                        VariantCard(
                            title: "single · no shadow",
                            content: {
                                ActionFooterView(variant: .single)
                            }
                        )
                        
                        VariantCard(
                            title: "single · shadow",
                            content: {
                                ActionFooterView(variant: .single, hasShadow: true)
                            }
                        )
                        
                        VariantCard(
                            title: "double · no shadow",
                            content: {
                                ActionFooterView(variant: .double)
                            }
                        )
                        
                        VariantCard(
                            title: "double · shadow",
                            content: {
                                ActionFooterView(variant: .double, hasShadow: true)
                            }
                        )
                        
                        VariantCard(
                            title: "double-close · no shadow",
                            content: {
                                ActionFooterView(variant: .doubleClose)
                            }
                        )
                        
                        VariantCard(
                            title: "double-close · shadow",
                            content: {
                                ActionFooterView(variant: .doubleClose, hasShadow: true)
                            }
                        )
                        
                        VariantCard(
                            title: "close · no shadow",
                            content: {
                                ActionFooterView(variant: .closeOnly)
                            }
                        )
                        
                        VariantCard(
                            title: "close · shadow",
                            content: {
                                ActionFooterView(variant: .closeOnly, hasShadow: true)
                            }
                        )
                        
                        VariantCard(
                            title: "single-close · no shadow",
                            content: {
                                ActionFooterView(variant: .singleClose)
                            }
                        )
                        
                        VariantCard(
                            title: "single-close · shadow",
                            content: {
                                ActionFooterView(variant: .singleClose, hasShadow: true)
                            }
                        )
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 48)
                }
            }
            .background(DesignTokens.backgroundColor)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Variant Card Component
struct VariantCard<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content
    
    var body: some View {
        VStack(spacing: 0) {
            // Label
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .tracking(0.6)
                .textCase(.uppercase)
                .foregroundColor(Color(red: 0.533, green: 0.533, blue: 0.533))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 12)
                .padding(.horizontal, 20)
                .borderBottom(width: 1, color: Color(red: 0.941, green: 0.941, blue: 0.941))
            
            // Content
            VStack {
                content()
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.08), radius: 4)
    }
}

// MARK: - Border Bottom Modifier
struct BorderBottomModifier: ViewModifier {
    let width: CGFloat
    let color: Color
    
    func body(content: Content) -> some View {
        VStack(spacing: 0) {
            content
            Divider()
                .frame(height: width)
                .background(color)
        }
    }
}

extension View {
    func borderBottom(width: CGFloat = 1, color: Color = .gray) -> some View {
        modifier(BorderBottomModifier(width: width, color: color))
    }
}

#Preview {
    ContentView()
}
