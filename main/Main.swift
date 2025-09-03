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

	let count = 8
	let strip = Strip(gpioPin: 0, maxLeds: count)
	strip.clear()

	var colors: [Strip.Color] = .init(repeating: .random, count: count)

	while true {
		colors.removeLast()
		colors.insert(.random, at: 0)

		for index in 0..<count {
			strip.setPixel(index: index, color: colors[index])
		}

		strip.refresh()

		vTaskDelay(500 / (1000 / UInt32(configTICK_RATE_HZ)))
	}
}
