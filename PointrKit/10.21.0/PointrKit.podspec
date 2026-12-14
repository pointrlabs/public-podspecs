# frozen_string_literal: true

Pod::Spec.new do |s|
  s.name             = 'PointrKit'
  s.version          = '10.21.0'
  s.summary          = 'Pointr iOS SDK'

  s.homepage         = 'https://github.com/pointrlabs'
  s.license          = { type: 'Apache-2.0' }
  s.authors          = { 'pointrlabs' => 'info@pointrlabs.com' }
  s.homepage         = 'https://www.pointrlabs.com'

  s.description      = <<~DESC
    Pointr iOS SDK. Requires `POINTR_SDK_TOKEN` environment variable to be set.
  DESC

  s.source = { http: "https://pointrapps.blob.core.windows.net/sdk/ios/PointrKit/#{s.version}/PointrKit.zip?#{ENV['POINTR_SDK_TOKEN']}", sha256: "d88395884ef574900c125bd014baf2c72d5b0a4922b2cc89ce0293bced7e4340" }

  s.platform = :ios, '15.0'
  s.swift_versions = ['5.9']

  s.frameworks = %w[
    SystemConfiguration
    CoreBluetooth
    CoreLocation
    AudioToolbox
    CoreMotion
    UIKit
    AVFoundation
  ]
  s.weak_frameworks = %w[
    UserNotifications
  ]

  s.libraries = ['z', 'c++']
  s.vendored_framework = 'PointrKit.xcframework'

  s.dependency 'MapLibre', '~>6.27.0.2'
end
