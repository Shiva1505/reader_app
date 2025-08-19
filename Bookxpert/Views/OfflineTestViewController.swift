//
//  OfflineTestViewController.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import UIKit

class OfflineTestViewController: UIViewController {
    
    // MARK: - Properties
    
    private let viewModel = ArticleViewModel()
    private let offlineHelper = OfflineTestHelper.shared
    private let modeSwitcher = OfflineModeSwitcher.shared
    
    // MARK: - UI Components
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16)
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let toggleOfflineModeButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Enable Offline Mode", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        return button
    }()
    
    private let clearCacheButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Clear Cache", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.backgroundColor = .systemRed
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        return button
    }()
    
    private let populateSampleDataButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Add Sample Data", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        return button
    }()
    
    private let testFetchButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Test Fetch Articles", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.backgroundColor = .systemOrange
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        return button
    }()
    
    private let returnToAppButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Return to App", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.backgroundColor = .systemPurple
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        return button
    }()
    
    private let toggleLaunchModeButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.backgroundColor = .systemIndigo
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        return button
    }()
    
    // MARK: - State
    
    private var isOfflineModeEnabled = false
    
    // MARK: - Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }
    
    // MARK: - Setup Methods
    
    private func setupUI() {
        title = "Offline Test"
        view.backgroundColor = .systemBackground
        
        // Add subviews
        view.addSubview(statusLabel)
        view.addSubview(toggleOfflineModeButton)
        view.addSubview(clearCacheButton)
        view.addSubview(populateSampleDataButton)
        view.addSubview(testFetchButton)
        view.addSubview(returnToAppButton)
        view.addSubview(toggleLaunchModeButton)
        
        // Setup constraints
        NSLayoutConstraint.activate([
            statusLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            statusLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            statusLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            toggleOfflineModeButton.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 40),
            toggleOfflineModeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            toggleOfflineModeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            toggleOfflineModeButton.heightAnchor.constraint(equalToConstant: 44),
            
            clearCacheButton.topAnchor.constraint(equalTo: toggleOfflineModeButton.bottomAnchor, constant: 20),
            clearCacheButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            clearCacheButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            clearCacheButton.heightAnchor.constraint(equalToConstant: 44),
            
            populateSampleDataButton.topAnchor.constraint(equalTo: clearCacheButton.bottomAnchor, constant: 20),
            populateSampleDataButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            populateSampleDataButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            populateSampleDataButton.heightAnchor.constraint(equalToConstant: 44),
            
            testFetchButton.topAnchor.constraint(equalTo: populateSampleDataButton.bottomAnchor, constant: 20),
            testFetchButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            testFetchButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            testFetchButton.heightAnchor.constraint(equalToConstant: 44),
            
            returnToAppButton.topAnchor.constraint(equalTo: testFetchButton.bottomAnchor, constant: 40),
            returnToAppButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            returnToAppButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            returnToAppButton.heightAnchor.constraint(equalToConstant: 44),
            
            toggleLaunchModeButton.topAnchor.constraint(equalTo: returnToAppButton.bottomAnchor, constant: 20),
            toggleLaunchModeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            toggleLaunchModeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            toggleLaunchModeButton.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        // Add actions to buttons
        toggleOfflineModeButton.addTarget(self, action: #selector(toggleOfflineMode), for: .touchUpInside)
        clearCacheButton.addTarget(self, action: #selector(clearCache), for: .touchUpInside)
        populateSampleDataButton.addTarget(self, action: #selector(populateSampleData), for: .touchUpInside)
        testFetchButton.addTarget(self, action: #selector(testFetch), for: .touchUpInside)
        returnToAppButton.addTarget(self, action: #selector(returnToApp), for: .touchUpInside)
        toggleLaunchModeButton.addTarget(self, action: #selector(toggleLaunchMode), for: .touchUpInside)
        
        updateStatusLabel()
        updateLaunchModeButton()
    }
    
    private func setupBindings() {
        viewModel.onArticlesUpdated = { [weak self] in
            DispatchQueue.main.async {
                self?.updateStatusLabel()
                self?.showArticleCountAlert()
            }
        }
        
        viewModel.onErrorOccurred = { [weak self] errorMessage in
            DispatchQueue.main.async {
                self?.showErrorAlert(message: errorMessage)
            }
        }
    }
    
    // MARK: - Actions
    
    @objc private func toggleOfflineMode() {
        isOfflineModeEnabled = !isOfflineModeEnabled
        
        if isOfflineModeEnabled {
            offlineHelper.enableOfflineMode()
            toggleOfflineModeButton.setTitle("Disable Offline Mode", for: .normal)
            toggleOfflineModeButton.backgroundColor = .systemGray
        } else {
            offlineHelper.disableOfflineMode()
            toggleOfflineModeButton.setTitle("Enable Offline Mode", for: .normal)
            toggleOfflineModeButton.backgroundColor = .systemBlue
        }
        
        updateStatusLabel()
    }
    
    @objc private func clearCache() {
        offlineHelper.clearArticleCache()
        updateStatusLabel()
        showAlert(title: "Cache Cleared", message: "All cached articles have been removed.")
    }
    
    @objc private func populateSampleData() {
        offlineHelper.populateSampleArticles()
        updateStatusLabel()
        showAlert(title: "Sample Data Added", message: "Sample articles have been added to the cache.")
    }
    
    @objc private func testFetch() {
        viewModel.fetchArticles(forceRefresh: true)
    }
    
    @objc private func returnToApp() {
        // Ensure offline mode is disabled before returning
        if isOfflineModeEnabled {
            offlineHelper.disableOfflineMode()
        }
        
        // Return to the main app flow
        let articleListVC = ArticleListViewController()
        let navigationController = UINavigationController(rootViewController: articleListVC)
        navigationController.modalPresentationStyle = .fullScreen
        present(navigationController, animated: true)
    }
    
    @objc private func toggleLaunchMode() {
        modeSwitcher.toggleOfflineTestModeOnNextLaunch()
        updateLaunchModeButton()
        updateStatusLabel()
        
        let newStatus = modeSwitcher.isOfflineTestModeEnabled ? "enabled" : "disabled"
        showAlert(title: "Launch Mode Updated", message: "Test mode will be \(newStatus) on next app launch.")
    }
    
    // MARK: - Helper Methods
    
    private func updateStatusLabel() {
        let cachedArticleCount = StorageService.shared.fetchAllArticles().count
        
        statusLabel.text = "Status:\n" +
            "Offline Mode: \(isOfflineModeEnabled ? "Enabled" : "Disabled")\n" +
            "Launch in Test Mode: \(modeSwitcher.isOfflineTestModeEnabled ? "Enabled" : "Disabled")\n" +
            "Cached Articles: \(cachedArticleCount)"
    }
    
    private func updateLaunchModeButton() {
        if modeSwitcher.isOfflineTestModeEnabled {
            toggleLaunchModeButton.setTitle("Disable Test Mode on Next Launch", for: .normal)
            toggleLaunchModeButton.backgroundColor = .systemGray
        } else {
            toggleLaunchModeButton.setTitle("Enable Test Mode on Next Launch", for: .normal)
            toggleLaunchModeButton.backgroundColor = .systemIndigo
        }
    }
    
    private func showArticleCountAlert() {
        let count = viewModel.articles.count
        showAlert(title: "Articles Fetched", message: "Successfully fetched \(count) articles.")
    }
    
    private func showErrorAlert(message: String) {
        showAlert(title: "Error", message: message)
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
