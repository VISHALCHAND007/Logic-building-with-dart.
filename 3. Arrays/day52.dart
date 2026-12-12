void main() {
  /*

Question 1: Find the Subarray with the Given XOR
Easy–Medium
Given an integer array and a target value K, count the number of contiguous subarrays whose XOR is equal to K.

Examples:
[4, 2, 2, 6, 4], K = 6  → 4

[5, 6, 7, 8, 9], K = 5  → 2

[1, 2, 3], K = 7       → 1

[1, 2, 3], K = 4       → 0

[], K = 5              → 0

  */
  // print(countSubarraysWithXor(mList: [], k: 8));

  /*

Question 2: Find the Longest Subarray with at Most K Distinct Elements
Medium
Given an integer array and an integer K, find the length of the longest contiguous subarray containing at most K
distinct elements.

Examples:
[1, 2, 1, 2, 3], K = 2  → 4

[1, 2, 3, 4, 5], K = 3  → 3

[1, 1, 1, 1], K = 1     → 4

[1, 2, 3], K = 0        → 0

[], K = 2               → 0

Rules:
- The subarray must be contiguous.
- Count distinct values, not total occurrences.
- Return 0 if K <= 0 or the array is empty.

  */
  print(findLongestSubarrayWithKDistinct(mList: [], k: 4));
}

int countSubarraysWithXor({required List<int> mList, required int k}) {
  if (mList.isEmpty) return 0;
  int subArrayCount = 0;

  for (int i = 0; i < mList.length; i++) {
    int resultXOR = 0;
    for (int j = i; j < mList.length; j++) {
      final element = mList[j];
      resultXOR ^= element;
      if (resultXOR == k) {
        subArrayCount++;
      }
    }
  }

  return subArrayCount;
}

int findLongestSubarrayWithKDistinct({
  required List<int> mList,
  required int k,
}) {
  if (mList.isEmpty || k <= 0) return 0;
  int maxLength = 0;

  for (int i = 0; i < mList.length; i++) {
    final Set<int> uniqueElements = {};
    int length = 0;
    for (int j = i; j < mList.length; j++) {
      final element = mList[j];
      uniqueElements.add(element);
      if (uniqueElements.length > k)
        break;
      else
        length++;
      if (length > maxLength) maxLength = length;
    }
  }
  return maxLength;
}
