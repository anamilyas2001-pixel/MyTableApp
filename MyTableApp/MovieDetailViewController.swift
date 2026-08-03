import UIKit

class MovieDetailViewController: UIViewController {

    var selectedMovie: Movie?

    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var imdbIDLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Movie Detail"

        guard let movie = selectedMovie else { return }

        titleLabel.text = movie.Title
        yearLabel.text = movie.Year
        imdbIDLabel.text = "IMDb ID: \(movie.imdbID)"

        APIService.downloadImage(from: movie.Poster) { image in
            self.posterImageView.image = image
        }

        posterImageView.layer.cornerRadius = 10
        posterImageView.clipsToBounds = true
        posterImageView.contentMode = .scaleAspectFill
    }
}
