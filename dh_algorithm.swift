import CryptoKit
import Foundation


class RandomKeyGeneration{
    class func generate() -> (Int,Int){
        // Use Int for primes and keys
        let p = PowerGeneration.randomizePrimeModulus() // Prime modulus
        let g = Int.random(in: 2...p-1) // Base/generator
        return (p,g)
    }
}

class KeyGenerator{
    class func performDiffieHellman(_ text :String) throws {
        // 1. Initialize the helper class for hashing and AES encryption/decryption
        let encryptDecrypt = Caligraphy()

        // 2. Generate the "Public Parameters" (p = Prime Modulus, g = Generator/Base)
        // These are not secret and can be known by anyone (even hackers).
        let (p,g) = RandomKeyGeneration.generate()

        // --- ALICE'S SIDE ---
        // 3. Alice picks a random private number 'a' (kept secret)
        let alicePrivateKey = Int.random(in: 2...p-2)

        // 4. Alice calculates her Public Key: A = (g ^ a) mod p
        // She sends this 'alicePublicKey' to Bob openly.
        let alicePublicKey = PowerGeneration.pow(g, alicePrivateKey, p)

        // --- BOB'S SIDE ---
        // 5. Bob picks his own random private number 'b' (kept secret)
        let bobPrivateKey = Int.random(in: 2...p-2)

        // 6. Bob calculates his Public Key: B = (g ^ b) mod p
        // He sends this 'bobPublicKey' to Alice openly.
        let bobPublicKey = PowerGeneration.pow(g, bobPrivateKey, p)

        // --- THE MAGIC: SHARED SECRET DERIVATION ---
        // 7. Alice takes Bob's public key and her private key to get the secret: (B ^ a) mod p
        let aliceSharedSecret = PowerGeneration.pow(bobPublicKey, alicePrivateKey, p)

        // 8. Bob takes Alice's public key and his private key to get the secret: (A ^ b) mod p
        // Mathematically, both calculations result in the exact same number.
        let bobSharedSecret = PowerGeneration.pow(alicePublicKey, bobPrivateKey, p)

        // --- PREPARING THE SYMMETRIC KEY ---
        // 9. Convert the shared integer secret into a 128-bit hash (MD5) to use as an AES key.
        // Since the secrets are identical, these two hashes will be identical.
        let keyFromHash = encryptDecrypt.generateMD5Hash(from: "\(aliceSharedSecret)")
        let keyFromHash2 = encryptDecrypt.generateMD5Hash(from: "\(bobSharedSecret)")

        // --- ENCRYPTION & DECRYPTION ---
        // 10. Alice encrypts the message using her version of the key.
        // AES-GCM is used here, which provides both privacy and data integrity.
        let value = encryptDecrypt.encryptStringWithAESGCM(plaintext: text, keyString: "\(keyFromHash)")
        print("Encrypted String: \(value!)")

        // 11. Bob decrypts the message using his version of the key.
        // If the DH exchange worked, his key matches Alice's, and the text is revealed.
        let decrypt = encryptDecrypt.decryptStringWithAESGCM(base64Ciphertext: value!, keyString: "\(keyFromHash2)")
        print("Decrypted Message: \(decrypt!)")
    }
}

