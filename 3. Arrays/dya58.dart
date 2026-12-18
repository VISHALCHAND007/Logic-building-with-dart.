void main() {
  /*

Question 1 – Longest Alternating Parity Subarray
Easy–Medium

Given an integer array, find the length of the longest contiguous subarray in which even and odd numbers alternate.

Two consecutive elements must always have different parity.

Examples:
[1, 2, 3, 4, 5]
// Output: 5

[1, 2, 4, 5, 6, 7]
// Output: 4
// Subarray: [4, 5, 6, 7]

[2, 4, 6, 8]
// Output: 1

[1, 3, 2, 4, 5]
// Output: 3
// Subarray: [2, 4, 5] : this must be wrong the output is 2 with either [3, 2] , [4, 5]

  */
  // print(findLongestAlternatingParitySubarray(mList: [1, 3, 2, 4, 5]));
  /*

Question 2 – Maximum Subarray Sum After One Deletion
Medium

Given an integer array, find the maximum possible sum of a non-empty contiguous subarray after deleting at most one 
element from that subarray.

The remaining elements retain their original relative order. You may also choose not to delete anything.

Examples:
[1, -2, 0, 3]
// Output: 4
// Select [1, -2, 0, 3]
// Delete -2
// Sum = 1 + 0 + 3 = 4

[1, -2, -2, 3]
// Output: 3
// Select [3] without deletion

[-1, -2, -3]
// Output: -1
// Select [-1] without deletion

[5, -2, 3, 4]
// Output: 12
// Select the entire array and delete -2

  */

  print(findMaxSubarraySumWithOneDeletion(mList: [5, -2, 3, 4]));
  // print(findMaxSubarraySumWithOneDeletion(mList: [5, -2, -10, 6]));
  // print(findMaxSubarraySumWithOneDeletion(mList: [5, -2, 3]));
}

int findLongestAlternatingParitySubarray({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  int maxLength = 1, length = 1;
  bool isPreviousEven = mList.first % 2 == 0;

  for (int i = 1; i < mList.length; i++) {
    final currentElementParity = mList[i] % 2 == 0;

    if (isPreviousEven == !currentElementParity) {
      length++;
      if (length > maxLength) maxLength = length;
      isPreviousEven = currentElementParity;
    } else {
      //if parities match then we reset
      length = 1;
    }
  }

  return maxLength;
}

int findMaxSubarraySumWithOneDeletion({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  int maxSum = mList.first;
  for (int i = 0; i < mList.length; i++) {
    int sum = 0, minElement = mList[i];
    for (int j = i; j < mList.length; j++) {
      final element = mList[j];

      sum += element;
      if (element < minElement) minElement = element;
      final length = j - i + 1;

      if (length > 1) {
        final sumWithDeletion = sum - minElement;
        if (sumWithDeletion > maxSum) maxSum = sumWithDeletion;
      }

      if (maxSum < sum) maxSum = sum;
    }
  }
  return maxSum;
}
