class ChristmasTree: Animation {
	let strip: Strip

	required init(_ strip: Strip) {
		self.strip = strip
	}

	func run() {
		var colors = (0..<202).map { _ in Strip.Color.rgbRandom }

		while true {
			colors.removeLast()
			colors.insert(.rgbRandom, at: 0)

			for i in 0..<strip.ledCount {
				strip.setPixel(index: i, color: colors[i])
			}

			strip.refresh()
			vTaskDelay(500 / (1000 / UInt32(configTICK_RATE_HZ)))
		}
	}
}

extension Strip.Color {
	static var rgbRandom: Strip.Color {
		[
			Strip.Color.init(red: 255, green: 0, blue: 0),
			Strip.Color.init(red: 0, green: 255, blue: 0),
			Strip.Color.init(red: 0, green: 0, blue: 255),
		].randomElement()!
	}
}
