import 'dart:math';

void main() {
  /*

Question 1: Find the maximum sum of two non-overlapping subarrays
Given an integer array and two lengths L and M, find the maximum possible sum of two non-overlapping contiguous 
subarrays, one of length L and the other of length M.

Examples:
- arr = [0, 6, 5, 2, 2, 5, 1, 9, 4], L = 1, M = 2 → 20
- arr = [3, 8, 1, 3, 2, 1, 8, 9, 0], L = 3, M = 2 → 29
- arr = [2, 1, 5, 6, 0, 9, 5, 0, 3, 8], L = 4, M = 3 → 31

  */
  print(findMaxSum(mList: [2, 1, 5, 6, 0, 9, 5, 0, 3, 8], l: 4, m: 3));
}

int findMaxSum({required List<int> mList, required int l, required int m}) {
  if (mList.isEmpty || l <= 0 || m <= 0 || l + m > mList.length) {
    return 0;
  }

  int maxSumLm = getSumWithWindows(mList: mList, lsize: l, msize: m);
  // print('======================');
  int maxSumMl = getSumWithWindows(mList: mList, lsize: m, msize: l);
  print('$maxSumLm, $maxSumMl');

  return max(maxSumLm, maxSumMl);
}

int getSumWithWindows({
  required List<int> mList,
  required int lsize,
  required int msize,
}) {
  int l = 0, r = lsize + msize - 1;
  int maxL = getSumInRange(mList: mList, i: l, j: l + lsize - 1);
  int maxSum = maxL + getSumInRange(mList: mList, i: l + lsize, j: r);

  while (r < mList.length) {
    int sumL = getSumInRange(mList: mList, i: l, j: l + lsize - 1);
    // print('range: $l, $r, $lsize, $msize');
    if (maxL < sumL) maxL = sumL;

    int sumM = getSumInRange(mList: mList, i: l + lsize, j: r);
    // print('sum: $maxL+$sumM');
    int sum = maxL + sumM;
    if (sum > maxSum) maxSum = sum;
    l++;
    r++;
  }
  return maxSum;
}

int getSumInRange({required List<int> mList, required int i, required int j}) {
  int sum = 0;
  for (int n = i; n <= j; n++) {
    sum += mList[n];
  }
  return sum;
}
