import '../2. Loops & Number Logic/day31.dart';

void main() {
  /*

Question 1
Find the minimum size subarray sum

Given an array of positive integers and a target value K, find the minimum length of a contiguous subarray whose sum 
is greater than or equal to K.

Return 0 if no such subarray exists.

Examples:
[2, 3, 1, 2, 4, 3], K = 7  → 2
[1, 4, 4], K = 4           → 1
[1, 1, 1, 1, 1], K = 11    → 0
[5, 1, 3, 5, 10, 7, 4, 9, 2, 8], K = 15 → 2


Requirements:
- All array elements are positive integers.
- The subarray must be contiguous.
- Return 0 if no valid subarray exists.

  */

  // print(findMinSubArrLenght(mList: [1, 2, 3, 10], k: 10));

  /*

  Question 2: Move all zeros to the end of an array

Given an integer array, move all zeros to the end while maintaining the relative order of non-zero elements.

Examples:
[0, 1, 0, 3, 12]       → [1, 3, 12, 0, 0]

[0, 0, 1]              → [1, 0, 0]

[1, 2, 3]              → [1, 2, 3]

[0, 0, 0]              → [0, 0, 0]

[4, 0, -1, 0, 5]       → [4, -1, 5, 0, 0]


Requirements:
- Maintain the relative order of non-zero elements.
- Try to solve it in-place (without creating another array).
- Return the modified array.

  */

  print(moveZeroesToEnd(mList: [0,1, 2, 3]));
}

int findMinSubArrLenght({required List<int> mList, required int k}) {
  if (mList.isEmpty) return 0;

  int minLenght = maxInt64;
  int l = 0, r = 0;
  int sum = 0;
  while (l < mList.length) {
    //window traversal
    if (sum < k && r < mList.length) {
      sum += mList[r];
      r++;
    } else if (sum >= k && l < mList.length) {
      sum -= mList[l];
      l++;
    } else {
      break;
    }

    if (sum >= k) {
      int length = r - l;
      if (minLenght > length) {
        minLenght = length;
      }
    }
  }

  return minLenght == maxInt64 ? 0 : minLenght;
}

List<int> moveZeroesToEnd({required List<int> mList}) {
  if (mList.isEmpty || mList.length == 1) return mList;

  int l = 0, r = 1;

  while (l < mList.length - 1) {
    if (mList[l] != 0) {
      l++;
      if (r < mList.length - 1) r++;
    } else if (mList[l] == 0) {
      if (mList[r] != 0) {
        //swap
        mList[l] = mList[r];
        mList[r] = 0;
      } else {
        //move the r to next index
        if (r < mList.length - 1)
          r++;
        else
          break;
      }
    }
  }

  return mList;
}
