//
//  GradientProgressBar.swift
//  TestTask
//
//  Created by Mykhailo Kravchuk on 24/10/2025.
//

import SwiftUI

struct GradientProgressBarView: View {
    var value: Double
    var height: CGFloat = 56

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let fillW = max(min(w * value, w), height)

            ZStack(alignment: .leading) {

                RoundedRectangle(cornerRadius: height/3.5, style: .continuous)
                    .fill(.white)

                RoundedRectangle(cornerRadius: height/3.5, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "#FF2B00"), Color(hex: "#FFE500")],
                            startPoint: .leading, endPoint: .trailing
                        )
                    )
                    .frame(width: fillW)
                    .shadow(color: .black.opacity(0.12), radius: 8, y: 2)
                    .animation(.easeInOut(duration: 0.5), value: fillW)


                RoundedRectangle(cornerRadius: height/3.5, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [Color(hex: "#FF2B00"), Color(hex: "#FFE500")],
                            startPoint: .top, endPoint: .bottom
                        ),
                        lineWidth: 3
                    )
            }
        
            .overlay(
                OutlinedText(
                    text: "\(Int(value * 100))%",
                    fontName: "RubikMonoOne-Regular",
                    fontSize: height * 0.55,
                    fill: .white,
                    stroke: UIColor(hex: "#7A025A"),
                    strokeWidth: 2
                )
                .allowsHitTesting(false)
            )
        }
        .frame(height: height)
    }
}

struct OutlinedText: UIViewRepresentable {
    var text: String
    var fontName: String = "RubikMonoOne-Regular"
    var fontSize: CGFloat
    var fill: UIColor = .white
    var stroke: UIColor = UIColor(hex: "#7A025A")
    var strokeWidth: CGFloat = 2

    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.textAlignment = .center
        label.adjustsFontSizeToFitWidth = false
        label.numberOfLines = 1
        label.setContentCompressionResistancePriority(.required, for: .horizontal)
        label.setContentCompressionResistancePriority(.required, for: .vertical)
        return label
    }

    func updateUIView(_ label: UILabel, context: Context) {
        
        if label.attributedText?.string != text || label.font?.pointSize != fontSize {
            let attr = NSMutableAttributedString(string: text)
            let font = UIFont(name: fontName, size: fontSize) ?? .systemFont(ofSize: fontSize, weight: .heavy)

            attr.addAttributes([
                .font: font,
                .foregroundColor: fill,
                .strokeColor: stroke,
                .strokeWidth: -strokeWidth
            ], range: NSRange(location: 0, length: attr.length))

            label.attributedText = attr
        }
    }
}

extension Color {
    init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        if s.count == 3 { s = s.map { "\($0)\($0)" }.joined() }
        var rgb: UInt64 = 0; Scanner(string: s).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

extension UIColor {
    convenience init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        if s.count == 3 { s = s.map { "\($0)\($0)" }.joined() }
        var v: UInt64 = 0; Scanner(string: s).scanHexInt64(&v)
        self.init(red: CGFloat((v>>16)&0xFF)/255,
                  green: CGFloat((v>>8)&0xFF)/255,
                  blue: CGFloat(v&0xFF)/255, alpha: 1)
    }
}

#Preview("GradientProgressBar – 75%") {
    GradientProgressBarView(value: 0.0, height: 53)
        .padding(.horizontal, 24)
        .background(
            Image("loadingBackground")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        )
}
