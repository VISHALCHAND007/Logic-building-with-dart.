void main() {
  /*

Day 45 – Question 2
Find the maximum average subarray of size K.

Given an integer array and an integer K, find the maximum average of any contiguous subarray containing exactly 
K elements.

Examples:
[1, 12, -5, -6, 50, 3], K = 4 → 12.75

[5, 5, 5, 5, 5], K = 2       → 5.0

[-1, -2, -3, -4], K = 2      → -1.5

[2, 3, 4, 5], K = 1          → 5.0


Requirements:
- Return 0.0 if K <= 0 or K > array.length.
- Return a double.
- The subarray must be contiguous.
  
  */

  // print(findMaxAverage(mList: [-1, -2, -3, -4], k: 2));
  print(findMaxAverage(mList: [1, 12, -5, -6, 50, 3], k: 4));
}

double findMaxAverage({required List<int> mList, required int k}) {
  if (mList.isEmpty || k > mList.length || k <= 0) return 0.0;

  double maxAvg = initMaxAvg(mList, k);

  for (int i = 0; i < mList.length; i++) {
    int sum = 0;
    for (int j = i; j < mList.length; j++) {
      sum += mList[j];
      int subArrlength = j - i + 1;
      if (subArrlength == k) {
        final avg = sum / k;
        if (avg > maxAvg) maxAvg = avg;
        break;
      }
    }
  }

  return maxAvg;
}

double initMaxAvg(List<int> mList, int k) {
  int sum = 0;
  for (int i = 0; i < k; i++) {
    sum += mList[i];
  }
  return sum / k;
}
