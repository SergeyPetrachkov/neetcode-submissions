/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */
class BSTIterator {

    private var stack: [TreeNode] = []

    init(_ root: TreeNode?) {
        guard let root else {
            return
        }
        stack.append(root)
        pushLeftPath(root)
    }

    func next() -> Int {
        guard hasNext() else {
            return -1
        }
        let topNode = stack.removeLast()
        if let right = topNode.right {
            stack.append(right)
            pushLeftPath(right)
        }
        return topNode.val
    }

    func hasNext() -> Bool {
        !stack.isEmpty
    }

    private func pushLeftPath(_ node: TreeNode) {
        var current = node
        while let left = current.left {
            stack.append(left)
            current = left
        }

    }
}

/**
 * Your BSTIterator object will be instantiated and called as such:
 * let obj = BSTIterator(root)
 * let ret_1: Int = obj.next()
 * let ret_2: Bool = obj.hasNext()
 */
