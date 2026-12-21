class WordDictionary {

    private class Node {
        var children: [Character: Node] = [:]
        var isWordEnding: Bool = false
    }

    private let root: Node = Node()

    func addWord(_ word: String) {
        var current: Node = root
        for char in word {
            if let existing = current.children[char] {
                current = existing
            } else {
                let newNode = Node()
                current.children[char] = newNode
                current = newNode
            }
        }
        current.isWordEnding = true
    }

    func search(_ word: String) -> Bool {
        let characters = Array(word)

        func dfs(_ charOffset: Int, _ node: Node) -> Bool {
            var current = node

            for offset in charOffset..<characters.count {
                if characters[offset] == "." {
                    for child in current.children.values {
                        if dfs(offset + 1, child) {
                            return true
                        }
                    }
                    return false
                } else {
                    guard let existingChild = current.children[characters[offset]] else {
                        return false   
                    }
                    current = existingChild
                }
            }
            return current.isWordEnding
        }
        return dfs(0, root)
    }
}
