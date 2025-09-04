struct Strip {
	private let handle: led_strip_handle_t
	public let ledCount: Int

	struct Color {
		static var off = Color(red: 0, green: 0, blue: 0)
		static var random: Color {
			Color(
				red: .random(in: 0...255),
				green: .random(in: 0...255),
				blue: .random(in: 0...255)
			)
		}

		let red: UInt8
		let green: UInt8
		let blue: UInt8
		let brightness: UInt8

		init(red: UInt8, green: UInt8, blue: UInt8, brightness: UInt8 = 100) {
			self.red = red
			self.green = green
			self.blue = blue
			self.brightness = brightness
		}

		var adjusted: Color {
			Color(
				red: UInt8(min(255, Int(red) * Int(brightness) / 100)),
				green: UInt8(min(255, Int(green) * Int(brightness) / 100)),
				blue: UInt8(min(255, Int(blue) * Int(brightness) / 100))
			)
		}
	}

	init(gpioPin: Int, maxLeds: Int, brightness: UInt8 = 100) {
		self.ledCount = maxLeds

		var handle = led_strip_handle_t(bitPattern: 0)
		var stripConfig = led_strip_config_t(
			strip_gpio_num: Int32(gpioPin),
			max_leds: UInt32(maxLeds),
			led_pixel_format: LED_PIXEL_FORMAT_GRB,
			led_model: LED_MODEL_WS2812,
			flags: .init(invert_out: 0)
		)
		var spiConfig = led_strip_spi_config_t(
			clk_src: SPI_CLK_SRC_DEFAULT,
			spi_bus: SPI2_HOST,
			flags: .init(with_dma: 1)
		)
		guard
			led_strip_new_spi_device(
				&stripConfig, &spiConfig, &handle)
				== ESP_OK,
			let handle = handle
		else { fatalError("cannot configure spi device") }

		self.handle = handle
	}

	func setPixel(index: Int, color: Color) {
		let adjusted = color.adjusted

		led_strip_set_pixel(
			handle,
			UInt32(index),
			UInt32(adjusted.red),
			UInt32(adjusted.green),
			UInt32(adjusted.blue)
		)
	}

	func refresh() {
		led_strip_refresh(handle)
	}

	func clear() {
		led_strip_clear(handle)
	}
}
