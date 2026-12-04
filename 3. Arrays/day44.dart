import 'dart:math';

void main() {
  /*

Day 43 – Question 1
Find the longest subarray with equal number of 0s and 1s.

Given a binary array containing only 0 and 1, find the length of the longest contiguous subarray containing an equal 
number of zeros and ones.

Examples:
[0, 1]                   → 2
[0, 1, 0]                → 2
[0, 1, 1, 0, 1, 1, 0]   → 6
[0, 0, 0, 1]             → 2
[1, 1, 1]                → 0


Requirements:
- Return 0 if no balanced subarray exists.
- The subarray must be contiguous.
- Try solving it independently before optimizing.

  */
  print(findMaxLengthOfZeroAndOnes(mList: [1, 0, 0, 1, 1, 0, 1]));
  // print(findMaxLengthOfZeroAndOnes(mList: [0, 0, 0, 1]));
}

int findMaxLengthOfZeroAndOnes({required List<int> mList}) {
  if(mList.isEmpty) return 0;

  int l = 0, r = l+1, countZero = 0, countOne = 0, maxLength = 0;

  while(l != mList.length - 2) {
    if(mList[l] == 0 || mList[r] == 0) countZero++;
    if(mList[r] == 1 || mList[l] == 1) countOne++;

    if(countZero == countOne && maxLength < countZero + countOne) maxLength = countZero + countOne;
    
     
  }

  return 0;
}


// int findMaxLengthOfZeroAndOnes({required List<int> mList}) {
//   if(mList.isEmpty) return 0;
//   int l = 0, r = mList.length;
//   int fromFront = maxLength(mList: mList, r: r, l: l);
//   print('=======');
//   int fromBack = maxLengthBack(mList: mList, r: r, l: l);

//   return max(fromBack, fromFront);
// }

// int maxLength({required List<int> mList, required int r, required int l}) {
//   while (r > l) {
//     final list = mList.sublist(l, r);
//     if (checkIfArrContainsEqualZeroAndOnes(list)) {
//       return list.length;
//     }

//     r--;
//   }
//   return 0;
// }

// int maxLengthBack({required List<int> mList, required int r, required int l}) {
//   while (l < r) {
//     final list = mList.sublist(l, r);
//     if (checkIfArrContainsEqualZeroAndOnes(list)) {
//       return list.length;
//     }

//     l++;
//   }
//   return 0;
// }

// bool checkIfArrContainsEqualZeroAndOnes(List<int> mList) {
//   print('passed list: $mList');
//   int countZero = 0;
//   int countOne = 0;
//   for (int i = 0; i < mList.length; i++) {
//     if (mList[i] == 0) countZero++;
//     if (mList[i] == 1) countOne++;
//   }
//   return countZero == countOne;
// }
