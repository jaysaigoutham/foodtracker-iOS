//
//  ViewController.swift
//  FoodTracker
//
//  Created by GSDC Mobile on 10/18/20.
//

import UIKit

class ViewController: UIViewController, UITextViewDelegate, UITextFieldDelegate, UINavigationControllerDelegate, UIImagePickerControllerDelegate{

    @IBOutlet weak var ImageViewFood: UIImageView!
    @IBOutlet weak var buttonOrder: UIButton!
    @IBOutlet weak var labelOrder: UILabel!
    @IBOutlet weak var textViewFoodName: UITextField!
    
    let orderText: String = "Your order:";
    var imagePicker:UIImagePickerController = UIImagePickerController();
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        textViewFoodName.delegate = self;
        imagePicker.delegate = self;
        
    }

    @IBAction func textViewEditingChanged(_ sender: Any) {
        
        print("type ending...");
        updateOrder();
    }
    @IBAction func textViewEndEditing(_ sender: Any) {
        
        print("type ending...");
        updateOrder();
        
    }
    @IBAction func onImageTapped(_ sender: Any) {
        print("Image tapped...");
        
        textViewFoodName.resignFirstResponder();
        
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary;
        imagePicker.allowsEditing = false
        self.present(imagePicker, animated: true, completion: nil)
        
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        ImageViewFood.image = info[.originalImage] as? UIImage;
        ImageViewFood.backgroundColor = UIColor.clear;
        
        self.dismiss(animated: true, completion: nil);
    }
    
    
    private func updateOrder() {
        labelOrder.text = orderText + textViewFoodName.text! ?? orderText;
    }
    
}

