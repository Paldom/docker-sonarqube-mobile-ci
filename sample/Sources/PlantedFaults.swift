import Foundation

class badName {
    var x: Int = 0
    func f(_ s: String?) -> Int {
        let v = s!
        let n = v as! NSString
        if n.length > 1 { if x > 2 { if x > 3 { print("deep") } } }
        return try! JSONDecoder().decode(Int.self, from: Data(v.utf8))
    }
}
