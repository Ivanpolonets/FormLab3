//
//  UserProfile.swift
//  FormLab3
//
//  Клас з полями, що відповідають полям анкети на екрані.
//

import Foundation

final class UserProfile: CustomStringConvertible {
    var firstName: String = ""          // UITextField "Ім'я"
    var lastName: String = ""           // UITextField "Прізвище"
    var email: String = ""              // UITextField "Email"
    var age: Int?                       // UITextField "Вік" (може бути не заповнений)
    var subscribedToNews: Bool = true   // UISwitch "Отримувати новини курсу"
    var favoriteLanguage: String = ""   // UIPickerView "Улюблена мова програмування"

    /// Текстове представлення анкети для виведення в консоль і на екран.
    var description: String {
        """
        Ім'я: \(firstName)
        Прізвище: \(lastName.isEmpty ? "не вказано" : lastName)
        Email: \(email.isEmpty ? "не вказано" : email)
        Вік: \(age.map(String.init) ?? "не вказано")
        Новини курсу: \(subscribedToNews ? "так" : "ні")
        Улюблена мова: \(favoriteLanguage)
        """
    }
}
