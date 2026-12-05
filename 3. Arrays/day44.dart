void main() {
  /*

Day 44 – Question 1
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
  // print(findMaxLengthOfZeroAndOnes(mList: [1, 0, 0, 1, 1, 0, 1]));
  print(findMaxLengthOfZeroAndOnes(mList: [1, 1, 1]));


}

int findMaxLengthOfZeroAndOnes({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  int maxLength = 0;

  for (int i = 0; i < mList.length; i++) {
    for (int j = i; j < mList.length; j++) {
      //here we will return the index of each substring
      if (checkIfTheSubStringHasEqualZeroAndOne(mList.sublist(i, j + 1))) {
        int length = j - i + 1;

        if (maxLength < length) maxLength = length;
      }
    }
  }

  return maxLength;
}

bool checkIfTheSubStringHasEqualZeroAndOne(List<int> mList) {
  int zeroCount = 0, oneCount = 0;
  for (int i = 0; i < mList.length; i++) {
    if (mList[i] == 0) zeroCount++;
    if (mList[i] == 1) oneCount++;
  }
  return zeroCount == oneCount;
}
