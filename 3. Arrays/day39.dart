void main() {
  /*

Question 1: Find the longest subarray with a given sum
Given an array of positive integers and a target sum K, find the length of the longest contiguous subarray whose sum
equals K.

Examples:
- [1, 2, 1, 1, 1, 3, 2], K = 3 → 3
- [1, 2, 3, 4, 5], K = 9 → 2
- [1, 1, 1, 1], K = 2 → 2
- [5, 6, 7], K = 4 → 0
If no subarray has the target sum, return 0.

  */
  // print(findLengthOfLongestSubArray(mList: [5, 6, 7], sum: 4));

  /*

Question 2: Find the product of array elements except self
Given an integer array, return a new array where each element is the product of all the other elements, excluding the 
element at that index.

Do not use division.

Examples:
- [1, 2, 3, 4] → [24, 12, 8, 6]
- [2, 3, 4] → [12, 8, 6]
- [0, 1, 2, 3] → [6, 0, 0, 0]
- [1, 2, 0, 4] → [0, 0, 8, 0]
- [5] → [1]
For both questions, consider empty arrays and edge cases while testing your code.

  */
  print(getProductOfAllTheElements(mList: [1, 2, 3, 4]));
}

int findLengthOfLongestSubArray({required List<int> mList, required int sum}) {
  int length = 0;

  for (int i = 0; i < mList.length; i++) {
    int calSum = 0, counter = 0;
    for (int j = i; j < mList.length; j++) {
      calSum += mList[j];
      counter++;
      if (calSum == sum) {
        if (length < counter) length = counter;
        break;
      }
    }
  }

  return length;
}

List<int> getProductOfAllTheElements({required List<int> mList}) {
  final tempList = <int>[];

  for (int i = 0; i < mList.length; i++) {
    int product = 1;
    for (int j = 0; j < mList.length; j++) {
      if (i == j) continue; // skipping the element itself
      product *= mList[j];
    }
    tempList.add(product);
  }
  return tempList;
}
