import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    let cellIdentifier = "PersonCell"
    var people: [Person] = []
    var titles: [Int: String] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
        
        APIService.fetchPeople { people in
            print("People count:", people.count)
            self.people = people
            for i in 0..<people.count {
                self.titles[i] = jobTitles[i % jobTitles.count]
            }
            self.tableView.reloadData()
        }
    }
}

extension ViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return people.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as! PersonCell
        let person = people[indexPath.row]

        cell.nameLabel.text = "\(person.name.first) \(person.name.last)"
        cell.roleLabel.text = titles[indexPath.row]
        cell.personImageView.image = UIImage(systemName: "person.circle.fill")

        APIService.downloadImage(from: person.picture.large) { image in
            if tableView.cellForRow(at: indexPath) == cell {
                cell.personImageView.image = image
            }
        }

        return cell
    }
}

extension ViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let selectedPerson = people[indexPath.row]
        let selectedTitle = titles[indexPath.row] ?? ""
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let detailVC = storyboard.instantiateViewController(withIdentifier: "DetailViewController") as! DetailViewController
        detailVC.selectedPerson = selectedPerson
        detailVC.selectedTitle = selectedTitle
        navigationController?.pushViewController(detailVC, animated: true)
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}
