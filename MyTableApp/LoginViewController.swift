import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func loginButtonTapped(_ sender: UIButton) {

        guard let email = emailTF.text,
              let password = passwordTF.text else {
            return
        }

        if Helper.areFieldsEmpty([email, password]) {

            showAlert(on: self, title: "Error", message: "Please fill all fields")
        }
        else {

            let savedEmail = UserDefaults.standard.string(forKey: "userEmail")
            let savedPassword = UserDefaults.standard.string(forKey: "userPassword")
            
            print("Saved Email:", savedEmail ?? "nil")
            print("Saved Password:", savedPassword ?? "nil")
            print("Entered Email:", email)
            print("Entered Password:", password)
            
            if email == savedEmail &&
                password == savedPassword {

                AppNavigator.shared.push(HomeViewController.self, identifier: StoryboardIdentifiers.homeVC, from: self)

            } else {

                showAlert(on: self, title: "Error", message: "Invalid Email or Password")
            }
        }
    }
    
    @IBAction func forgotPasswordTapped(_ sender: UIButton) {
        AppNavigator.shared.push(ForgotPasswordViewController.self, identifier: StoryboardIdentifiers.forgotPasswordVC, from: self)
    }
    
    @IBAction func signUpTapped(_ sender: UIButton) {
        AppNavigator.shared.push(SignUpViewController.self, identifier: StoryboardIdentifiers.signUpVC, from: self)
    }
}
