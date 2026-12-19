void main() {
  /*

Question 1 – Count Triplets With a Given Sum
Easy–Medium
Given an integer array and a target value, count the number of triplets whose sum equals the target.

A triplet must contain three elements at distinct indices i, j, and k, where:
\[
i < j < k
\]

Each combination of indices counts separately, even if some values are duplicates.

Examples:
[1, 2, 3, 4, 5], target = 9
// Output: 2
// Triplets: (1, 3, 5), (2, 3, 4)

[0, 0, 0, 0], target = 0
// Output: 4

[1, 2, 3], target = 10
// Output: 0

*/
  print(countTripletsWithGivenSum(mList: [1, 2, 3, 4, 5], target: 9));
  print(countTripletsWithGivenSum(mList: [0, 0, 0, 0], target: 0));
  print(countTripletsWithGivenSum(mList: [1, 2, 3], target: 10));
  /*

Question 2 – Count Subarrays With Exactly K Odd Numbers
Easy–Medium
Given an integer array and an integer K, count the number of contiguous subarrays containing exactly K odd numbers.

A subarray must contain consecutive elements.

Examples:
[1, 2, 3, 4], K = 2
// Output: 3
// [1, 2, 3]
// [1, 2, 3, 4]
// [2, 3, 4] : where are the two odd numbers here? output is 2 not three

[2, 4, 6], K = 0
// Output: 6

[1, 3, 5], K = 2
// Output: 2

  */
  // print(countSubarraysWithExactlyKOddNumbers(mList: [1, 3, 5], k: 2));
}

int countTripletsWithGivenSum({required List<int> mList, required int target}) {
  if (mList.length < 3)
    return 0; //as we need 3 different indexes i < j < k; so min 3 are required here

  int tripletCounter = 0;

  for (int i = 0; i < mList.length; i++) {
    final elementAtI = mList[i];
    final Map<int, int> seen = {};
    for (int j = i + 1; j < mList.length; j++) {
      final elementAtJ = mList[j];
      final requiredElement =
          target - elementAtI - elementAtJ; // the third element required.

      if (seen.containsKey(requiredElement)) {
        tripletCounter += seen[requiredElement]!;
      }

      seen[mList[j]] = (seen[mList[j]] ?? 0) + 1;
    }
  }
  return tripletCounter;
}

int countSubarraysWithExactlyKOddNumbers({
  required List<int> mList,
  required int k,
}) {
  if (mList.isEmpty || k < 0) return 0;

  int subArrCount = 0;

  for (int i = 0; i < mList.length; i++) {
    int oddCounter = 0;
    for (int j = i; j < mList.length; j++) {
      final element = mList[j];
      if (element % 2 != 0) oddCounter++;

      if (oddCounter == k) {
        subArrCount++;
      }
    }
  }
  return subArrCount;
}
