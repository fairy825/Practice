# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'Practice' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Practice
  pod 'LookinServer', :configurations => ['Debug']
  pod 'Masonry','~>1.0.1'
  pod 'KVOController'
  pod 'pop', '~> 1.0'
  target 'PracticeTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'PracticeUITests' do
    # Pods for testing
  end
  post_install do |installer|
    installer.pods_project.targets.each do |target|
      target.build_configurations.each do |config|
        config.build_settings["IPHONEOS_DEPLOYMENT_TARGET"] = "11.0"
      end
    end
  end
end
