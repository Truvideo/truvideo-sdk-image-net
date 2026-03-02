import Foundation
import TruvideoSdkImage
import CommonCrypto
import UIKit
 
@objc
final public class TruvideoImageSdk: NSObject {
    
    @objc
    public static let shared = TruvideoImageSdk()
    
    @objc
    func editImage(
        inputUrl: URL,
        outputUrl: URL,
        viewController: UIViewController,
        completion: @escaping (_ result: URL?, _ error: Error?) -> Void
    ) {
 
        let configuration = TruvideoSdkImageEditorPreset(
            imageURL: inputUrl,
            output: .files(fileName: outputUrl.lastPathComponent)
        )
 
        viewController.presentTruvideoSdkImageEditorView(
            preset: configuration,
            onComplete: { result in
                completion(result.editedImageURL,nil)
            }
        )
    }
 
    private func createError(_ message: String, code: Int = -1) -> NSError {
           return NSError(domain: "TruvideoImageSdkError", code: code, userInfo: [NSLocalizedDescriptionKey: message])
       }
}