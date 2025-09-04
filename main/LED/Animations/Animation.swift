protocol Animation {
	var strip: Strip { get }

	init(_ strip: Strip)

	func run()
}

enum Animations: CaseIterable {
	case raceCars
	case bouncerCars
	case christmasTree

	static var random: Animations {
		Self.allCases.randomElement()!
	}

	var name: String {
		switch self {
		case .raceCars:
			return "Race Cars"
		case .bouncerCars:
			return "Bouncer Cars"
		case .christmasTree:
			return "Christmas Tree"
		}
	}
}
