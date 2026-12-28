
class MyCalendar {

    class TreeNode {
        var left: TreeNode?
        var right: TreeNode?
        var start: Int
        var end: Int

        init(start: Int, end: Int) {
            self.start = start
            self.end = end
        }

        func insert(start: Int, end: Int) -> Bool {
            var currentNode = self
            while true {
                if start >= currentNode.end {
                    if let right = currentNode.right {
                        currentNode = right
                    } else {
                        currentNode.right = TreeNode(start: start, end: end)
                        return true
                    }
                } else if end <= currentNode.start {
                    if let left = currentNode.left {
                        currentNode = left
                    } else {
                        currentNode.left = TreeNode(start: start, end: end)
                        return true
                    }
                } else {
                    return false
                }
            }
        }
    }

    var root: TreeNode?

    init() {
        
    }
    
    func book(_ startTime: Int, _ endTime: Int) -> Bool {
        guard let tree = root else {
            root = TreeNode(start: startTime, end: endTime)
            return true
        }
        return tree.insert(start: startTime, end: endTime)
    }
}

/**
 * Your MyCalendar object will be instantiated and called as such:
 * let obj = MyCalendar()
 * let ret_1: Bool = obj.book(startTime, endTime)
 */