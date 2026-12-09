class Solution {
    func findDuplicate(_ nums: [Int]) -> Int {

        var slow = 0
        var fast = 0

        while true { //nums = [1,2,3,2,2]
            slow = nums[slow] // 1
            fast = nums[nums[fast]]// nums[1] - > 2

            if slow == fast {
              break
             }
        }

        slow = 0

        while slow != fast {
            slow = nums[slow]
            fast = nums[fast]
        }

        return slow
    }
}
