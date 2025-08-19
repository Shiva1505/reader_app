//
//  UIImageView+Extension.swift
//  Bookxpert
//
//  Created by Shiva Kaushik on 19/08/25.
//

import UIKit

let imageCache = NSCache<NSString, UIImage>()

extension UIImageView {
    func loadImage(from urlString: String, placeholder: UIImage? = UIImage(systemName: "newspaper")) {
        self.image = placeholder
        
        // Check cache first
        if let cachedImage = imageCache.object(forKey: urlString as NSString) {
            self.image = cachedImage
            return
        }
        
        // If not in cache, download the image
        guard let url = URL(string: urlString) else { return }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let self = self else { return }
            
            if let error = error {
                print("Error loading image: \(error.localizedDescription)")
                return
            }
            
            guard let data = data, let downloadedImage = UIImage(data: data) else { return }
            
            // Cache the image
            imageCache.setObject(downloadedImage, forKey: urlString as NSString)
            
            DispatchQueue.main.async {
                self.image = downloadedImage
            }
        }
        
        task.resume()
    }
}
