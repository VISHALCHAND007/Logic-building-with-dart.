void main() {
  /*

Question 1: Count Subarrays with Sum Equal to K
Easy–Medium
Given an integer array (which may contain positive numbers, negative numbers, and zeros) and an integer K, count the number
of contiguous subarrays whose sum is exactly equal to K.

Examples:
[1, 1, 1], K = 2       → 2

[1, 2, 3], K = 3       → 2

[1, -1, 0], K = 0      → 3

[3, 4, -7, 1, 3, 3, 1], K = 7 → 4

[], K = 5              → 0

  */
  // print(countSubarraysWithSum(mList: [3, 4, -7, 1, 3, 3, 1], k: 7));

  /*

Question 2: Maximum Sum of a Subarray with at Most K Distinct Elements
Medium
Given an integer array and an integer K, find the maximum sum of a non-empty contiguous subarray containing at most K 
distinct elements.

The array may contain negative numbers and zeros.

Return 0 if the array is empty or K <= 0.

Examples:
[1, 2, 1, 2, 3], K = 2  → 6
[1, 2, 3, 4, 5], K = 2  → 9
[-1, -2, -3], K = 2     → -1
[5, -2, 3, 4], K = 2    → 7
[1, 1, 1], K = 1        → 3
[], K = 2               → 0

  */
  // print(findMaxSumSubarrayWithKDistinct(mList: [], k: 2));
  print(findMaxSumSubarrayWithKDistinct(
  mList: [-1, -2, -3],
  k: 2,
));
}

/*
Rules:
- Subarrays must be contiguous.
- Count distinct values, not occurrences.
- The subarray must be non-empty.
- Negative values are allowed.
*/

int countSubarraysWithSum({required List<int> mList, required int k}) {
  if (mList.isEmpty) return 0;

  int counter = 0;

  for (int i = 0; i < mList.length; i++) {
    int sum = 0;
    for (int j = i; j < mList.length; j++) {
      sum += mList[j];
      if (sum == k) {
        counter++;
      }
    }
  }

  return counter;
}

int findMaxSumSubarrayWithKDistinct({
  required List<int> mList,
  required int k,
}) {
  if (mList.isEmpty || k <= 0) return 0;
  int maxSum = mList.first;

  for (int i = 0; i < mList.length; i++) {
    int sum = 0;
    final Set<int> uniqueElements = {};
    for (int j = i; j < mList.length; j++) {
      final value = mList[j];
      if (uniqueElements.length < k) uniqueElements.add(value);
      if (uniqueElements.contains(value)) {
        sum += value;
      } else {
        break;
      }

      //check
      if (maxSum < sum) maxSum = sum;
    }
  }

  return maxSum;
}
