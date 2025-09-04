class BouncerCars: Animation {
	let strip: Strip

	// Animate three groups of 5 pixels bouncing and colliding
	private let groupSize = 5
	private var redPosition: Int
	private var redDirection = -1
	private var bluePosition = 0
	private var blueDirection = 1
	private var orangePosition: Int
	private var orangeDirection = -1

	required init(_ strip: Strip) {
		self.strip = strip
		self.redPosition = strip.ledCount - groupSize
		self.orangePosition = strip.ledCount / 2 - groupSize / 2

		// Initialize whole strip with white
		for index in 0..<strip.ledCount {
			strip.setPixel(
				index: index, color: Strip.Color(red: 255, green: 255, blue: 255))
		}
		strip.refresh()
	}

	func run() {
		while true {
			// Clear the strip to white
			for index in 0..<strip.ledCount {
				strip.setPixel(
					index: index, color: Strip.Color(red: 1, green: 1, blue: 1))
			}

			// Check for collisions
			let redStart = redPosition
			let redEnd = redPosition + groupSize - 1
			let blueStart = bluePosition
			let blueEnd = bluePosition + groupSize - 1
			let orangeStart = orangePosition
			let orangeEnd = orangePosition + groupSize - 1

			// Red-Blue collision (they move towards each other)
			if redStart <= blueEnd && redEnd >= blueStart {
				if redDirection == -1 && blueDirection == 1 {
					redDirection = 1
					blueDirection = -1
				}
			}

			// Orange-Blue collision
			if orangeStart <= blueEnd && orangeEnd >= blueStart {
				if orangeDirection == -1 && blueDirection == 1 {
					orangeDirection = 1
					blueDirection = -1
				} else if orangeDirection == 1 && blueDirection == -1 {
					orangeDirection = -1
					blueDirection = 1
				} else if orangeDirection == -1 && blueDirection == -1 {
					orangeDirection = 1
				} else if orangeDirection == 1 && blueDirection == 1 {
					orangeDirection = -1
				}
			}

			// Orange-Red collision
			if orangeStart <= redEnd && orangeEnd >= redStart {
				if orangeDirection == 1 && redDirection == -1 {
					orangeDirection = -1
					redDirection = 1
				} else if orangeDirection == -1 && redDirection == 1 {
					orangeDirection = 1
					redDirection = -1
				} else if orangeDirection == 1 && redDirection == 1 {
					orangeDirection = -1
				} else if orangeDirection == -1 && redDirection == -1 {
					orangeDirection = 1
				}
			}

			// Update positions
			redPosition += redDirection
			bluePosition += blueDirection
			orangePosition += orangeDirection

			// Bounce red group at the ends
			if redPosition + groupSize - 1 >= strip.ledCount - 1 {
				redPosition = strip.ledCount - groupSize
				redDirection = -1
			} else if redPosition <= 0 {
				redPosition = 0
				redDirection = 1
			}

			// Bounce blue group at the ends
			if bluePosition + groupSize - 1 >= strip.ledCount - 1 {
				bluePosition = strip.ledCount - groupSize
				blueDirection = -1
			} else if bluePosition <= 0 {
				bluePosition = 0
				blueDirection = 1
			}

			// Bounce orange group at the ends
			if orangePosition + groupSize - 1 >= strip.ledCount - 1 {
				orangePosition = strip.ledCount - groupSize
				orangeDirection = -1
			} else if orangePosition <= 0 {
				orangePosition = 0
				orangeDirection = 1
			}

			// Draw red group
			for i in 0..<groupSize {
				let pixelIndex = redPosition + i
				if pixelIndex >= 0 && pixelIndex < strip.ledCount {
					strip.setPixel(
						index: pixelIndex,
						color: Strip.Color(red: 255, green: 0, blue: 0))
				}
			}

			// Draw blue group
			for i in 0..<groupSize {
				let pixelIndex = bluePosition + i
				if pixelIndex >= 0 && pixelIndex < strip.ledCount {
					strip.setPixel(
						index: pixelIndex,
						color: Strip.Color(red: 0, green: 0, blue: 255))
				}
			}

			// Draw orange group
			for i in 0..<groupSize {
				let pixelIndex = orangePosition + i
				if pixelIndex >= 0 && pixelIndex < strip.ledCount {
					strip.setPixel(
						index: pixelIndex,
						color: Strip.Color(red: 255, green: 165, blue: 0))
				}
			}

			strip.refresh()

			// 0.05 second delay per pixel move (2x faster than 0.1)
			vTaskDelay(50 / (1000 / UInt32(configTICK_RATE_HZ)))
		}
	}
}
