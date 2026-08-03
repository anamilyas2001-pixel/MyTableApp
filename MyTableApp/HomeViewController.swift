import UIKit

class HomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func uploadedImagesButtonTapped(_ sender: UIButton) {
        showPasswordPrompt()
    }

    func showPasswordPrompt() {
        let alert = UIAlertController(title: "Enter Password", message: "Please enter password to view uploaded images", preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "Password"
            textField.isSecureTextEntry = true
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .destructive, handler: nil)
        
        let unlockAction = UIAlertAction(title: "Unlock", style: .default) { [weak self] _ in
            guard let self = self else { return }
            
            let enteredPassword = alert.textFields?.first?.text ?? ""
            let savedPassword = UserDefaults.standard.string(forKey: "imagesAccessPassword") ?? "1234"
            
            if enteredPassword == savedPassword {
                AppNavigator.shared.push(ImagePickerViewController.self, identifier: StoryboardIdentifiers.imagePickerVC, from: self)
            } else {
                self.showWrongPasswordAlert()
            }
        }
        
        alert.addAction(cancelAction)
        alert.addAction(unlockAction)
        
        present(alert, animated: true, completion: nil)
    }

    func showWrongPasswordAlert() {
        let alert = UIAlertController(title: "Incorrect Password", message: "The password you entered is incorrect.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        alert.addAction(UIAlertAction(title: "Reset PIN", style: .destructive, handler: { [weak self] _ in
                self?.showResetPinAlert()
            }))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func employeeListButtonTapped(_ sender: UIButton) {
        AppNavigator.shared.push(ViewController.self, identifier: StoryboardIdentifiers.employeeListVC, from: self)
    }
    
    func showResetPinAlert() {
        let alert = UIAlertController(title: "Reset PIN", message: "Enter your current PIN and set a new one", preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "Current PIN"
            textField.isSecureTextEntry = true
            textField.keyboardType = .numberPad
        }
        
        alert.addTextField { textField in
            textField.placeholder = "New PIN"
            textField.isSecureTextEntry = true
            textField.keyboardType = .numberPad
        }
        
        alert.addTextField { textField in
            textField.placeholder = "Confirm New PIN"
            textField.isSecureTextEntry = true
            textField.keyboardType = .numberPad
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .destructive, handler: nil)
        
        let resetAction = UIAlertAction(title: "Reset", style: .default) { [weak self] _ in
            guard let self = self else { return }
            
            let currentPin = alert.textFields?[0].text ?? ""
            let newPin = alert.textFields?[1].text ?? ""
            let confirmPin = alert.textFields?[2].text ?? ""
            
            let savedPin = UserDefaults.standard.string(forKey: "imagesAccessPassword") ?? "1234"
            
            if currentPin != savedPin {
                showAlert(on: self, title: "Error", message: "Current PIN is incorrect.")
                return
            }
            
            if Helper.areFieldsEmpty([newPin, confirmPin]) {
                showAlert(on: self, title: "Error", message: "Please fill all fields.")
                return
            }
            
            if newPin != confirmPin {
                showAlert(on: self, title: "Error", message: "New PIN and Confirm PIN do not match.")
                return
            }
            
            UserDefaults.standard.set(newPin, forKey: "imagesAccessPassword")
            showAlert(on: self, title: "Success", message: "Your PIN has been reset successfully.")
        }
        
        alert.addAction(cancelAction)
        alert.addAction(resetAction)
        
        present(alert, animated: true, completion: nil)
    }
}
