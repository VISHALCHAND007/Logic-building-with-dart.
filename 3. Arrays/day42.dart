void main() {
  /*

Question 1: Find the longest subarray with sum 0
Given an integer array containing positive, negative, and zero values, find the length of the longest contiguous subarray
whose sum is exactly 0.

Examples:
- [1, 2, -3, 3] → 3 ([1, 2, -3])
- [1, -1, 3, 2, -2] → 2 ([1, -1])
- [4, 2,-3, 1 , 6] → 4 ([2, -3, 1, 0] is not present; longest zero-sum subarray is [4, 2, -3, 1, -4] only if the array contains -4)
- [4, 2,-3, 1 , 6] → 3 as we get zero for: [2, -3, 1], I don't think it will give 4 anyhow
- [1, 2, 3] → 0
- [0, 0, 0] → 3
- [ ] → 0

  */
  // print(findLongestSubArrWithSumZero(mList: [4, 2, -3, 1, 6]));

  /*

Question 2: Find the maximum sum of two non-overlapping subarrays
Given an integer array and two lengths L and M, find the maximum possible sum of two non-overlapping contiguous 
subarrays, one of length L and the other of length M.

Examples:
- arr = [0, 6, 5, 2, 2, 5, 1, 9, 4], L = 1, M = 2 → 20
- arr = [3, 8, 1, 3, 2, 1, 8, 9, 0], L = 3, M = 2 → 29
- arr = [2, 1, 5, 6, 0, 9, 5, 0, 3, 8], L = 4, M = 3 → 31

  */
  print(getMaxSum(mList: [-100, 100, -1, 101, -2, 2], l: 2, m: 2));
}

int findLongestSubArrWithSumZero({required List<int> mList}) {
  int length = 0;

  for (int i = 0; i < mList.length; i++) {
    int sum = 0, counter = 0;
    for (int j = i; j < mList.length; j++) {
      sum += mList[j];
      counter++;
      if (sum == 0 && counter > length) length = counter;
    }
  }
  return length;
}

int getMaxSum({required List<int> mList, required int l, required int m}) {
  if (mList.isEmpty) return 0;
  int subArrSumL = 0, i = -1, j = -1;
  int subArrSumM = 0;

  CustomResult result = findMaxSumExcludingIndices(
    mList: mList,
    maxLength: l,
    indAvoid1: i,
    indAvoid2: j,
  );
  subArrSumL = result.maxSum;
  i = result.index1;
  j = result.index2;
  print(result);

  result = findMaxSumExcludingIndices(
    mList: mList,
    maxLength: m,
    indAvoid1: i,
    indAvoid2: j,
  );
  print(result);
  subArrSumM = result.maxSum;

  return subArrSumM + subArrSumL;
}

CustomResult findMaxSumExcludingIndices({
  required List<int> mList,
  required int maxLength,
  required int indAvoid1,
  required int indAvoid2,
}) {
  final indices = [];
  if (indAvoid1 != -1 && indAvoid2 != -1) {
    for (int i = indAvoid1; i <= indAvoid2; i++) {
      indices.add(i);
    }
  } else {
    indices.add(-1);
  }
  int maxSum = 0, index1 = 0, index2 = 0;
  for (int i = 0; i < mList.length; i++) {
    int sum = 0, counter = 0;
    for (int j = i; j < mList.length; j++) {
      if (indices.contains(i) || indices.contains(j)) continue;
      sum += mList[j];
      counter++;
      if (counter == maxLength && maxSum < sum) {
        index1 = i;
        index2 = j;
        maxSum = sum;
      }
    }
  }
  return CustomResult(index1: index1, index2: index2, maxSum: maxSum);
}

class CustomResult {
  int index1;
  int index2;
  int maxSum;
  CustomResult({
    required this.index1,
    required this.index2,
    required this.maxSum,
  });

  @override
  String toString() {
    return """
  CustomResult{
    index1: $index1, 
    index2: $index2, 
    maxSum: $maxSum
  }
""";
  }
}
