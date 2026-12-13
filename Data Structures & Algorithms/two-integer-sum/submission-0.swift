class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var seen: [Int: Int] = [:]
        for (index, num) in nums.enumerated() {
            let compliment = target - num
            if let matchedIndex = seen[compliment] {
                return [matchedIndex, index]
            } else {
                seen[num] = index
            }
        }
        return [0, 0]
    }
}
