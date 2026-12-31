actor Counter {
    private(set) var value = 0
    func add() async { value += 1 }
}

@MainActor
func run() async throws(MyError) {
    let c = Counter()
    await c.add()
}

enum MyError: Error { case a }
