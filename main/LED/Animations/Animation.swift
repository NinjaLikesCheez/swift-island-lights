protocol Animation {
	var strip: Strip { get }

	init(_ strip: Strip)

	func run()
}
