Pod::Spec.new do |s|
  s.name             = 'AdaptyAddonKit'
  s.version          = '4.10.0'
  s.summary          = 'Types an addon of the Adapty SDK is built on.'

  s.description      = <<-DESC
The contract between AdaptyUI and the addons that render custom elements of a flow.
                       DESC

  s.homepage         = 'https://adapty.io/'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Adapty' => 'contact@adapty.io' }
  s.source           = { :git => 'https://github.com/adaptyteam/AdaptySDK-AddonKit.git', :tag => s.version.to_s }
  s.documentation_url = 'https://docs.adapty.io'

  s.ios.deployment_target = '15.0'
  s.osx.deployment_target = '12.0'
  s.swift_version    = '6.0'

  s.source_files     = 'ios/Sources/**/*.swift'
end
