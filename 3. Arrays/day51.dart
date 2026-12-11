import '../2. Loops & Number Logic/day31.dart';

void main() {
  /*

Question 1 – Find the Majority Element
Easy–Medium
Given an integer array of size n, find the element that appears more than n / 2 times.

If no such element exists, return -1.

Examples:
[3, 3, 4, 2, 3, 3, 3] → 3

[2, 2, 1, 1, 1, 2, 2] → 2

[1, 2, 3, 4]          → -1

[5, 5, 5, 5]          → 5

[]                    → -1

  */
  // print(findMajorityElement(mList: []));

  /*
  
  Question 2 – Find the Longest Consecutive Sequence
Medium
Given an unsorted integer array, find the length of the longest sequence of consecutive integers.

The consecutive numbers do not need to be adjacent in the original array.

Examples:
[100, 4, 200, 1, 3, 2] → 4 [1, 2, 3, 4, 100, 200]

[0, 3, 7, 2, 5, 8, 4, 6, 1] → 9

[1, 9, 3, 10, 4, 20, 2] → 4

[5, 5, 5, 5] → 1

[] → 0

  */
  // print(findLongestConsecutiveSequence(mList: [100, 4, 200, 1, 3, 2]));
  print(findLongestConsecutiveSequence(mList: [0, 3, 7, 2, 5, 8, 4, 6, 1]));
  // print(findLongestConsecutiveSequence(mList: [5, 5, 5, 5]));
}

int findMajorityElement({required List<int> mList}) {
  final Map<int, int> counterMap = {};
  for (int i = 0; i < mList.length; i++) {
    final element = mList[i];
    counterMap[element] = (counterMap[element] ?? 0) + 1;
  }
  final result = counterMap.entries
      .firstWhere(
        (key) => key.value > mList.length / 2,
        orElse: () => MapEntry(-1, -1),
      )
      .key;
  return result;
}

int findLongestConsecutiveSequence({required List<int> mList}) {
  if (mList.isEmpty) return 0;

  if (mList.length == 1) return 1;

  final tempList = mList;
  tempList.sort();

  print(tempList);
  int maxlength = 1, length = 1;

  for (int i = 1; i < tempList.length; i++) {
    final currentElement = tempList[i];
    final previousElement = tempList[i - 1];

    if (previousElement == currentElement) continue; //skip the duplicate

    if (currentElement != minInt64 && previousElement + 1 == currentElement)
      length++;
    else {
      length = 1;
    }

    if (maxlength < length) maxlength = length;
  }

  return maxlength;
}
