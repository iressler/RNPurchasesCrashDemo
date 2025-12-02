//
//  AppDelegate+UI.swift
//  RNPurchasesCrashDemo
//
//  Created by Isaac Ressler on 12/1/25.
//

import Foundation
import React_RCTAppDelegate

@objc extension AppDelegate {
  @objc func setupUI() {
    if bridge == nil {
      // It's null by default, even though it says it's nonnull.
      if (super.window as UIWindow?) == nil {
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.overrideUserInterfaceStyle = .dark
        super.window = window
      }

      bridge = RCTBridge(delegate: self, launchOptions: [:])

      let rootView = createRootView(with: bridge!, moduleName: "RNPurchasesCrashDemo", initProps: [:])
      rootView.backgroundColor = .green

      let viewController = createRootViewController()
      viewController.view = rootView

      let navigationController = UINavigationController()
      navigationController.navigationBar.isHidden = true

      navigationController.setViewControllers([viewController], animated: false)

      window.rootViewController = navigationController
      window.makeKeyAndVisible()
    }
  }

  @objc func setupBackgroundUI() {
    let viewController = UIViewController()
    viewController.view = UIView()
    self.window.rootViewController = viewController
    self.window.makeKeyAndVisible()
  }
}
