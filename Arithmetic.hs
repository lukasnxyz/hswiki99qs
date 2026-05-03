import Asserts (assert)

-- problem 31
-- Determine whether a given integer number is prime.
isPrime = undefined

-- problem 32
-- Determine the greatest common divisor of two positive integer numbers.
myGCD = undefined

-- problem 33
-- Determine whether two positive integer numbers are coprime.
coprime = undefined

-- problem 34
-- Calculate Euler's totient function phi(m).
totient = undefined

-- problem 35
-- Determine the prime factors of a given positive integer.
primeFactors = undefined

-- problem 36
-- Determine the prime factors and their multiplicities of a given positive integer.
prime_factors_mult = undefined

-- problem 39
-- A list of prime numbers in a given range.
primesR = undefined

-- problem 40
-- Goldbach's conjecture.
goldbach = undefined

-- problem 41
-- A list of even numbers and their Goldbach compositions in a given range.
goldbachList = undefined

-- problem 41
-- A list of even numbers and their Goldbach compositions in a given range with a lower prime limit.
goldbachList' = undefined

main :: IO ()
main = do
  assert "isPrime 7" True (isPrime 7)

  assert "myGCD examples" [9,3,3] [myGCD 36 63, myGCD (-3) (-6), myGCD (-3) 6]

  assert "coprime 35 64" True (coprime 35 64)

  assert "totient 10" 4 (totient 10)

  assert "primeFactors 315" [3,3,5,7] (primeFactors 315)

  assert "prime_factors_mult 315" [(3,2),(5,1),(7,1)] (prime_factors_mult 315)

  assert "primesR 10 20" [11,13,17,19] (primesR 10 20)

  assert "goldbach 28" (5,23) (goldbach 28)

  assert
    "goldbachList 9 20"
    [(3,7),(5,7),(3,11),(3,13),(5,13),(3,17)]
    (goldbachList 9 20)

  assert
    "goldbachList' 4 2000 50"
    [(73,919),(61,1321),(67,1789),(61,1867)]
    (goldbachList' 4 2000 50)
