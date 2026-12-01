
class Solution {
    func minWindow(_ s: String, _ t: String) -> String {
        guard !t.isEmpty, t.count <= s.count else { return "" }

        let s = Array(s)
        let t = Array(t)

        var dict = [Character: Int]()
        var charCount = [Character: Int]()

        for char in t { // s = "ABELCOBANC", t = "ABC"
            dict[char, default: 0] += 1
        }  //A:1, B:1, C:1

        let required = dict.count // 3 -> ABC distinct keys
        var formed = 0 // 

        var left = 0
        var right = 0

        var minLength = Int.max
        var minStart = 0 // index

        while right < s.count { // s = "ABELCOBANC"
        //t = "ABC"
            let current = s[right] //B

            charCount[current, default: 0] += 1
            // A:1
            //B:1
            //E:1
            //L:1
            //C:0

            if let requiredCount = dict[current], // A:1
               charCount[current] == requiredCount {
                formed += 1 // 3
            }

            while formed == required {// COBA
                let currentLength = right - left + 1 // 4

                if currentLength < minLength {
                    minLength = currentLength // 4
                    minStart = left // 4
                }

                let leftChar = s[left] // C
                charCount[leftChar, default: 0] -= 1

                if let requiredCount = dict[leftChar], // 1
                   charCount[leftChar]! < requiredCount {
                    formed -= 1 // 2
                }

                left += 1 // 5
            }

            right += 1
        }

        guard minLength != Int.max else { return "" }

        return String(s[minStart..<minStart + minLength])
        //[3..<7]
    }
}
