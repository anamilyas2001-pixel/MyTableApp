import UIKit

class DetailViewController: UIViewController {

    var selectedPerson: Person?
    var selectedTitle: String = ""

    let imageView = UIImageView()
    let nameLabel = UILabel()
    let roleLabel = UILabel()
    let stackView = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        setupImageView()
        setupNameLabels()
        setupInfoStack()

        if let person = selectedPerson {
            nameLabel.text = "\(person.name.first) \(person.name.last)"
            roleLabel.text = selectedTitle

            addInfoRow(icon: "envelope.fill", title: "Email", value: person.email)
            addInfoRow(icon: "phone.fill", title: "Phone", value: person.phone)
            addInfoRow(icon: "mappin.circle.fill", title: "Location", value: "\(person.location.city), \(person.location.country)")

            APIService.downloadImage(from: person.picture.large) { image in
                self.imageView.image = image
            }
        }
    }

    func setupImageView() {
        imageView.frame = CGRect(x: (view.frame.width - 130) / 2, y: 90, width: 130, height: 130)
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 65
        imageView.layer.borderWidth = 3
        imageView.layer.borderColor = UIColor.systemBlue.cgColor
        imageView.backgroundColor = .systemGray5
        view.addSubview(imageView)
    }

    func setupNameLabels() {
        nameLabel.frame = CGRect(x: 20, y: 235, width: view.frame.width - 40, height: 32)
        nameLabel.font = UIFont.boldSystemFont(ofSize: 22)
        nameLabel.textAlignment = .center
        view.addSubview(nameLabel)

        roleLabel.frame = CGRect(x: 20, y: 268, width: view.frame.width - 40, height: 22)
        roleLabel.font = UIFont.systemFont(ofSize: 15)
        roleLabel.textColor = .systemBlue
        roleLabel.textAlignment = .center
        view.addSubview(roleLabel)
    }

    func setupInfoStack() {
        stackView.axis = .vertical
        stackView.spacing = 0
        stackView.frame = CGRect(x: 20, y: 320, width: view.frame.width - 40, height: 200)
        view.addSubview(stackView)
    }

    func addInfoRow(icon: String, title: String, value: String) {
        let container = UIView()
        container.heightAnchor.constraint(equalToConstant: 60).isActive = true

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = .systemBlue
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 14)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = UIFont.systemFont(ofSize: 14)
        valueLabel.textColor = .darkGray
        valueLabel.numberOfLines = 0
        valueLabel.translatesAutoresizingMaskIntoConstraints = false

        let textStack = UIStackView(arrangedSubviews: [titleLabel, valueLabel])
        textStack.axis = .vertical
        textStack.spacing = 2
        textStack.translatesAutoresizingMaskIntoConstraints = false

        let divider = UIView()
        divider.backgroundColor = .systemGray5
        divider.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(iconView)
        container.addSubview(textStack)
        container.addSubview(divider)

        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            iconView.centerYAnchor.constraint(equalTo: container.centerYAnchor, constant: -8),
            iconView.widthAnchor.constraint(equalToConstant: 24),
            iconView.heightAnchor.constraint(equalToConstant: 24),

            textStack.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 14),
            textStack.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            textStack.centerYAnchor.constraint(equalTo: container.centerYAnchor, constant: -8),

            divider.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            divider.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            divider.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            divider.heightAnchor.constraint(equalToConstant: 0.5)
        ])

        stackView.addArrangedSubview(container)
    }
}
