class Solution {
    func findClosestElements(_ arr: [Int], _ k: Int, _ x: Int) -> [Int] {
        var left = 0
        var right = arr.count - 1

        var result = [Int]()

        while right - left + 1 > k { 
            let rightDistance = abs(arr[right] - x)
            let leftDistance = abs(arr[left] - x)
            
            if leftDistance > rightDistance {
                left += 1
            } else {
                right -= 1
            }
        }

        return Array(arr[left...right])
    }
}