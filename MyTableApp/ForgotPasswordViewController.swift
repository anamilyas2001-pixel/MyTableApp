import UIKit

class ForgotPasswordViewController: UIViewController {

    @IBOutlet weak var emailTF: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    @IBAction func backToLoginTapped(_ sender: UIButton) {

        navigationController?.popViewController(
            animated: true
        )
    }
    @IBAction func resetButtonTapped(_ sender: UIButton) {

        guard let email = emailTF.text else { return }

        if Helper.areFieldsEmpty([email]) {

            showAlert(on: self, title: "Error", message: "Please enter email")
        }
        else {

            showAlert(on: self, title: "Success", message: "Reset link sent.")
        }
    }
}
