//
//  ViewController.swift
//  FormLab3
//
//  Контролер екрана анкети. Усі елементи інтерфейсу зверстані в Main.storyboard
//  і під'єднані сюди через @IBOutlet та @IBAction.
//

import UIKit

final class ViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {

    // MARK: - Outlets (зв'язки з елементами Storyboard)
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var firstNameField: UITextField!
    @IBOutlet weak var lastNameField: UITextField!
    @IBOutlet weak var emailField: UITextField!
    @IBOutlet weak var ageField: UITextField!
    @IBOutlet weak var newsletterSwitch: UISwitch!
    @IBOutlet weak var languagePicker: UIPickerView!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var resultLabel: UILabel!

    // Варіанти для PickerView
    private let languages = ["Swift", "Kotlin", "Python", "Java", "C#", "JavaScript", "C++"]

    // Об'єкт класу, у який заносяться дані з форми
    private let profile = UserProfile()

    // MARK: - Життєвий цикл
    override func viewDidLoad() {
        super.viewDidLoad()

        // Стиль кнопки: заповнена (iOS 15+)
        var config = UIButton.Configuration.filled()
        config.title = "Зберегти анкету"
        config.cornerStyle = .large
        saveButton.configuration = config

        // Ховаємо клавіатуру при натисканні поза полями вводу
        let tap = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing(_:)))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    // MARK: - UIPickerViewDataSource
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        languages.count
    }

    // MARK: - UIPickerViewDelegate
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        languages[row]
    }

    // MARK: - Actions
    /// Натискання кнопки: переносимо дані з полів форми у поля класу і виводимо в консоль.
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        view.endEditing(true)

        let firstName = (firstNameField.text ?? "").trimmingCharacters(in: .whitespaces)
        guard !firstName.isEmpty else {
            showAlert(title: "Анкету не збережено", message: "Будь ласка, введіть ім'я.")
            return
        }

        // Заносимо дані з полів форми у відповідні поля класу
        profile.firstName = firstName
        profile.lastName = lastNameField.text ?? ""
        profile.email = emailField.text ?? ""
        profile.age = Int(ageField.text ?? "")
        profile.subscribedToNews = newsletterSwitch.isOn
        profile.favoriteLanguage = languages[languagePicker.selectedRow(inComponent: 0)]

        // Виведення в консоль
        print("=== Анкета користувача ===")
        print(profile)
        NSLog("Анкета збережена:\n%@", profile.description)

        // Дублюємо результат на екрані
        resultLabel.text = profile.description
        showAlert(title: "Анкету збережено", message: profile.description)
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
