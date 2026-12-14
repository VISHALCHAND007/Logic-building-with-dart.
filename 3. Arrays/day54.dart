void main() {
  /*

Question 1: Find the Longest Subarray with Equal Number of 0s and 1s
Easy–Medium
Given a binary array containing only 0 and 1, find the length of the longest contiguous subarray containing an equal 
number of zeros and ones.

Examples:
[0, 1]                 → 2

[0, 1, 0]              → 2

[0, 0, 1, 0, 1, 1]     → 6

[1, 1, 1]              → 0

[]                     → 0

  */
  // print(findLongestEqualZeroOneSubarray(mList: [1, 1, 0]));

  /*

Question 2: Find the Maximum Product of a Subarray of Size K
Medium
Given an integer array and a positive integer K, find the maximum product of any contiguous subarray of exactly K elements.

Examples:
[1, 2, 3, 4, 5], K = 2  → 20

[1, -2, -3, 4], K = 2   → 6

[-1, -2, -3, -4], K = 2 → 12

[2, 3, 0, 4, 5], K = 2  → 20

[1, 2, 3], K = 4        → 0

[], K = 2               → 0

  */
  print(findMaxProductSubarrayOfSizeK(mList:  [-10, 2, 3], k: 3));
}

int findLongestEqualZeroOneSubarray({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  int maxLength = 0;

  for (int i = 0; i < mList.length; i++) {
    int zeroCount = 0, oneCount = 0;

    for (int j = i; j < mList.length; j++) {
      final value = mList[j];
      if (value == 0) zeroCount++;
      if (value == 1) oneCount++;

      if (zeroCount == oneCount) {
        final length = zeroCount + oneCount;
        if (length > maxLength) maxLength = length;
      }
    }
  }

  return maxLength;
}

int findMaxProductSubarrayOfSizeK({required List<int> mList, required int k}) {
  if (mList.isEmpty || k <= 0 || k > mList.length) return 0;

  int maxProduct = initMaxProd(mList: mList, k: k);
  for (int i = 0; i < mList.length; i++) {
    int product = 1, size = 0;
    for (int j = i; j < mList.length; j++) {
      product *= mList[j];
      size++;
      if (product > maxProduct && size == k) maxProduct = product;
      if (size > k) break;
    }
  }

  return maxProduct;
}

int initMaxProd({required List<int> mList, required int k}) {
  int prod =1;
  for(int i = 0; i < k; i++) {
    prod *= mList[i];
  }
  return prod;
}
