@_cdecl("app_main")
func main() {
	print("Starting detect!")

	// let i2c = I2C(sda_pin: gpio_num_t(5), scl_pin: gpio_num_t(6))
	// i2c.detect()
	// print("reading block")

	// let block = i2c.read(block: 0)
	// print("read block - printing")

	// for i in block {
	// 	print(i)
	// }

	print("Configuring LED strip")

	let count = 202
	let strip = Strip(gpioPin: 0, maxLeds: count)
	strip.clear()

	// Initialize whole strip with white
	for index in 0..<count {
		strip.setPixel(index: index, color: Strip.Color(red: 255, green: 255, blue: 255))
	}
	strip.refresh()

	// Animate three groups of 5 pixels bouncing and colliding
	let groupSize = 5
	var redPosition = count - groupSize
	var redDirection = -1
	var bluePosition = 0
	var blueDirection = 1
	var orangePosition = count / 2 - groupSize / 2
	var orangeDirection = -1

	while true {
		// Clear the strip to white
		for index in 0..<count {
			strip.setPixel(index: index, color: Strip.Color(red: 1, green: 1, blue: 1))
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
		if redPosition + groupSize - 1 >= count - 1 {
			redPosition = count - groupSize
			redDirection = -1
		} else if redPosition <= 0 {
			redPosition = 0
			redDirection = 1
		}

		// Bounce blue group at the ends
		if bluePosition + groupSize - 1 >= count - 1 {
			bluePosition = count - groupSize
			blueDirection = -1
		} else if bluePosition <= 0 {
			bluePosition = 0
			blueDirection = 1
		}

		// Bounce orange group at the ends
		if orangePosition + groupSize - 1 >= count - 1 {
			orangePosition = count - groupSize
			orangeDirection = -1
		} else if orangePosition <= 0 {
			orangePosition = 0
			orangeDirection = 1
		}

		// Draw red group
		for i in 0..<groupSize {
			let pixelIndex = redPosition + i
			if pixelIndex >= 0 && pixelIndex < count {
				strip.setPixel(index: pixelIndex, color: Strip.Color(red: 255, green: 0, blue: 0))
			}
		}

		// Draw blue group
		for i in 0..<groupSize {
			let pixelIndex = bluePosition + i
			if pixelIndex >= 0 && pixelIndex < count {
				strip.setPixel(index: pixelIndex, color: Strip.Color(red: 0, green: 0, blue: 255))
			}
		}

		// Draw orange group
		for i in 0..<groupSize {
			let pixelIndex = orangePosition + i
			if pixelIndex >= 0 && pixelIndex < count {
				strip.setPixel(index: pixelIndex, color: Strip.Color(red: 255, green: 165, blue: 0))
			}
		}

		strip.refresh()

		// 0.05 second delay per pixel move (2x faster than 0.1)
		vTaskDelay(50 / (1000 / UInt32(configTICK_RATE_HZ)))
	}
}
