void main() {
  /*

Question 1 – Find the Union of Two Arrays
Easy
Given two integer arrays, return a new list containing all distinct elements present in either array.

Each element should appear only once.

Examples:
[1, 2, 2, 3], [2, 3, 4] → [1, 2, 3, 4]

[1, 1, 1], [1, 1]       → [1]

[1, 2], [3, 4]          → [1, 2, 3, 4]

[], [1, 2]              → [1, 2]


Function signature:
List<int> findUnion({
  required List<int> firstList,
  required List<int> secondList,
})

  */

  // print(findUnion(firstList: [], secondList: [1, 2]));

  /*

Question 2 – Find the Longest Increasing Contiguous Subarray
Easy
Given an integer array, find the length of the longest contiguous subarray in which every element is strictly 
greater than the previous element.

Examples:
[1, 2, 3, 2, 3, 4, 5] → 4

[5, 4, 3, 2, 1]       → 1

[1, 2, 2, 3, 4]       → 3

[1, 3, 5, 7]          → 4

[]                    → 0


Function signature:
int findLongestIncreasingSubarray({
  required List<int> mList,
})

  */
  print(findLongestIncreasingSubarray(mList: [1,2 ,3,4]));
}

List<int> findUnion({
  required List<int> firstList,
  required List<int> secondList,
}) {
  if (firstList.isEmpty && secondList.isEmpty) return [];
  final Set<int> result = {};

  for (int i = 0; i < firstList.length; i++) {
    result.add(firstList[i]);
  }

  for(int j = 0; j < secondList.length; j++) {
    result.add(secondList[j]);
  }

  return result.toList();
}

int findLongestIncreasingSubarray({required List<int> mList}) {
  if(mList.isEmpty) return 0;
  int maxLength = 1;

  for (int i = 0; i < mList.length; i++) {
    int length = 1, lastElement = mList[i];
    for (int j = i + 1; j < mList.length; j++) {
      if (lastElement < mList[j]) {
        length++;
      } else {
        length = 1;
      }

      lastElement = mList[j];
      if (length > maxLength) maxLength = length;
    }
  }

  return maxLength;
}
