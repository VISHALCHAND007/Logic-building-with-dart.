import 'dart:math';

void main() {
  /*

Question 1: Find the longest subarray with equal number of 0s and 1s
Given a binary array containing only 0 and 1, find the length of the longest contiguous subarray containing an equal 
number of 0s and 1s.

Examples:
- [0, 1] → 2
- [0, 1, 0] → 2
- [0, 0, 1, 0, 1, 1, 0] → 6
- [1, 1, 1, 1] → 0
- [0, 0, 0, 0, 1, 1] → 4
- [ ] → 0

  */
  // print(findEqualZeroAndOnes(mList: []));

  /*

Question 2: Find the maximum circular subarray sum
Given an integer array, find the maximum sum of a non-empty contiguous subarray. The array is circular, meaning 
the subarray may wrap around from the end to the beginning.

Examples:
- [5, -3, 5] → 10 (subarray [5, 5], wrapping around)
- [1, -2, 3, -2] → 3
- [3, -1, 2, -1] → 4
- [-3, -2, -3] → -2
- [8, -1, 3, 4] → 15
- [5] → 5
For both questions, handle empty arrays and test edge cases.

  */
  print(findContiguousSubArrSum(mList: [8, -1, 3, 4]));
}

int findEqualZeroAndOnes({required List<int> mList}) {
  ///empty check is not required here as for [] it will directly return 0 and not go into the for loop
  int maxLength = 0, maxCounter = 0;

  for (int i = 0; i < mList.length; i++) {
    int zeroCounter = 0;
    int oneCounter = 0;
    for (int j = i; j < mList.length; j++) {
      if (mList[j] == 0) zeroCounter++;
      if (mList[j] == 1) oneCounter++;

      int l = zeroCounter + oneCounter; // length of subarray
      if ((zeroCounter == oneCounter) &&
          maxCounter < zeroCounter &&
          maxLength < l) {
        maxLength = l;
        maxCounter =
            zeroCounter; // can be zero or one counter as they are same here
      }
    }
  }
  return maxLength;
}

int findContiguousSubArrSum({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  int maxSum = mList.first;
  final n = mList.length;

  for (int i = 0; i < n; i++) {
    int sum = 0;
    for (int j = 0; j < n; j++) {
      final index = (i + j) % n;
      sum += mList[index];

      if (sum > maxSum) maxSum = sum;
    }
  }
  return maxSum;
}
