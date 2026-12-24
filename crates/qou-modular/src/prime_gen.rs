//! Generation of 31-bit primes in decreasing order.
//!
//! [`crate::PRIMES_31`] holds the eight largest primes below `2^31`. A lift with
//! large coefficients needs more; [`PrimesDown`] produces as many as asked.

/// Whether `n` is prime.
///
/// Miller–Rabin with the bases 2, 3, 5 and 7, which is a proof of primality for
/// every `n < 3_215_031_751` (Jaeschke 1993), so for every `u32` below `2^31`.
/// Larger inputs are rejected rather than answered probabilistically.
///
/// # Panics
/// If `n >= 2^31`.
pub fn is_prime_31(n: u32) -> bool {
    assert!(n < 1 << 31, "only values below 2^31 are supported");
    if n < 2 {
        return false;
    }
    for d in [2u32, 3, 5, 7] {
        if n.is_multiple_of(d) {
            return n == d;
        }
    }
    let m = u64::from(n);
    let s = (n - 1).trailing_zeros();
    let odd = u64::from((n - 1) >> s);
    'bases: for a in [2u64, 3, 5, 7] {
        let mut x = pow_u64(a, odd, m);
        if x == 1 || x == m - 1 {
            continue;
        }
        for _ in 1..s {
            x = x * x % m;
            if x == m - 1 {
                continue 'bases;
            }
        }
        return false;
    }
    true
}

fn pow_u64(mut a: u64, mut e: u64, m: u64) -> u64 {
    let mut acc = 1 % m;
    a %= m;
    while e > 0 {
        if e & 1 == 1 {
            acc = acc * a % m;
        }
        a = a * a % m;
        e >>= 1;
    }
    acc
}

/// Iterator over the primes strictly below a bound, largest first.
#[derive(Clone, Debug)]
pub struct PrimesDown {
    next: u32,
}

impl PrimesDown {
    /// Primes strictly below `bound`, for `bound <= 2^31`.
    ///
    /// # Panics
    /// If `bound > 2^31`.
    pub fn below(bound: u32) -> Self {
        assert!(bound <= 1 << 31, "only bounds up to 2^31 are supported");
        Self { next: bound }
    }

    /// All 31-bit primes, starting from `2^31 - 1`.
    pub fn all() -> Self {
        Self::below(1 << 31)
    }
}

impl Iterator for PrimesDown {
    type Item = u32;

    fn next(&mut self) -> Option<u32> {
        while self.next > 2 {
            self.next -= 1;
            if is_prime_31(self.next) {
                return Some(self.next);
            }
        }
        None
    }
}

/// The `count` largest primes below `2^31`, in decreasing order.
pub fn primes_31(count: usize) -> Vec<u32> {
    PrimesDown::all().take(count).collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::PRIMES_31;

    #[test]
    fn generated_primes_start_with_the_fixed_table() {
        assert_eq!(primes_31(PRIMES_31.len()), PRIMES_31);
    }

    #[test]
    fn agrees_with_a_sieve_below_ten_thousand() {
        let n = 10_000usize;
        let mut sieve = vec![true; n];
        sieve[0] = false;
        sieve[1] = false;
        for i in 2..n {
            if sieve[i] {
                for j in (i * i..n).step_by(i) {
                    sieve[j] = false;
                }
            }
        }
        for (k, want) in sieve.iter().enumerate() {
            assert_eq!(is_prime_31(k as u32), *want, "{k}");
        }
        let down: Vec<u32> = PrimesDown::below(30).collect();
        assert_eq!(down, [29, 23, 19, 17, 13, 11, 7, 5, 3, 2]);
    }

    #[test]
    fn rejects_strong_pseudoprimes() {
        // Strong pseudoprimes to base 2, to bases 2 and 3, and to bases 2, 3 and 5.
        for n in [2047u32, 1_373_653, 25_326_001] {
            assert!(!is_prime_31(n), "{n}");
        }
    }
}
