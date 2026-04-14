import UIKit

var greeting = "Hello, playground"

let formatter = DateFormatter()
formatter.dateFormat = "yyyy-MM-dd hh:mm:ss"
let today = formatter.string(from: Date())
print(today)
