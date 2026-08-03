import UIKit

class MovieViewController: UIViewController {

    @IBOutlet weak var collectionView: UICollectionView!

    var movies: [Movie] = []
    let cellIdentifier = "MovieCell"

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Movies"

        collectionView.delegate = self
        collectionView.dataSource = self

        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.itemSize = CGSize(width: 170, height: 270)
            layout.minimumLineSpacing = 10
            layout.minimumInteritemSpacing = 10
            layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        }

        APIService.searchMovies(query: "Harry") { movies in
            self.movies = movies
            self.collectionView.reloadData()
        }
    }
}

extension MovieViewController: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return movies.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath) as! MovieCell

        let movie = movies[indexPath.item]

        cell.titleLabel.text = movie.Title
        cell.yearLabel.text = movie.Year
        cell.posterImageView.image = UIImage(systemName: "photo")

        APIService.downloadImage(from: movie.Poster) { image in
            if let currentCell = collectionView.cellForItem(at: indexPath) as? MovieCell {
                currentCell.posterImageView.image = image
            }
        }

        return cell
    }
}

extension MovieViewController: UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        let vc = storyboard.instantiateViewController(withIdentifier: "MovieDetailViewController") as! MovieDetailViewController

        vc.selectedMovie = movies[indexPath.item]

        navigationController?.pushViewController(vc, animated: true)
    }
}

extension MovieViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        return CGSize(width: 170, height: 270)
    }
}
func collectionView(_ collectionView: UICollectionView,
                    layout collectionViewLayout: UICollectionViewLayout,
                    sizeForItemAt indexPath: IndexPath) -> CGSize {

    return CGSize(width: 170, height: 270)
}
