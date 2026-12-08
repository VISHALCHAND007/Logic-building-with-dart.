void main() {
  /*

Question 1 – Find the Missing Number
Easy
Given an array containing n distinct numbers taken from the range 0 to n, find the one number that is missing.

Examples:
[3, 0, 1]       → 2
[0, 1]          → 2
[9, 6, 4, 2, 3, 5, 7, 0, 1] → 8
[0]             → 1


Function signature:
int findMissingNumber({required List<int> mList})

  */
  print(findMissingNumber(mList: [0]));

  /*

Question 2 – Find the Intersection of Two Arrays
Easy
Given two integer arrays, return a new list containing only the elements that appear in both arrays.

Each common element should appear only once in the result.

Examples:
[1, 2, 2, 1], [2, 2]       → [2]
[4, 9, 5], [9, 4, 9, 8, 4] → [4, 9]
[1, 2, 3], [4, 5, 6]       → []
[1, 1, 1], [1, 1]          → [1]


Function signature:
List<int> findIntersection({
  required List<int> firstList,
  required List<int> secondList,
})

  */
  // print(findIntersection(firstList: [1, 1, 1], secondList: [1, 1]));
}

int findMissingNumber({required List<int> mList}) {
  if (mList.isEmpty) return -1;

  mList.sort();

  if (!mList.contains(0)) return 0;
  if (!mList.contains(mList.length)) return mList.length;

  for (int i = 0; i < mList.length - 1; i++) {
    if (mList[i] + 1 != mList[i + 1]) {
      return mList[i] + 1;
    }
  }
  return -1;
}

List<int> findIntersection({
  required List<int> firstList,
  required List<int> secondList,
}) {
  if (firstList.isEmpty || secondList.isEmpty) return [];

  final Set<int> result = {};

  for (int i = 0; i < firstList.length; i++) {
    for (int j = 0; j < secondList.length; j++) {
      if (firstList[i] == secondList[j]) {
        result.add(firstList[i]);
      }
    }
  }

  return result.toList();
}
