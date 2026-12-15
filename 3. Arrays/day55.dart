import '../2. Loops & Number Logic/day31.dart';

void main() {
  /*

Q1. Longest Subarray with Sum Divisible by K
Easy–Medium

Given an integer array mList and an integer k, find the length of the longest contiguous subarray whose sum is divisible by k.

Return 0 if no such subarray exists.

Examples:
[2, 7, 6, 1, 4, 5], k = 3
// Output: 4
// Subarray [7, 6, 1, 4] has sum 18.

[1, 2, 3], k = 5
// Output: 2
// Subarray [2, 3] has sum 5.

[1, 1, 1], k = 7
// Output: 0

  */

  // print(findLongestSubarrayWithSumDivisibleByK(mList: [1, 1, 1], k: 7));
  /*

Q2. Minimum Swaps to Group Elements Together
Easy–Medium

Given an integer array mList and an integer k, find the minimum number of swaps required to bring all elements less than or 
equal to k together in a contiguous group.

You can swap any two elements in the array.

Examples:
[2, 1, 5, 6, 3], k = 3
// Output: 1

[2, 7, 9, 5, 8, 7, 4], k = 5
// Output: 2

[1, 2, 3, 4], k = 4
// Output: 0

  */
  print(findMinSwapsToGroupElements(mList: [1, 2, 3, 4], k: 4));
}

int findLongestSubarrayWithSumDivisibleByK({
  required List<int> mList,
  required int k,
}) {
  if (mList.isEmpty || k <= 0) return 0;
  int maxLength = 0;

  for (int i = 0; i < mList.length; i++) {
    int sum = 0;
    for (int j = i; j < mList.length; j++) {
      sum += mList[j];

      if (sum % k == 0) {
        final length = j - i + 1;
        if (maxLength < length) maxLength = length;
      }
    }
  }

  return maxLength;
}

int findMinSwapsToGroupElements({required List<int> mList, required int k}) {
  if (mList.isEmpty || k <= 0) return 0;

  int goodElements = 0, swap = maxInt64;
  for (int i = 0; i < mList.length; i++) {
    if (mList[i] <= k) {
      ///searching for the good elements count
      goodElements++;
    }
  }
  
  if(goodElements == 0) return 0;

  int ind = 0;
  while (ind + goodElements <= mList.length) {
    int swapReq = 0;
    for (int i = ind; i < ind + goodElements; i++) {
      final element = mList[i];
      if (element > k) {
        swapReq++;
      }
    }

    if (swapReq < swap) swap = swapReq;
    ind++;
  }

  return swap;
}
