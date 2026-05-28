

import UIKit

class MainViewController: UIViewController {
    

    @IBOutlet weak var heightLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    
    @IBOutlet weak var heightSlider: UISlider!
    @IBOutlet weak var weightStepper: UIStepper!
    
    @IBOutlet weak var calculateButton: UIButton!
    
    
    @IBOutlet weak var resultLabel: UILabel!
    
    @IBOutlet weak var resultDescriptionLabel: UILabel!
    
    var height: Int = 170
    var weight: Int = 60
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
     
        heightSlider.value = Float(height)
        weightStepper.value = Double(weight)
        
     renderLabels()
    }
    
    func renderLabels() {
        heightLabel.text = "\(height) cm"
        weightLabel.text = "\(weight) kg"
        
    }
    
    @IBAction func heightChanged(_ sender: Any) {
        height = Int(heightSlider.value)
      renderLabels()
    }
    
    @IBAction func weightChanged(_ sender: Any) {
        weight = Int(weightStepper.value)
     renderLabels()
    }
    
    @IBAction func calculateBMI(_ sender: Any) {
        let height = Float(height)
        let weight = Float(weight)
        
    
        let heightInMeters = height/100
        
        let bmi = weight / pow(heightInMeters, 2)
        
        resultLabel.text = String(format:"%.2f",bmi)
        
        switch (bmi) {
        case ..<18.5:
            resultDescriptionLabel.text = "Underweight"
            resultDescriptionLabel.textColor = UIColor.bmiUnderweight
            resultLabel.textColor
        case 18.5..<25:
            resultDescriptionLabel.text = "Normal weight"
            resultDescriptionLabel.textColor = UIColor.bmiNormalWeight
        case 25..<30:
            resultDescriptionLabel.text = "Overweight"
            resultDescriptionLabel.textColor = UIColor.bmiOverweight
        case 30..<35:
            resultDescriptionLabel.text = "Obesity"
            resultDescriptionLabel.textColor = UIColor.bmiObesity
        default:
            resultDescriptionLabel.text = "Extreme obesity"
            resultDescriptionLabel.textColor = UIColor.bmiExtremeObesity
        }
    }
}

