@_cdecl("app_main")
func main() {
	print("Configuring LED strip")

	let count = 202
	let strip = Strip(gpioPin: 0, maxLeds: count)
	strip.clear()

	print("Running Race Cars")

	let raceCars = RaceCars(strip)

	raceCars.run()
}
