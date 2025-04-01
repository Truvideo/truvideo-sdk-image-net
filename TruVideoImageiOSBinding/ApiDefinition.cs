using System;
using Foundation;
using ObjCRuntime;
using UIKit;

namespace TruvideoImageiOS
{

    // @interface TruvideoVideoSdk : NSObject
    [BaseType(typeof(NSObject), Name = "_TtC13TruvideoImage16TruvideoImageSdk")]
    interface TruvideoImageSdk
    {

        [Static]
        [Export("shared", ArgumentSemantic.Strong)]
        TruvideoImageSdk Shared { get; }

        [Export("editImageWithInputUrl:outputUrl:viewController:completion:")]
        void EditImage(NSUrl inputUrl, NSUrl outputUrl, UIViewController viewController,
            Action<NSUrl, NSError> completion);
    }
}
