/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public var val: Int
 *     public var next: ListNode?
 *     public init() { self.val = 0; self.next = nil; }
 *     public init(_ val: Int) { self.val = val; self.next = nil; }
 *     public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
 * }
 */
class Solution {
    func pairSum(_ head: ListNode?) -> Int {
        var slow = head
        var fast = head?.next
        var stack = [fast!]
        var maxTwinSum = 0

        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
            stack.append(fast!)
        }

        fast = head

        while let stackedTwin = stack.popLast() {
            maxTwinSum = max(maxTwinSum, stackedTwin.val + fast!.val)
            fast = fast?.next?.next
        }

        return maxTwinSum
    }
}