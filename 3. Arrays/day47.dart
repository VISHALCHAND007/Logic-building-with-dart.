void main() {
  /*

Question 1 – Remove Duplicates from a Sorted Array
Given a sorted integer list, remove duplicate elements in place so that each element appears only once.

Return the number of unique elements. The first k positions of the original list should contain the unique elements in sorted order.

Examples:
[1, 1, 2]             → k = 2, list = [1, 2, ...]
[0, 0, 1, 1, 2, 2, 3] → k = 4, list = [0, 1, 2, 3, ...]
[1, 2, 3]             → k = 3
[5, 5, 5, 5]          → k = 1
[]                    → k = 0


Function signature:
int removeDuplicates({required List<int> mList})

  */
  // print(removeDuplicates(mList: [0, 1, 1, 2, 2, 2, 3]));
  print(removeDuplicates(mList: [0, 0, 1, 1, 2, 2, 3]));

  /*

Question 2 – Find a Pair with a Given Sum
Given an integer list and a target value K, find the indices of any two distinct elements whose sum equals K.

Return the two indices. If no such pair exists, return an empty list.

Examples:
mList = [2, 7, 11, 15], K = 9
Output: [0, 1]

mList = [3, 2, 4], K = 6
Output: [1, 2]

mList = [3, 3], K = 6
Output: [0, 1]

mList = [1, 2, 3], K = 10
Output: []


Function signature:
List<int> findPairWithGivenSum({
  required List<int> mList,
  required int k,
})

  */
  // print(findPairWithGivenSum(mList: [1, 2, 3], k: 10));
}

int removeDuplicates({required List<int> mList}) {
  if (mList.isEmpty || mList.length == 1) return mList.length;
  int insertPos = 1;

  for (int i = 1; i < mList.length; i++) {
    if (mList[i] != mList[insertPos - 1]) {
      mList[insertPos] = mList[i];
      insertPos++;
    }
  }
  return insertPos;
}

List<int> findPairWithGivenSum({required List<int> mList, required int k}) {
  if (mList.isEmpty || mList.length == 1) return [];

  for (int i = 0; i < mList.length; i++) {
    for (int j = i + 1; j < mList.length; j++) {
      if (mList[i] + mList[j] == k) {
        return [i, j];
      }
    }
  }
  return [];
}
