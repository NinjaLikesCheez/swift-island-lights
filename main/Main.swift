@_cdecl("app_main")
func main() {
	print("Configuring LED strip")

	let count = 202
	let strip = Strip(gpioPin: 0, maxLeds: count)
	strip.clear()

	let randomAnimation = Animations.random

	print("Running \(randomAnimation.name)")

	switch randomAnimation {
	case .raceCars:
		let animation = RaceCars(strip)
		animation.run()
	case .bouncerCars:
		let animation = BouncerCars(strip)
		animation.run()
	case .christmasTree:
		let animation = ChristmasTree(strip)
		animation.run()
	}
}
