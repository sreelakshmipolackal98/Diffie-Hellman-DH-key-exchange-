
import Foundation
import CryptoKit

protocol CaligraphyDelegate{
    func encryptStringWithAESGCM(plaintext: String, keyString: String) -> String?
    func decryptStringWithAESGCM(base64Ciphertext: String, keyString: String) -> String?
    func generateMD5Hash(from input: String) -> String
}

class Caligraphy : CaligraphyDelegate{
    func encryptStringWithAESGCM(plaintext: String, keyString: String) -> String? {
        guard let keyData = keyString.data(using: .utf8), keyData.count == 32 else {
            print("Error: Key must be exactly 32 bytes for AES-256  current count -- \(keyString.data(using: .utf8)!.count)")
            return nil
        }
        
        let key = SymmetricKey(data: keyData)
        guard let dataToEncrypt = plaintext.data(using: .utf8) else {
            return nil
        }
        do {
            // AES-GCM seal automatically generates a secure nonce (IV)
            let sealedBox = try AES.GCM.seal(dataToEncrypt, using: key)
            // Convert the combined data (nonce + ciphertext + authentication tag) to a Base64 string for storage/transfer
            return sealedBox.combined?.base64EncodedString()
        } catch {
            print("Encryption error: \(error)")
            return nil
        }
    }
    
    func decryptStringWithAESGCM(base64Ciphertext: String, keyString: String) -> String? {
        guard let keyData = keyString.data(using: .utf8), keyData.count == 32 else {
            print("Error: Key must be exactly 32 bytes for AES-256")
            return nil
        }
        let key = SymmetricKey(data: keyData)
        guard let encryptedData = Data(base64Encoded: base64Ciphertext) else {
            return nil
        }
        do {
            // Open the sealed box, automatically verifying authenticity and decrypting
            let sealedBox = try AES.GCM.SealedBox(combined: encryptedData)
            let decryptedData = try AES.GCM.open(sealedBox, using: key)
            return String(data: decryptedData, encoding: .utf8)
        } catch {
            print("Decryption error: \(error)")
            return nil
        }
    }
    
    func generateMD5Hash(from input: String) -> String {
        let data = Data(input.utf8)
        let digest = Insecure.MD5.hash(data: data)
        // Convert the digest to a Hex string
        return digest.map { String(format: "%02hhx", $0) }.joined()
    }
}
