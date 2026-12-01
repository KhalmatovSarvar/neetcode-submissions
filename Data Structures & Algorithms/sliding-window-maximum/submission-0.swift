
class Solution {
    func maxSlidingWindow(_ nums: [Int], _ k: Int) -> [Int] {
        guard !nums.isEmpty, k > 0, k <= nums.count else { return [] }

        var left = 0
        var right = 0

        var deque = [Int]()
        var result = [Int]()

        while right < nums.count {

            let current = nums[right]

            while !deque.isEmpty && nums[deque.last!] <= current {
                deque.removeLast()
            }

            deque.append(right)

            while !deque.isEmpty && deque.first! < left {
                deque.removeFirst()
            }

            if right - left + 1 == k {
                result.append(nums[deque.first!])
                left += 1
            }

            right += 1
        }

        return result
    }
}
