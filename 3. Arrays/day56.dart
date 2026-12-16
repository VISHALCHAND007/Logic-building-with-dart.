void main() {
  /*

Question 1 – Find the Smallest Missing Positive Integer
Easy–Medium

Given an unsorted integer array, find the smallest positive integer that is missing from the array.

Return the missing positive integer.

Examples:
[3, 4, -1, 1]
// Output: 2

[1, 2, 0]
// Output: 3

[7, 8, 9, 11, 12]
// Output: 1

[1, 2, 3, 4]
// Output: 5
  
  */
  print(findSmallestMissingPositive(mList: [-3, -2, -1]));
  /*

Question 2 – Find the Maximum Distance Between Two Elements
Easy–Medium

Given an integer array, find the maximum value of j - i such that:
- i <= j
- mList[i] <= mList[j]
Return 0 if no larger distance exists.

Examples:
[3, 5, 4, 2]
// Output: 2
// i = 0, j = 2: 3 <= 4, distance = 2

[1, 2, 3, 4, 5]
// Output: 4

[5, 4, 3, 2, 1]
// Output: 0

[6, 5, 4, 3, 2, 7]
// Output: 5

*/
  // print(findMaximumIndexDistance(mList: [6, 5, 4, 3, 2, 7]));
}

int findSmallestMissingPositive({required List<int> mList}) {
  if (mList.isEmpty) return 1;

  int largestNum = mList.length + 1, missingNum = -1;
  /*
  We have the last index here so we will check from 1 and traverse till this largest Number in loop and check 
  if the array contains that number is the number is found (not present we will return it). 
  else number is largestNum +1;
  */

  for (int i = 1; i <= largestNum; i++) {
    if (mList.contains(i)) {
      missingNum = i;
      break;
    }
  }
  if (missingNum == -1) missingNum = largestNum + 1;
  return missingNum;
}

int findMaximumIndexDistance({required List<int> mList}) {
  int maxDistance = 0;

  for (int i = 0; i < mList.length; i++) {
    for (int j = i; j < mList.length; j++) {
      if (mList[i] <= mList[j]) {
        final distance = j - i;
        if (distance > maxDistance) maxDistance = distance;
      }
    }
  }

  return maxDistance;
}
