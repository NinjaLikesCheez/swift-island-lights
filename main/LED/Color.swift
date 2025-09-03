import Foundation

extension Strip.Color {
	// Basic colors
	static var black = Color(red: 0, green: 0, blue: 0)
	static var white = Color(red: 255, green: 255, blue: 255)
	static var red = Color(red: 255, green: 0, blue: 0)
	static var green = Color(red: 0, green: 255, blue: 0)
	static var blue = Color(red: 0, green: 0, blue: 255)
	static var yellow = Color(red: 255, green: 255, blue: 0)
	static var magenta = Color(red: 255, green: 0, blue: 255)
	static var cyan = Color(red: 0, green: 255, blue: 255)

	// Extended colors
	static var orange = Color(red: 255, green: 165, blue: 0)
	static var purple = Color(red: 128, green: 0, blue: 128)
	static var pink = Color(red: 255, green: 192, blue: 203)
	static var brown = Color(red: 165, green: 42, blue: 42)
	static var gray = Color(red: 128, green: 128, blue: 128)
	static var maroon = Color(red: 128, green: 0, blue: 0)
	static var olive = Color(red: 128, green: 128, blue: 0)
	static var navy = Color(red: 0, green: 0, blue: 128)
	static var teal = Color(red: 0, green: 128, blue: 128)
	static var lime = Color(red: 0, green: 255, blue: 0)
	static var aqua = Color(red: 0, green: 255, blue: 255)
	static var fuchsia = Color(red: 255, green: 0, blue: 255)
	static var silver = Color(red: 192, green: 192, blue: 192)

	// Pastel colors
	static var pastelRed = Color(red: 255, green: 179, blue: 186)
	static var pastelOrange = Color(red: 255, green: 209, blue: 220)
	static var pastelYellow = Color(red: 255, green: 255, blue: 186)
	static var pastelGreen = Color(red: 186, green: 255, blue: 201)
	static var pastelBlue = Color(red: 186, green: 225, blue: 255)
	static var pastelPurple = Color(red: 201, green: 186, blue: 255)
	static var pastelPink = Color(red: 255, green: 179, blue: 255)

	// Neon colors
	static var neonRed = Color(red: 255, green: 0, blue: 0)
	static var neonGreen = Color(red: 57, green: 255, blue: 20)
	static var neonBlue = Color(red: 0, green: 255, blue: 255)
	static var neonYellow = Color(red: 255, green: 255, blue: 0)
	static var neonPink = Color(red: 255, green: 0, blue: 255)
	static var neonPurple = Color(red: 128, green: 0, blue: 255)

	// Warm colors
	static var warmRed = Color(red: 255, green: 69, blue: 0)
	static var warmOrange = Color(red: 255, green: 140, blue: 0)
	static var warmYellow = Color(red: 255, green: 215, blue: 0)
	static var warmPink = Color(red: 255, green: 182, blue: 193)

	// Cool colors
	static var coolBlue = Color(red: 0, green: 191, blue: 255)
	static var coolGreen = Color(red: 0, green: 255, blue: 127)
	static var coolPurple = Color(red: 147, green: 112, blue: 219)
	static var coolCyan = Color(red: 0, green: 255, blue: 255)

	// Metallic colors
	static var gold = Color(red: 255, green: 215, blue: 0)
	static var bronze = Color(red: 205, green: 127, blue: 50)
	static var copper = Color(red: 184, green: 115, blue: 51)

	// Utility functions
	static func rgb(red: UInt8, green: UInt8, blue: UInt8) -> Color {
		Color(red: red, green: green, blue: blue)
	}

	static func gray(_ value: UInt8) -> Color {
		Color(red: value, green: value, blue: value)
	}

	static func brightness(_ value: UInt8) -> Color {
		// Convert brightness (0-255) to percentage (0-100)
		let brightnessPercent = UInt8((Double(value) / 255.0) * 100.0)
		return Color(red: 255, green: 255, blue: 255, brightness: brightnessPercent)
	}

	// Additional utility functions
	static func blend(_ color1: Color, _ color2: Color, ratio: Double) -> Color {
		// ratio should be between 0 and 1
		let clampedRatio = max(0, min(1, ratio))

		let red = UInt8(
			Double(color1.red) * (1 - clampedRatio) + Double(color2.red) * clampedRatio)
		let green = UInt8(
			Double(color1.green) * (1 - clampedRatio) + Double(color2.green)
				* clampedRatio)
		let blue = UInt8(
			Double(color1.blue) * (1 - clampedRatio) + Double(color2.blue)
				* clampedRatio)

		return Color(red: red, green: green, blue: blue)
	}

	static func dim(_ color: Color, by factor: Double) -> Color {
		// factor should be between 0 and 1
		let clampedFactor = max(0, min(1, factor))

		let red = UInt8(Double(color.red) * clampedFactor)
		let green = UInt8(Double(color.green) * clampedFactor)
		let blue = UInt8(Double(color.blue) * clampedFactor)

		return Color(red: red, green: green, blue: blue)
	}

	static func complement(_ color: Color) -> Color {
		Color(red: 255 - color.red, green: 255 - color.green, blue: 255 - color.blue)
	}
}
