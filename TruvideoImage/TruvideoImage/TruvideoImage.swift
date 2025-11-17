import Foundation
import TruvideoSdkImage
import CommonCrypto
import UIKit

@objc
final public class TruvideoImageSdk: NSObject {
    
    @objc
    public static let shared = TruvideoImageSdk()
    
    @objc
    func editImage(inputUrl: URL ,outputUrl: URL,viewController: UIViewController,completion: @escaping (_ result: URL?, _ error: Error?) -> Void){
        
        let configuration = TruvideoSdkImageEditorPreset( imageURL: inputUrl,
                                                          output: .files(fileName: inputUrl.absoluteString)
        )
        viewController.presentTruvideoSdkImageEditorView( preset: configuration,
        onComplete: { result in
            let editedImage: UIImage = result.editedImage ?? UIImage()
            if #available(iOS 16.0, *) {
                
                if let editedImageURL: URL = result.editedImageURL ?? URL(filePath: "") as? URL {
                    completion(editedImageURL, nil)
                }else {
                    completion(nil, self.createError("Failed to edit image."))
                }
            }
        })
    }
    
    private func createError(_ message: String, code: Int = -1) -> NSError {
           return NSError(domain: "TruvideoImageSdkError", code: code, userInfo: [NSLocalizedDescriptionKey: message])
       }
}
