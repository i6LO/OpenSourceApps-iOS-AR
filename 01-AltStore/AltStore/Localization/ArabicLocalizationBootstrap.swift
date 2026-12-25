//
//  ArabicLocalizationBootstrap.swift
//  AltStore
//
//  Handles default Arabic localization bootstrap, English language switching,
//  RTL/LTR semantic layout direction, and Cairo typography for Arabic UI chrome.
//

import UIKit

enum AppLanguage: String, CaseIterable
{
    case arabic = "ar"
    case english = "en"
    
    var displayName: String
    {
        switch self
        {
        case .arabic: return "العربية"
        case .english: return "English"
        }
    }
    
    var appleLanguages: [String]
    {
        switch self
        {
        case .arabic: return ["ar", "en"]
        case .english: return ["en", "ar"]
        }
    }
    
    var semanticContentAttribute: UISemanticContentAttribute
    {
        switch self
        {
        case .arabic: return .forceRightToLeft
        case .english: return .forceLeftToRight
        }
    }
}

extension UIFont
{
    static func cairo(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont
    {
        let fontName: String
        switch weight
        {
        case .bold, .heavy, .black:
            fontName = "Cairo-Bold"
        case .semibold:
            fontName = "Cairo-SemiBold"
        case .medium:
            fontName = "Cairo-Medium"
        default:
            fontName = "Cairo-Regular"
        }
        
        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
    }
    
    static func cairo(forTextStyle style: UIFont.TextStyle, weight: UIFont.Weight = .regular) -> UIFont
    {
        let baseDescriptor = UIFontDescriptor.preferredFontDescriptor(withTextStyle: style)
        let baseFont = UIFont.cairo(size: baseDescriptor.pointSize, weight: weight)
        return UIFontMetrics(forTextStyle: style).scaledFont(for: baseFont)
    }
}

enum ArabicLocalizationBootstrap
{
    private static let preferredLanguageKey = "com.altstore.preferredAppLanguage"
    private static let didBootstrapKey = "com.altstore.didBootstrapDefaultArabic"
    private static let appleLanguagesKey = "AppleLanguages"
    
    static var currentLanguage: AppLanguage
    {
        if let saved = UserDefaults.standard.string(forKey: self.preferredLanguageKey),
           let language = AppLanguage(rawValue: saved)
        {
            return language
        }
        
        if let first = (UserDefaults.standard.array(forKey: self.appleLanguagesKey) as? [String])?.first,
           first.lowercased().hasPrefix("en")
        {
            return .english
        }
        
        return .arabic
    }
    
    static var isArabicActive: Bool
    {
        return self.currentLanguage == .arabic
    }
    
    /// Defaults AppleLanguages to ["ar", "en"] on first launch unless the user
    /// has already explicitly selected a language in-app.
    static func configureDefaultLanguageIfNeeded()
    {
        let defaults = UserDefaults.standard
        
        if let saved = defaults.string(forKey: self.preferredLanguageKey),
           let language = AppLanguage(rawValue: saved)
        {
            defaults.set(language.appleLanguages, forKey: self.appleLanguagesKey)
        }
        else if !defaults.bool(forKey: self.didBootstrapKey)
        {
            defaults.set(AppLanguage.arabic.rawValue, forKey: self.preferredLanguageKey)
            defaults.set(AppLanguage.arabic.appleLanguages, forKey: self.appleLanguagesKey)
            defaults.set(true, forKey: self.didBootstrapKey)
        }
        
        defaults.synchronize()
    }
    
    static func setLanguage(_ language: AppLanguage)
    {
        let defaults = UserDefaults.standard
        defaults.set(language.rawValue, forKey: self.preferredLanguageKey)
        defaults.set(language.appleLanguages, forKey: self.appleLanguagesKey)
        defaults.set(true, forKey: self.didBootstrapKey)
        defaults.synchronize()
        
        self.applyAppearance()
        self.applySemanticDirectionToConnectedWindows()
    }
    
    static func applyAppearance()
    {
        let direction = self.currentLanguage.semanticContentAttribute
        
        UIView.appearance().semanticContentAttribute = direction
        UINavigationBar.appearance().semanticContentAttribute = direction
        UITabBar.appearance().semanticContentAttribute = direction
        UISearchBar.appearance().semanticContentAttribute = direction
        
        if self.isArabicActive
        {
            let titleFont = UIFont.cairo(size: 17, weight: .bold)
            let largeTitleFont = UIFont.cairo(size: 32, weight: .bold)
            let tabBarFont = UIFont.cairo(size: 10, weight: .medium)
            let barButtonFont = UIFont.cairo(size: 17, weight: .medium)
            
            UINavigationBar.appearance().titleTextAttributes = [
                .font: titleFont
            ]
            UINavigationBar.appearance().largeTitleTextAttributes = [
                .font: largeTitleFont
            ]
            
            UITabBarItem.appearance().setTitleTextAttributes([.font: tabBarFont], for: .normal)
            UITabBarItem.appearance().setTitleTextAttributes([.font: tabBarFont], for: .selected)
            
            UIBarButtonItem.appearance().setTitleTextAttributes([.font: barButtonFont], for: .normal)
            UIBarButtonItem.appearance().setTitleTextAttributes([.font: barButtonFont], for: .highlighted)
        }
        else
        {
            UINavigationBar.appearance().titleTextAttributes = nil
            UINavigationBar.appearance().largeTitleTextAttributes = nil
            
            UITabBarItem.appearance().setTitleTextAttributes(nil, for: .normal)
            UITabBarItem.appearance().setTitleTextAttributes(nil, for: .selected)
            
            UIBarButtonItem.appearance().setTitleTextAttributes(nil, for: .normal)
            UIBarButtonItem.appearance().setTitleTextAttributes(nil, for: .highlighted)
        }
    }
    
