import Foundation

class DynamicArray {

  private var length: Int
  var capacity: Int
  var fixedArray: [Int]

  init(capacity: Int) {
    self.capacity = capacity
    self.length = 0
    self.fixedArray = Array(repeating: 0, count: self.capacity)
  }

  func append(_ x: Int) {
    if self.length == self.capacity {
      resize(self.capacity * 2)
    } 
    self.fixedArray[length] = x
    self.length += 1
  }

  func get(_ i: Int) -> Int {
    if 0 <= i && i <= self.length - 1 {
      return self.fixedArray[i]
    } else {
      return -1
    }
  }

  func set(_ i: Int, _ x: Int) { 
    if 0 <= i && i <= self.length - 1 {
      return self.fixedArray[i] = x
    }
  }

  func size() -> Int{
    self.length
  }

  func popBack() {
    if self.length == 0 {
      return //error
    }
    self.length -= 1
    if Double(self.length) / Double(self.capacity) < 0.25 && self.capacity >= 10 {
      resize(self.capacity / 2)
    }
  }

  private func resize(_ newCapacity: Int) {
      var newFixedArray = Array(repeating: 0, count: newCapacity)
      for i in 0..<self.length {
        newFixedArray[i] = self.fixedArray[i]
      }
      self.fixedArray = newFixedArray
      self.capacity = newCapacity
  }
}

//Example
var arr = DynamicArray(capacity: 5)
arr.append(1)
arr.append(2)
arr.append(3)
arr.append(4)
arr.append(5)
print("Capacity before: \(arr.capacity))")
arr.append(6)
print("Capacity after: \(arr.capacity))")
print(arr.fixedArray)
arr.popBack()
arr.popBack()
arr.popBack()
arr.popBack()
print("Capacity after pop: \(arr.capacity))")
print(arr.fixedArray)


"""
Your previous Plain Text content is preserved below:

Hello! Your interview question is below. Write code in this pad just like you would normally – your AI Interviewer will be able to see it.

# Implement Dynamic Array

Assume your programming language only supports fixed-size arrays. Implement a dynamic array data structure that supports the following:

`Dynamic Array API:`

- `append(x)`: adds element `x` to the end of the array
- `get(i)`: returns the element at index `i`
- `set(i, x)`: updates the preexisting element at index `i` to be `x`
- `size()`: returns the number of elements in the array
- `pop_back()`: removes the last element

You should only declare arrays of a fixed size and not use built-in `append()` methods or equivalent.

Example 1:
d = DynamicArray()
d.append(1)
d.append(2)
d.get(0)  # returns 1
d.get(1)  # returns 2
d.size()  # returns 2

Example 2:
d = DynamicArray()
d.append(1)
d.set(0, 10)
d.get(0)  # returns 10

Example 3:
d = DynamicArray()
d.append(1)
d.append(2)
d.pop_back()
d.size()  # returns 1
d.get(0)  # returns 1

Constraints:

- If you are coding in a strongly typed language, you can either assume all elements are integers, or define a generic dynamic array type.
- All operations should work with arrays of up to `10^6` elements
"""
