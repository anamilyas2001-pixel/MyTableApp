import UIKit

class SignUpViewController: UIViewController {

    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var confirmPasswordTF: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func registerTapped(_ sender: UIButton) {

        guard let email = emailTF.text,
              let password = passwordTF.text,
              let confirmPassword = confirmPasswordTF.text else {
            return
        }

        if Helper.areFieldsEmpty([email, password, confirmPassword]) {

            showAlert(on: self, title: "Error", message: "Please fill all fields")

        } else if password != confirmPassword {

            showAlert(on: self, title: "Error", message: "Passwords do not match")

        } else {

            UserDefaults.standard.set(
                email,
                forKey: "userEmail"
            )

            UserDefaults.standard.set(
                password,
                forKey: "userPassword"
                
            )
            print("Saved Email:", email)
            print("Saved Password:", password)

            showAlert(on: self, title: "Success", message: "Registration Successful") {
                self.navigationController?.popViewController(animated: true)
            }
        }
    }
}
