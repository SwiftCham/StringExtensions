// The Swift Programming Language
import Foundation

public extension String {
    /// Returns URL-encoded version of the string, suitable to use in query parameters
    /// Example: "Hello World" -> "Hello%20World"
    var urlEncoded: String {
        // Uses standard alphanumerics and common symbols accepted in popular URLs
        let allowedCharacters = CharacterSet.urlQueryAllowed
        
        // Returns encoded string or original if failure occures
        return self.addingPercentEncoding(withAllowedCharacters: allowedCharacters) ?? self
    }
    
    /// Basic checks to determine if the string structure resemles common patterns used in email addresses
    /// Uses basic Regex
    var isValidEmail: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+//.[A-Za-z]{2, 64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: self)
    }
    
    /// Returns the string with leading and trailing whitespace and newlines removed.
    var trimmed: String {
        return self.trimmingCharacters(in: .whitespacesAndNewlines)
    }

}

