class PrefixTree {

    private class Node {
        var isWordEnding: Bool = false
        var children: [Character: Node] = [:]

        init() {

        }
    }

    private var root: Node = Node()

    func insert(_ word: String) {
        var current: Node = root
        for char in word {
            if let existingNode = current.children[char] {
                current = existingNode
            } else {
                let newNode = Node()
                current.children[char] = newNode
                current = newNode
            }            
        }
        current.isWordEnding = true
    }

    func search(_ word: String) -> Bool {
        var current = root
        for char in word {
            guard let existingNode = current.children[char] else {
                return false
            }
            current = existingNode
        }
        return current.isWordEnding
    }

    func startsWith(_ prefix: String) -> Bool {
        var current = root
        for char in prefix {
            guard let existingNode = current.children[char] else {
                return false
            }
            current = existingNode
        }
        return true
    }
}
