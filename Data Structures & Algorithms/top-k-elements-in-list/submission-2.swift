class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var freqDict: [Int: Int] = [:]
        for num in nums {
            freqDict[num, default: 0] += 1
        }

        let sorted = freqDict.sorted{ $0.value > $1.value }.map{ $0.key }
        let topK = Array(sorted.prefix(k))
        return topK
    }
}
