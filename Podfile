platform :ios, '15.0'

target 'WebPg' do
  use_frameworks!

  pod 'Alamofire'
  pod 'SwiftyOnboard'
  pod 'TransitionButton'
  pod 'SVProgressHUD'
  pod 'Firebase/Core'
  pod 'Firebase/Messaging'
  pod 'Firebase/Analytics'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
    end
  end
end

