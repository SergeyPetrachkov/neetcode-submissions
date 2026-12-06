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

class Solution {
    func isSubtree(_ root: TreeNode?, _ subRoot: TreeNode?) -> Bool {
        if root == nil, subRoot == nil {
            return true
        }

        var stack: [TreeNode?] = [root]
        while !stack.isEmpty {
            guard let node = stack.popLast() else {
                continue
            }
            if sameTree(node, subRoot) {
                return true
            }
            if let right = node?.right {
                stack.append(right)
            }
            if let left = node?.left {
                stack.append(left)
            }
        }
        return false
    }

    func sameTree(_ leftRoot: TreeNode?, _ rightRoot: TreeNode?) -> Bool {
        if leftRoot == nil && rightRoot == nil {
            return true
        }
        guard let leftRoot, let rightRoot, leftRoot.val == rightRoot.val else {
            return false
        }
        return sameTree(leftRoot.left, rightRoot.left) && sameTree(leftRoot.right, rightRoot.right)
    }
}
