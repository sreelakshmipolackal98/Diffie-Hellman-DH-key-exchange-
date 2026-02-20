import Foundation

class PowerGeneration{
    /**
     * Calculates (base^exponent) % mod efficiently using the Square-and-Multiply algorithm.
     * * This is a critical function for Diffie-Hellman and RSA because it allows
     * working with massive exponents without causing memory overflows or taking
     * years to calculate.
     */
    class func pow(_ base: Int, _ exponent: Int, _ mod: Int) -> Int {
        // Start with 1 (the identity element for multiplication)
        var result = 1
        
        // Reduce the base initially to ensure we stay within the modulus range
        var b = base % mod
        
        // We will process the exponent bit by bit (binary exponentiation)
        var e = exponent
        
        while e > 0 {
            // If the current power-of-2 bit is set (exponent is odd)
            if e % 2 == 1 {
                // Multiply the current running base into our result
                // Note: In production, ensure (result * b) doesn't exceed Int.max
                result = (result * b) % mod
            }
            
            // Square the base for the next bit: (b^2, b^4, b^8, b^16...)
            // This is the "Square" part of Square-and-Multiply
            b = (b * b) % mod
            
            // Bit-shift the exponent to the right (same as e / 2)
            // This moves us to the next bit in the binary representation
            e /= 2
        }
        
        return result
    }
    
    class func randomizePrimeModulus()-> Int{
        return generateRandomPrime(in: 1_000_000...10_000_000)
    }
    
    class func generateRandomPrime(in range: ClosedRange<Int>) -> Int {
        while true {
            let candidate = Int.random(in: range)
            if isPrime(candidate) {
                return candidate
            }
        }
    }
    
    //This function checks if a number $n$ is prime. It is much faster than dividing by every
    //number up to the square root(Miller-Rabin).
    //The Miller-Rabin primality test is the industry standard for determining if a large number is prime. It is probabilistic test, meaning it can tell you with near-certainty ($99.9999\%+$) if a number is prime, which is much faster than traditional division methods.
    
    class func isPrime(_ n: Int, iterations: Int = 10) -> Bool {
        if n <= 1 { return false }
        if n <= 3 { return true }
        if n % 2 == 0 { return false }
        
        // Find r and d such that n - 1 = 2^r * d
        var d = n - 1
        var r = 0
        while d % 2 == 0 {
            d /= 2
            r += 1
        }
        
        // Witness loop
        for _ in 0..<iterations {
            let a = Int.random(in: 2...(n - 2))
            var x = power(a, d, n)
            
            if x == 1 || x == n - 1 { continue }
            
            var isComposite = true
            for _ in 0..<r - 1 {
                x = (x * x) % n
                if x == n - 1 {
                    isComposite = false
                    break
                }
            }
            if isComposite { return false }
        }
        return true
    }
    
    // Helper function for Modular Exponentiation: (base^exp) % mod
    class func power(_ base: Int, _ exp: Int, _ mod: Int) -> Int {
        var res = 1
        var b = base % mod
        var e = exp
        while e > 0 {
            if e % 2 == 1 { res = (res * b) % mod }
            e = e >> 1
            b = (b * b) % mod
        }
        return res
    }
    
}
