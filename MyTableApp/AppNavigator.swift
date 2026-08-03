import UIKit

/// Handles all screen-to-screen navigation without storyboard segues.
final class AppNavigator {
    
    static let shared = AppNavigator()
    private init() {}
    
    private var mainStoryboard: UIStoryboard {
        UIStoryboard(name: StoryboardIdentifiers.mainStoryboard, bundle: nil)
    }
    
    /// Pushes a new screen onto the navigation stack.
    func push<T: UIViewController>(
        _ viewControllerType: T.Type,
        identifier: String,
        from currentVC: UIViewController,
        configure: ((T) -> Void)? = nil
    ) {
        guard let destination = instantiate(viewControllerType, identifier: identifier) else { return }
        
        guard let navController = currentVC.navigationController else {
            assertionFailure("⚠️ \(currentVC) has no navigation controller. Cannot push \(identifier).")
            return
        }
        
        configure?(destination)
        navController.pushViewController(destination, animated: true)
    }
    
    /// Presents a new screen modally.
    func present<T: UIViewController>(
        _ viewControllerType: T.Type,
        identifier: String,
        from currentVC: UIViewController,
        fullScreen: Bool = false,
        configure: ((T) -> Void)? = nil
    ) {
        guard let destination = instantiate(viewControllerType, identifier: identifier) else { return }
        
        configure?(destination)
        destination.modalPresentationStyle = fullScreen ? .fullScreen : .automatic
        currentVC.present(destination, animated: true)
    }
    
    /// Instantiates a view controller from the storyboard and safely casts it.
    private func instantiate<T: UIViewController>(_ viewControllerType: T.Type, identifier: String) -> T? {
        let rawVC = mainStoryboard.instantiateViewController(withIdentifier: identifier)
        
        guard let typedVC = rawVC as? T else {
            assertionFailure("""
                ❌ Failed to cast view controller.
                Identifier: \(identifier)
                Expected type: \(T.self)
                Actual type: \(type(of: rawVC))
                → Check that the Storyboard ID matches exactly, and that the Class is set correctly in Identity Inspector.
                """)
            return nil
        }
        
        return typedVC
    }
}
