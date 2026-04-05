# STRICT Coding Challenge Cheat Sheet

This document contains all the questions and exact answers for the coding challenges in the Alarm App.
*Note: Except for SQL, all spaces and newlines are completely ignored when you type your answer. You can type `int x=5;` or `int x = 5 ;` and it will still be marked correct.*

---

## 🐍 PYTHON
- **Question:** Exactly: Print string "Hi" (double quotes)
  - **Answer:** `print("Hi")`
- **Question:** Exactly: Get length of list "L" using function
  - **Answer:** `len(L)`
- **Question:** Exactly: Define function "add" with args a, b returning a+b (no types, return on next line)
  - **Answer:** `def add(a, b):\n    return a+b`
- **Question:** Exactly: Check if integer 5 is in list "L"
  - **Answer:** `5 in L`
- **Question:** Exactly: Access first element of list "L" using brackets
  - **Answer:** `L[0]`

## 📜 JAVASCRIPT
- **Question:** Exactly: Get length of array "arr" using property
  - **Answer:** `arr.length`
- **Question:** Exactly: Arrow func taking no args returning 5
  - **Answer:** `() => 5`
- **Question:** Exactly: Check strict equality of x and 5
  - **Answer:** `x === 5`
- **Question:** Exactly: Parse string "s" to integer using JS global func
  - **Answer:** `parseInt(s)`
- **Question:** Exactly: Access first char of string "s" using brackets
  - **Answer:** `s[0]`

## ☕ JAVA
- **Question:** Exactly: Print line "Hi" to console in Java (double quotes)
  - **Answer:** `System.out.println("Hi");`
- **Question:** Exactly: Declare integer variable x equal to 5
  - **Answer:** `int x = 5;`
- **Question:** Exactly: Instantiate new Object "Box" with no args
  - **Answer:** `new Box()`
- **Question:** Exactly: Get length property of array "arr"
  - **Answer:** `arr.length`
- **Question:** Exactly: Call length method on string "s"
  - **Answer:** `s.length()`

## 🤖 KOTLIN
- **Question:** Exactly: Declare read-only variable x equal to 5 (type inferred)
  - **Answer:** `val x = 5`
- **Question:** Exactly: Declare mutable variable y equal to 10 (type inferred)
  - **Answer:** `var y = 10`
- **Question:** Exactly: Print line "Hi" in Kotlin (double quotes)
  - **Answer:** `println("Hi")`
- **Question:** Exactly: Filter list "L" for non-nulls using stdlib func
  - **Answer:** `L.filterNotNull()`
- **Question:** Exactly: Check if x is of type String
  - **Answer:** `x is String`

## 🗄️ SQL
*(Note: Spaces matter in SQL! Type exactly as shown)*
- **Question:** Exactly: Select all columns from users table (all caps keywords)
  - **Answer:** `SELECT * FROM users`
- **Question:** Exactly: Select all from users where age is 18 (all caps keywords)
  - **Answer:** `SELECT * FROM users WHERE age = 18`
- **Question:** Exactly: Count all rows in users table (all caps keywords)
  - **Answer:** `SELECT COUNT(*) FROM users`
- **Question:** Exactly: Delete user with id 1 (all caps keywords)
  - **Answer:** `DELETE FROM users WHERE id = 1`
- **Question:** Exactly: Order by name ascending (all caps keywords)
  - **Answer:** `ORDER BY name ASC`

## ⚙️ C
- **Question:** Exactly: Print "Hi" without newline in C (double quotes)
  - **Answer:** `printf("Hi");`
- **Question:** Exactly: Declare integer x equal to 5
  - **Answer:** `int x = 5;`
- **Question:** Exactly: Include standard I/O library using angle brackets
  - **Answer:** `#include <stdio.h>`
- **Question:** Exactly: Dereference pointer p
  - **Answer:** `*p`
- **Question:** Exactly: Size in bytes of type int
  - **Answer:** `sizeof(int)`

## 🛠️ C++
- **Question:** Exactly: Print "Hi" using cout without newline (double quotes)
  - **Answer:** `std::cout << "Hi";`
- **Question:** Exactly: Declare std string named s
  - **Answer:** `std::string s;`
- **Question:** Exactly: Declare std vector of ints named v
  - **Answer:** `std::vector<int> v;`
- **Question:** Exactly: Use entire standard namespace
  - **Answer:** `using namespace std;`
- **Question:** Exactly: Instantiate new Box on heap with no args
  - **Answer:** `new Box()`

## 🦀 RUST
- **Question:** Exactly: Print line "Hi" in Rust (double quotes)
  - **Answer:** `println!("Hi");`
- **Question:** Exactly: Declare immutable variable x equal to 5 (type inferred)
  - **Answer:** `let x = 5;`
- **Question:** Exactly: Declare mutable variable y equal to 10 (type inferred)
  - **Answer:** `let mut y = 10;`
- **Question:** Exactly: Rust function "add" taking i32 a, b returning i32 a+b
  - **Answer:** `fn add(a: i32, b: i32) -> i32 { a + b }`
- **Question:** Exactly: Unwrap Option named opt
  - **Answer:** `opt.unwrap()`

## 🎯 DART
- **Question:** Exactly: Declare final variable x equal to 5 (type inferred)
  - **Answer:** `final x = 5;`
- **Question:** Exactly: Call function init with no args
  - **Answer:** `init()`
- **Question:** Exactly: Parse string s to int throwing on error
  - **Answer:** `int.parse(s)`
- **Question:** Exactly: Try parsing string s to int returning null on error
  - **Answer:** `int.tryParse(s)`
- **Question:** Exactly: Declare empty final list L using brackets
  - **Answer:** `final L = [];`

## 💙 FLUTTER
- **Question:** Exactly: Create Text widget with string "Hi" (double quotes)
  - **Answer:** `Text("Hi")`
- **Question:** Exactly: Center widget with child Text("Hi")
  - **Answer:** `Center(child: Text("Hi"))`
- **Question:** Exactly: SizedBox with width 10
  - **Answer:** `SizedBox(width: 10)`
- **Question:** Exactly: Padding widget with 8px on all sides
  - **Answer:** `Padding(padding: EdgeInsets.all(8))`
