// let I2C_MASTER_SCL_IO = Int32(6)
// let I2C_MASTER_SDA_IO = Int32(5)
// let I2C_MASTER_NUM = I2C_NUM_0
// let I2C_MASTER_FREQ_HZ = Int32(100000)
let I2C_MASTER_TIMEOUT_MS = Int32(1000)
let I2C_SLAVE_ADDRESS = Int32(0x55)

struct I2C {
	static let i2c_gpio_sda = gpio_num_t(6)
	static let i2c_gpio_scl = gpio_num_t(5)
	static let i2c_port = I2C_NUM_0
	static let i2c_frequency = UInt32(100000)

	private(set) var master_bus_handle: i2c_master_bus_handle_t!
	private(set) var master_dev_handle: i2c_master_dev_handle_t!

	init(sda_pin: gpio_num_t, scl_pin: gpio_num_t, port: i2c_port_num_t = i2c_port_num_t(0)) {
		var bus_config = i2c_master_bus_config_t()
		bus_config.i2c_port = port
		bus_config.sda_io_num = sda_pin
		bus_config.scl_io_num = scl_pin
		bus_config.clk_source = I2C_CLK_SRC_DEFAULT
		bus_config.glitch_ignore_cnt = 7
		bus_config.flags = .init(enable_internal_pullup: 1, allow_pd: 1)

		esp_error_check(i2c_new_master_bus(&bus_config, &master_bus_handle))
		esp_error_check(i2c_master_probe(master_bus_handle, 0x55, -1))

		var device_config = i2c_device_config_t()
		device_config.dev_addr_length = I2C_ADDR_BIT_LEN_7
		device_config.device_address = 0x55
		device_config.scl_speed_hz = 100000

		esp_error_check(
			i2c_master_bus_add_device(
				master_bus_handle, &device_config, &master_dev_handle))
	}

	func detect() {
		print("     0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f\r\n", terminator: "")

		var address: UInt16
		var i = 0
		while i < 128 {
			var j = 0
			while j < 16 {
				address = UInt16(j) + UInt16(i)
				let ret = i2c_master_probe(
					master_bus_handle, address, I2C_MASTER_TIMEOUT_MS)

				if ret == ESP_OK {
					// print(hex(address), terminator: "")
					print("\(address) ", terminator: "")
				} else if ret == ESP_ERR_TIMEOUT {
					print("UU ", terminator: "")
				} else {
					print("-- ", terminator: "")
				}

				j += 1
			}
			print("\r\n", terminator: "")
			i += 16
		}
	}

	func write(_ data: [UInt8], to address: UInt16) {

	}

	func read(block: UInt8) -> [UInt8] {
		var data = [UInt8](repeating: 0, count: 16)

		/* NXP specification states a read operation works like this: (0: represents master, 1: represents NXP chip)
		 * 0: START, 7 bit SA and `0` (write)
		 * 1: ACK
		 * 0: MEMA - address of memory block to read
		 * 1: ACK - if memory block address is correct
		 * 0: STOP
		 * 0: START, 7 bit SA and `1` (read)
		 * 1: ACK, D0
		 * 0: ACK
		 * 1: D1
		 * 0: ACK
		 * 1: D2...
		 * 0: ACK, STOP
		*/

		// NOTE: we don't use i2c_master_transmit_receive()
		// here as that _doesn't_ send a STOP in between the write & read command...
		// So, first - write the memory block address
		var blockData = [block]
		esp_error_check(
			i2c_master_transmit(master_dev_handle, &blockData, blockData.count, -1))

		// Then, read the data
		esp_error_check(i2c_master_receive(master_dev_handle, &data, 16, -1))

		for byte in data {
			print(byte, terminator: " ")
		}

		print("\ndata read: \(data.count)")

		return data
	}
}

// TODO: this doesn't work cause... Swift Embedded needs to link I guess libUnicode? Something to investigate
// private func hex<T: BinaryInteger>(_ input: T) -> String {
// 	let hexDigits = "0123456789ABCDEF"
// 	var number = input
// 	var hexString = ""

// 	repeat {
// 		let remainder = number % 16
// 		let index = hexDigits.index(hexDigits.startIndex, offsetBy: Int(remainder))
// 		hexString.insert(hexDigits[index], at: hexString.startIndex)
// 		number /= 16
// 	} while number > 0

// 	return hexString.isEmpty ? "0" : hexString
// }
