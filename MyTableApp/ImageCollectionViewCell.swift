import UIKit
protocol ImageCollectionViewCellDelegate:AnyObject {
    func didTapDeleteButton(on cell: ImageCollectionViewCell)
}
class ImageCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var nameLabel: UILabel!
    weak var delegate: ImageCollectionViewCellDelegate?
    override func awakeFromNib() {
        super.awakeFromNib()
        imageView.layer.cornerRadius = 8
        imageView.layer.masksToBounds = true
    }
    @IBAction func deleteButtonTapped(_ sender: UIButton) {
        delegate?.didTapDeleteButton(on: self)
    }
}
