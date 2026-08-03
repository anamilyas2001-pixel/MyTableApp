import UIKit

struct Helper {
    
    /// Shows a simple alert with a single OK button.
//    static func showAlert(on viewController: UIViewController, title: String, message: String, completion: (() -> Void)? = nil) {
//        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
//            completion?()
//        }))
//        viewController.present(alert, animated: true, completion: nil)
//        
//    }
    
    /// Returns true if any of the given strings are nil or empty.
    static func areFieldsEmpty(_ fields: [String?]) -> Bool {
        for field in fields {
            if field == nil || field!.isEmpty {
                return true
            }
        }
        return false
    }
}
extension UIViewController {
    func showAlert(on viewController: UIViewController, title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
            completion?()
        }))
        viewController.present(alert, animated: true, completion: nil)
        
    }
}
