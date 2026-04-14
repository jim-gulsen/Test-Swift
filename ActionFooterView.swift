import SwiftUI

// MARK: - Design Tokens
struct DesignTokens {
    static let primaryColor = Color(red: 0.153, green: 0.376, blue: 0.941) // #2760F0
    static let primaryColorDark = Color(red: 0.122, green: 0.314, blue: 0.835) // #1F4FD4
    static let secondaryColor = Color.white
    static let textInverse = Color.white
    static let backgroundColor = Color(red: 0.961, green: 0.961, blue: 0.98) // #F5F6FA
    
    static let cornerRadiusFull: CGFloat = 28
    static let buttonHeight: CGFloat = 48
    static let buttonPaddingX: CGFloat = 20
    static let buttonPaddingY: CGFloat = 12
    
    static let containerPaddingX: CGFloat = 20
    static let gapMd: CGFloat = 16
    static let gapSm: CGFloat = 12
    static let gapXs: CGFloat = 8
    static let gapVertical: CGFloat = 8
    static let gapCardStack: CGFloat = 10
    
    static let borderWidth: CGFloat = 2
    static let shadowColor = Color.black.opacity(0.10)
    static let shadowRadius: CGFloat = 16
    static let shadowX: CGFloat = 0
    static let shadowY: CGFloat = -4
    
    static let fontSize: CGFloat = 18
    static let fontWeight: Font.Weight = .semibold
    static let lineHeight: CGFloat = 22.5
}

// MARK: - ActionFooter Variant Types
enum ActionFooterVariant {
    case single
    case singleClose
    case double
    case doubleClose
    case closeOnly
}

// MARK: - ActionFooter Component
struct ActionFooterView: View {
    let variant: ActionFooterVariant
    let hasShadow: Bool
    let onPrimaryAction: (() -> Void)?
    let onSecondaryAction: (() -> Void)?
    let onClose: (() -> Void)?
    
    init(
        variant: ActionFooterVariant = .single,
        hasShadow: Bool = false,
        onPrimaryAction: (() -> Void)? = nil,
        onSecondaryAction: (() -> Void)? = nil,
        onClose: (() -> Void)? = nil
    ) {
        self.variant = variant
        self.hasShadow = hasShadow
        self.onPrimaryAction = onPrimaryAction
        self.onSecondaryAction = onSecondaryAction
        self.onClose = onClose
    }
    
    var body: some View {
        VStack(spacing: containerSpacing) {
            VStack(spacing: contentSpacing) {
                switch variant {
                case .single:
                    ActionButton(style: .primary, title: "Continue", action: onPrimaryAction)
                    
                case .singleClose:
                    ActionButton(style: .primary, title: "Continue", action: onPrimaryAction)
                    CloseButton(action: onClose)
                    
                case .double:
                    ActionButton(style: .primary, title: "Continue", action: onPrimaryAction)
                    ActionButton(style: .secondary, title: "Go Back", action: onSecondaryAction)
                    
                case .doubleClose:
                    ActionButton(style: .primary, title: "Continue", action: onPrimaryAction)
                    ActionButton(style: .secondary, title: "Go Back", action: onSecondaryAction)
                    CloseButton(action: onClose)
                    
                case .closeOnly:
                    CloseButton(action: onClose)
                }
            }
            .padding(.horizontal, DesignTokens.gapSm)
            .padding(.vertical, variant == .singleClose || variant == .doubleClose ? DesignTokens.gapMd : DesignTokens.gapMd)
        }
        .padding(.horizontal, DesignTokens.containerPaddingX)
        .padding(.vertical, DesignTokens.gapMd)
        .frame(maxWidth: .infinity)
        .background(DesignTokens.secondaryColor)
        .if(hasShadow) { view in
            view.shadow(
                color: DesignTokens.shadowColor,
                radius: DesignTokens.shadowRadius,
                x: DesignTokens.shadowX,
                y: DesignTokens.shadowY
            )
        }
    }
    
    private var containerSpacing: CGFloat {
        switch variant {
        case .double, .doubleClose:
            return DesignTokens.gapVertical
        case .singleClose:
            return DesignTokens.gapCardStack
        default:
            return DesignTokens.gapMd
        }
    }
    
    private var contentSpacing: CGFloat {
        switch variant {
        case .closeOnly:
            return DesignTokens.gapSm
        case .singleClose:
            return DesignTokens.gapVertical
        default:
            return DesignTokens.gapMd
        }
    }
}

// MARK: - Action Button Component
struct ActionButton: View {
    enum Style {
        case primary
        case secondary
    }
    
    let style: Style
    let title: String
    let action: (() -> Void)?
    
    var body: some View {
        Button(action: { action?() }) {
            Text(title)
                .font(.system(size: DesignTokens.fontSize, weight: DesignTokens.fontWeight))
                .lineLimit(1)
                .frame(maxWidth: .infinity)
                .frame(height: DesignTokens.buttonHeight)
                .foregroundColor(foregroundColor)
                .background(backgroundColor)
                .cornerRadius(DesignTokens.cornerRadiusFull)
                .overlay(
                    RoundedRectangle(cornerRadius: DesignTokens.cornerRadiusFull)
                        .stroke(borderColor, lineWidth: borderWidth)
                )
        }
    }
    
    private var backgroundColor: Color {
        style == .primary ? DesignTokens.primaryColor : DesignTokens.secondaryColor
    }
    
    private var foregroundColor: Color {
        style == .primary ? DesignTokens.textInverse : DesignTokens.primaryColor
    }
    
    private var borderColor: Color {
        style == .primary ? .clear : DesignTokens.primaryColor
    }
    
    private var borderWidth: CGFloat {
        style == .primary ? 0 : DesignTokens.borderWidth
    }
}

// MARK: - Close Button Component
struct CloseButton: View {
    let action: (() -> Void)?
    
    var body: some View {
        Button(action: { action?() }) {
            Image(systemName: "xmark")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(DesignTokens.primaryColor)
                .frame(width: 48, height: 44)
        }
    }
}

// MARK: - View Modifier Helper
extension View {
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            return AnyView(transform(self))
        } else {
            return AnyView(self)
        }
    }
}

// MARK: - Preview
#Preview("Single") {
    VStack(spacing: 20) {
        ActionFooterView(variant: .single)
        ActionFooterView(variant: .single, hasShadow: true)
    }
    .padding()
    .background(DesignTokens.backgroundColor)
}

#Preview("Double") {
    VStack(spacing: 20) {
        ActionFooterView(variant: .double)
        ActionFooterView(variant: .double, hasShadow: true)
    }
    .padding()
    .background(DesignTokens.backgroundColor)
}

#Preview("Close") {
    VStack(spacing: 20) {
        ActionFooterView(variant: .closeOnly)
        ActionFooterView(variant: .closeOnly, hasShadow: true)
    }
    .padding()
    .background(DesignTokens.backgroundColor)
}
