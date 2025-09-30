import UIKit

/*1. გვაქვს 1,5,10,20 და 50 თეთრიანი მონეტები. დაწერეთ ფუნქცია, რომელსაც გადაეცემა თანხა (თეთრებში)
და აბრუნებს მონეტების მინიმალურ რაოდენობას, რომლითაც შეგვიძლია ეს თანხა დავახურდაოთ. */
let coins = [50, 20, 10, 5, 1]
var count = 0

func minSplit(amount: Int) -> Int {
    if coins.contains(amount) {
        return 1
    }
    var newAmount = amount
    for coin in coins {
        count += newAmount / coin
        newAmount %= coin
    }
    return count
}

minSplit(amount: 136)



/*2. დაწერეთ ფუნქცია რომელიც დააჯამებს ციფრებს ორ რიცსხვს შორის.
 მაგალითად გადმოგვეცემა 19 და 22. მათ შორის ციფრების ჯამი იქნება :
 // 19, 20, 21, 22
 // (1 + 9) + (2 + 0) + (2 + 1) + (2 + 2) = 19 */

 func sumOfDigits(start: Int, end: Int) -> Int {
    let digits = Array(start...end).map{String($0)}.joined()
    let sum = Int(digits.compactMap{$0.wholeNumberValue}.reduce(0, +))
    return sum

 }
sumOfDigits(start: 19, end: 22)


/*
 3. მოცემულია String რომელიც შედგება „(" და „)" ელემენტებისგან. დაწერეთ ფუნქცია რომელიც აბრუნებს
 ფრჩხილები არის თუ არა მათემატიკურად სწორად დასმული.
 */

func isProperly(sequence: String) -> Bool {
    guard sequence.first != ")" , sequence.last != "(" else { return false }

        var count = 0
        for char in sequence {
            if char == "(" {
                count += 1
            } else if char == ")" {
                count -= 1
                if count < 0 { return false }
            }
        }
        return count == 0
}

isProperly(sequence: "())(")
isProperly(sequence: "(()())")
isProperly(sequence: ")())")
isProperly(sequence: "())()")


/*
 4. გვაქვს N ფიცრისგან შემდგარი ხიდი. სიძველის გამო ზოგიერთი ფიცარი ჩატეხილია. ზურიკოს შეუძლია
 გადავიდეს შემდეგ ფიცარზე ან გადაახტეს ერთ ფიცარს. (რათქმაუნდა ჩატეხილ ფიცარზე ვერ გადავა)
  ჩვენი ამოცანაა დავითვალოთ რამდენი განსხვავებული კომბინაციით შეუძლია ზურიკოს ხიდის გადალახვა.
 გადმოგვეცემა ხიდის სიგრძე და ინფორმაცია ჩატეხილ ფიცრებზე. 0 აღნიშნავს ჩატეხილ ფიცარს 1_ანი კი მთელს.
 დასაწყისისთვის ზურიკო დგას ხიდის ერთ მხარეს (არა პირველ ფიცარზე) და გადალახვად ჩათვლება ხიდის
 მეორე მხარე (ბოლო ფიცრის შემდეგი ნაბიჯი)*/
  func countWays(n: Int, steps: [Int]) -> Int {
      var stepsArr = steps
          guard n != 0 else { return 1 }
          if n == 1 {
              if stepsArr[0] == 0 {
                  return 1
              } else {
                  return 2
              }
          }
          if n == 2 {
              if stepsArr[0] == 1 && stepsArr[1] == 1 {
                  return 3
              } else if stepsArr[0] == 0 && stepsArr[1] == 0 {
                  return 0
              } else {
                  return 1
              }
          }

          var count = 0
          for i in 0..<(n - 1) {
              let n1 = stepsArr[i]
              let n2 = stepsArr[i+1]
              if n1 == 0 && n2 == 0 {
                  break
              }
              if i == n-2 {
                  count += 1
              }
          }

          guard count != 0 else { return 0 }
          if stepsArr[1] == 1 {
              stepsArr[1] = stepsArr[0] + 1
          }
          for i in 2...(n-1) {
              if stepsArr[i] == 1 {
                  stepsArr[i] = stepsArr[i-1] + stepsArr[i-2]
              } else {
                  stepsArr[i] = 0
              }
          }

          return stepsArr[n-1] + stepsArr[n-2]

  }
countWays(n: 5, steps: [1, 1, 0, 1, 1])



/*
 5. გადმოგეცემათ მთელი რიცხვი N. დაწერეთ ფუნქცია რომელიც დაითვლის რამდენი 0ით ბოლოვდება N!
 (ფაქტორიალი)
 შენიშვნა 1000! შედგება 2568 სიმბოლოსაგან.
 */
func zeros(N: Int) -> Int {
    var possibilityOfFive = 5
    var count = 0

    while possibilityOfFive <= N {
        count += N / possibilityOfFive
        possibilityOfFive *= 5
    }

    return count
}
zeros(N: 490)
