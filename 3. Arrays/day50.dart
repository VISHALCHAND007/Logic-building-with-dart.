void main() {
  /*

Question 1 – Find the First Non-Repeating Element
Easy
Given an integer array, find the first element that appears exactly once.

Return the element itself. If no such element exists, return -1.

Examples:
[4, 5, 1, 2, 1, 4] → 5

[7, 7, 8, 8, 9]    → 9

[1, 1, 2, 2]       → -1

[3]                → 3

[]                 → -1


  */
  // print(findFirstNonRepeatingElement(mList: []));

  /*


Question 2 – Find the Maximum Difference Between Two Elements
Easy–Medium
Given an integer array, find the maximum value of:

mList[j] - mList[i]


subject to the condition that j > i.

In other words, the element being subtracted must appear before the element being subtracted from.

Return 0 if the array has fewer than two elements or if no positive difference exists.

Examples:
[2, 3, 10, 6, 4, 8] → 8

[7, 9, 5, 6, 3, 2]  → 2

[10, 8, 7, 5, 2]    → 0

[1, 2]              → 1

[5]                 → 0

[]                  → 0


  */
  print(findMaximumDifference(mList: []));
}

int findFirstNonRepeatingElement({required List<int> mList}) {
  for (int i = 0; i < mList.length; i++) {
    bool duplicateFound = false;
    for (int j = 0; j < mList.length; j++) {
      if (i == j) continue;

      if (mList[i] == mList[j]) {
        duplicateFound = true;
      }
    }
    if (!duplicateFound) return mList[i];
  }
  return -1;
}

int findMaximumDifference({required List<int> mList}) {
  if (mList.length <= 1) return 0;
  int maxDifference = -1;

  for (int i = 0; i < mList.length; i++) {
    for (int j = 0; j < mList.length; j++) {
      if (j > i) {
        int difference = mList[j] - mList[i];
        if (difference > maxDifference) maxDifference = difference;
      }
    }
  }

  return maxDifference < 0 ? 0 : maxDifference;
}
