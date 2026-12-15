class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var groups: [String: [String]] = [:]
        for str in strs {
            let sortedStr = String(str.sorted())
            groups[sortedStr, default: []].append(str)
        }

        return Array(groups.values)
    }
}
