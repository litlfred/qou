//! Residue vectors for several primes in one `u32` buffer, the layout a GPU
//! storage buffer uses.

use crate::driver::{lift_vector, Lifted};

/// Why a batch does not match its shape.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum BatchError {
    /// The buffer does not hold `primes × width` words.
    WrongLength {
        /// Words expected.
        expected: usize,
        /// Words found.
        found: usize,
    },
    /// The word at this index is not below its prime.
    NotReduced(usize),
}

/// One residue vector of length `width` per prime, stored prime after prime:
/// entry `j` modulo `primes[k]` is `data[k * width + j]`.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ResidueBatch {
    primes: Vec<u32>,
    width: usize,
    data: Vec<u32>,
}

impl ResidueBatch {
    /// A batch of zeros.
    pub fn zeros(primes: &[u32], width: usize) -> Self {
        Self { primes: primes.to_vec(), width, data: vec![0; primes.len() * width] }
    }

    /// Take a buffer read back from a kernel, checking its length and that every
    /// word is reduced.
    pub fn from_words(primes: &[u32], width: usize, data: Vec<u32>) -> Result<Self, BatchError> {
        let expected = primes.len() * width;
        if data.len() != expected {
            return Err(BatchError::WrongLength { expected, found: data.len() });
        }
        for (i, r) in data.iter().enumerate() {
            if *r >= primes[i / width] {
                return Err(BatchError::NotReduced(i));
            }
        }
        Ok(Self { primes: primes.to_vec(), width, data })
    }

    /// The primes, in storage order.
    pub fn primes(&self) -> &[u32] {
        &self.primes
    }

    /// Entries per prime.
    pub fn width(&self) -> usize {
        self.width
    }

    /// The whole buffer.
    pub fn words(&self) -> &[u32] {
        &self.data
    }

    /// The residue vector modulo `primes()[k]`.
    pub fn row(&self, k: usize) -> &[u32] {
        &self.data[k * self.width..(k + 1) * self.width]
    }

    /// Mutable access to the residue vector modulo `primes()[k]`.
    pub fn row_mut(&mut self, k: usize) -> &mut [u32] {
        &mut self.data[k * self.width..(k + 1) * self.width]
    }

    /// The buffer as little-endian bytes, the byte order WebGPU uses.
    pub fn to_le_bytes(&self) -> Vec<u8> {
        self.data.iter().flat_map(|w| w.to_le_bytes()).collect()
    }

    /// Lift the rows to rationals with [`lift_vector`], prime by prime in storage order.
    pub fn lift(&self) -> Lifted {
        let mut k = 0..;
        lift_vector(|_| k.next().map(|k| self.row(k).to_vec()), &self.primes)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::driver::Certainty;
    use crate::prime::rational_mod_p;
    use crate::prime_gen::primes_31;
    use num_rational::BigRational;

    #[test]
    fn a_batch_lifts_to_the_rationals_it_came_from() {
        let want: Vec<BigRational> =
            [(22, 7), (-1, 3), (0, 1), (1_000_003, 2)].map(|(n, d): (i64, i64)| BigRational::new(n.into(), d.into())).to_vec();
        let primes = primes_31(5);
        let mut b = ResidueBatch::zeros(&primes, want.len());
        for (k, &p) in primes.iter().enumerate() {
            for (j, r) in want.iter().enumerate() {
                b.row_mut(k)[j] = rational_mod_p(r, p).unwrap();
            }
        }
        let back = ResidueBatch::from_words(&primes, want.len(), b.words().to_vec()).unwrap();
        assert_eq!(back, b);
        let l = back.lift();
        assert_eq!(l.certainty, Certainty::StableUnderExtraPrime);
        assert_eq!(l.values, Some(want));
        assert_eq!(b.to_le_bytes().len(), 4 * b.words().len());
    }

    #[test]
    fn bad_buffers_are_rejected() {
        assert_eq!(
            ResidueBatch::from_words(&[7, 5], 2, vec![0; 3]),
            Err(BatchError::WrongLength { expected: 4, found: 3 })
        );
        assert_eq!(
            ResidueBatch::from_words(&[7, 5], 2, vec![6, 6, 4, 5]),
            Err(BatchError::NotReduced(3))
        );
    }
}
