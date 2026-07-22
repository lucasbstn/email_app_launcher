#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint email_app_launcher.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'email_app_launcher'
  s.version          = '1.0.0'
  s.summary          = 'List installed email apps and open the one the user picks.'
  s.description      = <<-DESC
List installed email apps and open the one the user picks. No UI included.
                       DESC
  s.homepage         = 'https://github.com/lucasbstn/email_app_launcher'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Lucas Bastien' => 'pilotdevelopper@gmail.com' }

  s.source           = { :path => '.' }
  s.source_files = 'email_app_launcher/Sources/email_app_launcher/**/*'

  # If your plugin requires a privacy manifest, for example if it collects user
  # data, update the PrivacyInfo.xcprivacy file to describe your plugin's
  # privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  # s.resource_bundles = {'email_app_launcher_privacy' => ['email_app_launcher/Sources/email_app_launcher/PrivacyInfo.xcprivacy']}

  s.dependency 'FlutterMacOS'

  s.platform = :osx, '10.11'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
end
