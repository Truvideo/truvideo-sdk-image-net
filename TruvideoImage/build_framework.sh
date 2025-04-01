xcodebuild archive -scheme "TruvideoImage" -destination generic/platform=iOS -archivePath "archives/TruvideoImage_iOS" -derivedDataPath "$PWD/derivedData" -clonedSourcePackagesDirPath "$HOME/Library/Developer/Xcode/DerivedData/$XCODE_SCHEME" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES

xcodebuild archive -scheme "TruvideoImage" -destination "generic/platform=iOS Simulator" -archivePath "archives/TruvideoImage_iOS_Simulator" -derivedDataPath "$PWD/derivedData" -clonedSourcePackagesDirPath "$HOME/Library/Developer/Xcode/DerivedData/$XCODE_SCHEME" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES

xcodebuild -create-xcframework -framework archives/TruvideoImage_iOS.xcarchive/Products/Library/Frameworks/TruvideoImage.framework -framework archives/TruvideoImage_iOS_Simulator.xcarchive/Products/Library/Frameworks/TruvideoImage.framework -output TruvideoImage.xcframework

