# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'JAZAN' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Ajeer

pod 'Alamofire'
pod 'SwiftyJSON'
pod 'ReachabilitySwift'
pod 'Kingfisher', '~> 7.2.0'


pod 'Cosmos', '~> 16.0'
pod 'DropDown', '2.3.4'
pod 'JGProgressHUD'
pod "KRProgressHUD"


pod 'PMAlertController', "~> 3.5.0"
pod 'JDStatusBarNotification'


pod 'Firebase/Crashlytics'
pod 'Firebase/Analytics'
pod 'Firebase/Messaging'
pod 'Firebase/Auth'
pod 'Firebase/DynamicLinks'
pod 'Firebase/Core'
pod 'Firebase/Database'
pod 'MessageKit', '~> 3.0.0'

  target 'JAZANTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'JAZANUITests' do
    # Pods for testing
  end

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '11.0'
    end
  end
end

