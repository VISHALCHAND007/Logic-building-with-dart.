import '../2. Loops & Number Logic/day31.dart';

void main() {
  /*

Question 1: Find the minimum length subarray with a given sum
Given an array of positive integers and a target sum K, find the length of the shortest contiguous subarray whose sum is 
greater than or equal to K.

Return 0 if no such subarray exists.

Examples:
- [2, 3, 1, 2, 4, 3], K = 7 → 2 ([4, 3])
- [1, 4, 4], K = 4 → 1
- [1, 1, 1, 1, 1, 1], K = 11 → 0
- [5, 1, 3, 5, 10, 7, 4, 9, 2, 8], K = 15 → 2 ([7, 4, 9] is length 3; shortest is [10, 7], length 2)
- [], K = 5 → 0

  */
  // print(findMinLenghtOfSubArr(mList: [], k: 5));

  /*

Question 2: Find the maximum product subarray
Given an integer array, find the maximum product of any contiguous subarray.

Examples:
- [2, 3, -2, 4] → 6
- [-2, 0, -1] → 0
- [-2, 3, -4] → 24
- [-1, -2, -3, 0] → 6
- [5] → 5
For both questions, consider empty arrays and edge cases while testing.

  */
  print(findMaxProduct(mList: [-2]));
}

int findMinLenghtOfSubArr({required List<int> mList, required int k}) {
  if (k == 0 || mList.isEmpty) return 0;
  int counter = maxInt64;

  for (int i = 0; i < mList.length; i++) {
    int subArraySum = 0, internalCounter = 0;
    for (int j = i; j < mList.length; j++) {
      subArraySum += mList[j];
      internalCounter++;
      if (subArraySum >= k) {
        if (internalCounter < counter) {
          counter = internalCounter;
        }
        break;
      }
    }
  }
  return counter == maxInt64 ? 0 : counter;
}

int findMaxProduct({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  int product = mList[0];

  for (int i = 0; i < mList.length; i++) {
    int prod = 1;
    for (int j = i; j < mList.length; j++) {
      prod *= mList[j];
      if (prod > product) product = prod;
    }
  }
  return product;
}
