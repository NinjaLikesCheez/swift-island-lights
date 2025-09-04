class RaceCars: Animation {
	let strip: Strip

	// Circle parameters
	private let circleStart = 30
	private let circleEnd = 202
	private var circleLength: Int { circleEnd - circleStart }
	private let groupSize = 5
	private var redPixelPosition = 0  // Position within the circle (0 to circleLength-1)
	private var bluePixelPosition = 0  // Blue starts at same position but moves twice as fast
	private var greenPixelPosition = 0  // Green with variable speed
	private var greenSpeed = 1
	private var speedCounter = 0

	required init(_ strip: Strip) {
		self.strip = strip
	}

	func run() {
		// Circle parameters
		let circleStart = 30
		let circleEnd = 202
		let circleLength = circleEnd - circleStart
		let groupSize = 5
		var redPixelPosition = 0  // Position within the circle (0 to circleLength-1)
		var bluePixelPosition = 0  // Blue starts at same position but moves twice as fast
		var greenPixelPosition = 0  // Green with variable speed
		var greenSpeed = 1
		var speedCounter = 0

		while true {
			// Turn off LEDs before the circle
			for index in 0..<circleStart {
				strip.setPixel(
					index: index,
					color: Strip.Color(
						red:
							0,
						green:
							0,
						blue:
							0
					))
			}

			// Set circle to dim white (red:1, green:1, blue:1)
			for index in circleStart..<circleEnd {
				strip.setPixel(
					index: index,
					color: Strip.Color(
						red:
							1,
						green:
							1,
						blue:
							1
					))
			}

			// Set the group of 5 red pixels
			for i in 0..<groupSize {
				let pixelInCircle =
					(redPixelPosition
						+ i)
					% circleLength
				let actualPosition =
					circleStart
					+ pixelInCircle
				strip.setPixel(
					index:
						actualPosition,
					color: Strip.Color(
						red:
							255,
						green:
							0,
						blue:
							0
					))
			}

			// Set the group of 5 blue pixels
			for i in 0..<groupSize {
				let pixelInCircle =
					(bluePixelPosition
						+ i)
					% circleLength
				let actualPosition =
					circleStart
					+ pixelInCircle
				strip.setPixel(
					index:
						actualPosition,
					color: Strip.Color(
						red:
							0,
						green:
							0,
						blue:
							255
					))
			}

			// Set the group of 5 green pixels
			for i in 0..<groupSize {
				let pixelInCircle =
					(greenPixelPosition
						+ i)
					% circleLength
				let actualPosition =
					circleStart
					+ pixelInCircle
				strip.setPixel(
					index:
						actualPosition,
					color: Strip.Color(
						red:
							0,
						green:
							255,
						blue:
							0
					))
			}

			strip.refresh()

			// Move red pixel to next position in circle
			redPixelPosition =
				(redPixelPosition + 1)
				% circleLength

			// Move blue pixel twice as fast
			bluePixelPosition =
				(bluePixelPosition + 2)
				% circleLength

			// Move green pixel at variable speed
			greenPixelPosition =
				(greenPixelPosition + greenSpeed)
				% circleLength

			// Change green speed every 50 frames
			speedCounter += 1
			if speedCounter >= 50 {
				speedCounter = 0
				// Cycle through speeds: 0, 1, 2, 3
				greenSpeed = (greenSpeed + 1) % 4
			}

			// Delay for smooth animation
			vTaskDelay(50 / (1000 / UInt32(configTICK_RATE_HZ)))
		}
	}
}
