platform :ios, '12.0'

target 'ShopDemo' do
  use_frameworks!
  pod 'Swinject', '~> 2.9.1'
  pod 'RealmSwift'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
    end
  end
end