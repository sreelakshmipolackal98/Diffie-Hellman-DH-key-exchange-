The Alice-Bob demo is a standard walkthrough of the **Diffie-Hellman Key Exchange**. It illustrates how two parties can establish a secret key over a public, monitored channel (like the internet) without an eavesdropper being able to steal it.

The core idea is based on the difficulty of the **Discrete Logarithm Problem**: it is easy to calculate a public key from a private key, but mathematically "impossible" to do the reverse.

---

### 1. The Setup (Public Parameters)

Before they start, Alice and Bob agree on two non-secret numbers:

* ** (Prime Modulus):** A large prime number.
* ** (Generator):** A small number that has a special mathematical relationship with .

---

### 2. The Exchange Process

| Step | Alice's Action | Bob's Action |
| --- | --- | --- |
| **1. Private Key** | Picks a secret number ****. | Picks a secret number ****. |
| **2. Public Key** | Calculates . | Calculates . |
| **3. Exchange** | Sends **** to Bob. | Sends **** to Alice. |
| **4. Compute Secret** | Computes . | Computes . |

---

### 3. Why it Works (The Math)

Even though they performed different calculations, they arrive at the exact same result () because of the rules of exponents:

* Alice calculated:
* Bob calculated:

Since , they now share a secret number that was never sent over the wire!

---

### 4. The Eavesdropper (Eve)

An attacker ("Eve") watching the conversation sees:

* The prime  and generator .
* Alice's public key .
* Bob's public key .

To find the secret , Eve would need to figure out  or . This requires solving  for . In cryptography, this is known as the "Discrete Logarithm Problem," and for very large primes, even the world's fastest supercomputers cannot solve it in a reasonable timeframe.

---

### 5. From Shared Secret to Encryption

Once Alice and Bob have the shared secret (), they don't usually use it directly as a password. Instead:

1. They pass  through a **Hash Function** (like SHA-256).
2. The resulting hash becomes the **Symmetric Key** for algorithms like AES.
3. They can now send encrypted messages to each other securely.

**Would you like me to help you create a specific Swift or C test case to verify this exchange between two simulated users?**
 do{
    try! KeyGenerator.performDiffieHellman(viewModel.inputText)
}catch{
}
