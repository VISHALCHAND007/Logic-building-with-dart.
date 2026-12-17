void main() {
  /*

Question 1 – Find All Pairs with the Minimum Absolute Difference
Easy–Medium

Given an integer array, find all pairs of elements whose absolute difference is the smallest among all possible pairs.

Return the pairs as a List<List<int>>.

Examples:
[4, 2, 1, 3]
// Output: [[1, 2], [2, 3], [3, 4]]

[1, 5, 3, 8]
// Output: [[1, 3]]

[10, 10, 20]
// Output: [[10, 10]]


Rules:
- Each pair must contain two different indices.
- The smaller value should appear first in each pair.
- Return every pair having the minimum absolute difference.
- If fewer than two elements exist, return an empty list.

  */
  // print(findPairsWithMinimumAbsoluteDifference(mList: [1, 1, 1]));

  /*

Question 2 – Find the Maximum Sum of a Subarray with No Adjacent Elements
Easy–Medium

Given an integer array, find the maximum possible sum of a non-empty subset of its elements, with the restriction that 
no two selected elements are adjacent in the original array.

Examples:
[2, 7, 9, 3, 1]
// Output: 12
// Select 2 + 9 + 1

[3, 2, 5, 10, 7]
// Output: 15
// Select 3 + 5 + 7

[-2, -1, -5]
// Output: -1
// Select -1

[5]
// Output: 5

  */
  // print(findMaxSumWithNoAdjacentElements(mList: [10, 1, 1, 10]));
  print(findMaxSumWithNoAdjacentElements(mList: [5]));
}

List<List<int>> findPairsWithMinimumAbsoluteDifference({
  required List<int> mList,
}) {
  final List<List<int>> resultList = [];
  if (mList.length <= 1) return resultList;

  int minDifference = mList.first - mList[1];
  if (minDifference < 0) minDifference = -minDifference;

  for (int i = 0; i < mList.length; i++) {
    for (int j = i + 1; j < mList.length; j++) {
      int diff = mList[i] - mList[j];
      final isDiffPos = diff >= 0 ? true : false;
      if (!isDiffPos) diff = -diff;

      if (diff <= minDifference && diff >= 0) {
        if (diff < minDifference) {
          ///since new pair has new least difference hence
          resultList.clear();
        }
        minDifference = diff;

        if (isDiffPos) {
          resultList.add([mList[j], mList[i]]);
        } else {
          resultList.add([mList[i], mList[j]]);
        }
      }
    }
  }

  return resultList;
}

int findMaxSumWithNoAdjacentElements({required List<int> mList}) {
  if (mList.isEmpty) return 0;
  if (mList.length == 1) return mList.first;

  int prev2 = mList.first; //best sum till last 2 indexes: i -2

  int prev1 = mList[0] > mList[1] ? mList[0] : mList[1]; //best of first two indexes

  for(int i = 2; i < mList.length; i++) {
    final current = mList[i];
    int take = current > (current + prev2) ? current : current + prev2;

    int skip = prev1;

    int bestAtI = take > skip ?take : skip;

    prev2 = prev1;
    prev1 = bestAtI;
  }

  return prev1;
}
