/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func detectCycle(_ head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head

        while fast != nil, fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next

            if slow === fast {
                break
            }
        }

        if fast == nil || fast?.next == nil {
            return nil
        }

        var secondSlow = head

        while secondSlow !== slow {
            slow = slow?.next
            secondSlow = secondSlow?.next
        }

        return secondSlow
    }
}