    static func applyCairoNavigationBarAppearance(to appearance: UINavigationBarAppearance)
    {
        guard self.isArabicActive else { return }
        
        var titleAttributes = appearance.titleTextAttributes
        titleAttributes[.font] = UIFont.cairo(size: 17, weight: .bold)
        appearance.titleTextAttributes = titleAttributes
        
        var largeTitleAttributes = appearance.largeTitleTextAttributes
        largeTitleAttributes[.font] = UIFont.cairo(size: 32, weight: .bold)
        appearance.largeTitleTextAttributes = largeTitleAttributes
    }
    
    static func applySemanticDirection(to window: UIWindow?)
    {
        window?.semanticContentAttribute = self.currentLanguage.semanticContentAttribute
    }
    
    private static func applySemanticDirectionToConnectedWindows()
    {
        let direction = self.currentLanguage.semanticContentAttribute
        for scene in UIApplication.shared.connectedScenes
        {
            guard let windowScene = scene as? UIWindowScene else { continue }
            for window in windowScene.windows
            {
                window.semanticContentAttribute = direction
            }
        }
    }
    
    private static func localizedString(_ key: String, language: AppLanguage? = nil) -> String
    {
        let targetLanguage = language ?? self.currentLanguage
        if let path = Bundle.main.path(forResource: targetLanguage.rawValue, ofType: "lproj"),
           let bundle = Bundle(path: path)
        {
            let value = bundle.localizedString(forKey: key, value: nil, table: nil)
            if value != key
            {
                return value
            }
        }
        return NSLocalizedString(key, comment: "")
    }
    
    static func makeLanguageSwitcherBarButtonItem(presenter: UIViewController) -> UIBarButtonItem
    {
        let buttonItem = UIBarButtonItem(
            image: UIImage(systemName: "globe"),
            menu: self.makeLanguageMenu(presenter: presenter)
        )
        buttonItem.tintColor = .white
        buttonItem.accessibilityLabel = self.localizedString("altstore.language.accessibility")
        return buttonItem
    }
    
    static func makeLanguageMenu(presenter: UIViewController) -> UIMenu
    {
        let current = self.currentLanguage
        let title = self.localizedString("altstore.language.menuTitle")
        
        let actions = AppLanguage.allCases.map { language in
            UIAction(
                title: language.displayName,
                state: language == current ? .on : .off
            ) { [weak presenter] _ in
                guard language != self.currentLanguage else { return }
                
                self.setLanguage(language)
                
                if let presenter
                {
                    presenter.navigationItem.rightBarButtonItem = self.makeLanguageSwitcherBarButtonItem(presenter: presenter)
                    
                    let alertTitle = self.localizedString("altstore.language.changedTitle", language: language)
                    let alertMessage = self.localizedString("altstore.language.changedMessage", language: language)
                    let okTitle = self.localizedString("altstore.language.ok", language: language)
                    
                    let alert = UIAlertController(title: alertTitle, message: alertMessage, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: okTitle, style: .default))
                    presenter.present(alert, animated: true)
                }
            }
        }
        
        return UIMenu(title: title, options: .displayInline, children: actions)
    }
}

/// Safely inspects the app bundle's embedded provisioning profile entitlements at runtime so
/// personally signed builds (e.g., via Hema Store or ESign) never crash when Apple-restricted
/// entitlements like CloudKit containers or EU MarketplaceKit are absent.
enum RuntimeEntitlements
{
    private static let cachedEntitlements: [String: Any] = {
        #if targetEnvironment(simulator)
        return [:]
        #else
        guard let profileURL = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
              let profileData = try? Data(contentsOf: profileURL),
              let profileString = String(data: profileData, encoding: .isoLatin1),
              let startRange = profileString.range(of: "<plist"),
              let endRange = profileString.range(of: "</plist>")
        else
        {
            return [:]
        }
        
        let plistString = String(profileString[startRange.lowerBound..<endRange.upperBound])
        guard let plistData = plistString.data(using: .utf8),
              let plist = try? PropertyListSerialization.propertyList(from: plistData, options: [], format: nil) as? [String: Any],
              let entitlements = plist["Entitlements"] as? [String: Any]
        else
        {
            return [:]
        }
        
        return entitlements
        #endif
    }()
    
    static var hasMarketplaceEntitlement: Bool
    {
        return (self.cachedEntitlements["com.apple.developer.marketplace.app-installation"] as? Bool) == true
    }
    
    static func hasCloudKitContainer(_ identifier: String) -> Bool
    {
        guard let containers = self.cachedEntitlements["com.apple.developer.icloud-container-identifiers"] as? [String] else {
            return false
        }
        return containers.contains(identifier)
    }
}
