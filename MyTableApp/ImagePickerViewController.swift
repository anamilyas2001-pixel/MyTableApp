import UIKit

struct ImageItem {
    let image: UIImage
    let fileName: String
}

class ImagePickerViewController: UIViewController {

    @IBOutlet weak var collectionView: UICollectionView!
    
    var imagesArray: [ImageItem] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.dataSource = self
        collectionView.delegate = self
        let loadedImages = ImageStorageManager.shared.loadAllImages()
        imagesArray = loadedImages.map { ImageItem(image: $0.image, fileName: $0.fileName) }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionView.collectionViewLayout.invalidateLayout()
    }
    @IBOutlet weak var lbl_NoDataFound: UILabel!
    @IBOutlet var addImageButtonTapped: UIView!
    @IBAction func addImageButtonTapped(_ sender: UIButton) {
        let actionSheet = UIAlertController(title: "Select Image", message: nil, preferredStyle: .actionSheet)

        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { _ in
            self.openCamera()
        }))
        actionSheet.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { _ in
            self.openGallery()
        }))
        actionSheet.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))

        present(actionSheet, animated: true, completion: nil)
    }

    func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            let picker = UIImagePickerController()
            picker.delegate = self
            picker.sourceType = .camera
            picker.allowsEditing = true
            present(picker, animated: true, completion: nil)
        } else {
            let alert = UIAlertController(title: "Error", message: "Camera not available", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }

    func openGallery() {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        present(picker, animated: true, completion: nil)
    }
}

extension ImagePickerViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        var selectedImage: UIImage?

        if let editedImage = info[.editedImage] as? UIImage {
            selectedImage = editedImage
        } else if let originalImage = info[.originalImage] as? UIImage {
            selectedImage = originalImage
        }

        if let finalImage = selectedImage {
            if let savedFileName = ImageStorageManager.shared.saveImage(finalImage) {
                let newItem = ImageItem(image: finalImage, fileName: savedFileName)
                imagesArray.append(newItem)
                collectionView.reloadData()
            }
        }
        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}

extension ImagePickerViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       // lbl_NoDataFound.isHidden = imagesArray.count > 0 ? true : false
        return imagesArray.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCell", for: indexPath) as! ImageCollectionViewCell
        let item = imagesArray[indexPath.item]
        cell.imageView.image = item.image
        cell.nameLabel.text = item.fileName
        cell.delegate = self
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedItem = imagesArray[indexPath.item]
        
        AppNavigator.shared.present(FullImageViewController.self, identifier: StoryboardIdentifiers.fullImageVC, from: self, fullScreen: true) { vc in
            vc.selectedImage = selectedItem.image
        }
    }
}

extension ImagePickerViewController: ImageCollectionViewCellDelegate {
    func didTapDeleteButton(on cell: ImageCollectionViewCell) {
        guard let indexPath = collectionView.indexPath(for: cell) else { return }
        
        let alert = UIAlertController(title: "Delete Image", message: "Are you sure you want to delete this image?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .destructive, handler: nil))
        
        alert.addAction(UIAlertAction(title: "Yes", style: .default, handler: { _ in
            ImageStorageManager.shared.deleteImage(at: indexPath.item)
            self.imagesArray.remove(at: indexPath.item)
            self.collectionView.deleteItems(at: [indexPath])
        }))
        
        present(alert, animated: true, completion: nil)
    }
}
