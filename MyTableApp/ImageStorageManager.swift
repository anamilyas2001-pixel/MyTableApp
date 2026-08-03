import UIKit

class ImageStorageManager {
    
    static let shared = ImageStorageManager()
    private let userDefaultsKey = "savedImageFileNames"
    
    private init() {}
    
    private func getDocumentsDirectory() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0]
    }
    
    func saveImage(_ image: UIImage) -> String? {
        let fileName = UUID().uuidString + ".jpg" // rendom name
        let fileURL = getDocumentsDirectory().appendingPathComponent(fileName)
        
        guard let data = image.jpegData(compressionQuality: 0.8) else { return nil }
        
        do {
            try data.write(to: fileURL)
            addFileNameToUserDefaults(fileName)
            return fileName
        } catch {
            print("Error saving image: \(error)")
            return nil
        }
    }
    
    func loadAllImages() -> [(image: UIImage, fileName: String)] {
        let fileNames = getFileNamesFromUserDefaults()
        var images: [(image: UIImage, fileName: String)] = []
        
        for fileName in fileNames {
            let fileURL = getDocumentsDirectory().appendingPathComponent(fileName)
            if let image = UIImage(contentsOfFile: fileURL.path) {
                images.append((image: image, fileName: fileName))
            }
        }
        return images
    }
    func deleteImage(at index: Int) {
        var fileNames = getFileNamesFromUserDefaults()
        guard index < fileNames.count else { return }
        
        let fileName = fileNames[index]
        let fileURL = getDocumentsDirectory().appendingPathComponent(fileName)
        
        do {
            try FileManager.default.removeItem(at: fileURL)
        } catch {
            print("Error deleting image: \(error)")
        }
        
        fileNames.remove(at: index)
        saveFileNamesToUserDefaults(fileNames)
    }
    
    private func addFileNameToUserDefaults(_ fileName: String) {
        var fileNames = getFileNamesFromUserDefaults()
        fileNames.append(fileName)
        saveFileNamesToUserDefaults(fileNames)
    }
    
    private func getFileNamesFromUserDefaults() -> [String] {
        return UserDefaults.standard.stringArray(forKey: userDefaultsKey) ?? []
    }
    
    private func saveFileNamesToUserDefaults(_ fileNames: [String]) {
        UserDefaults.standard.set(fileNames, forKey: userDefaultsKey)
    }
}
