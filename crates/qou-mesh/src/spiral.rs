//! The q-orbit of a unit: the finite-ring analogue of a q-spiral.
//!
//! **Reading.** The paper defines q-spirals only as orbits of `z -> q z` on the punctured
//! complex plane (the quotient `E_q = C*/q^Z` in `MathlibExt/QAlienBridgeEquation.lean`); no
//! block connects them to Huygens wavefronts. Over a finite ring the orbit of a unit under
//! multiplication by a unit `q` is a cycle whose length divides the order of `q`. The
//! simulators may draw this cycle as a labelled reading of the q-spiral Huygens idea. It is
//! not paper content.

use gs_basis::scalar::RingScalar;

/// The orbit `z, q z, q^2 z, ...` until it returns to `z`, or `limit` terms. `None` when `q`
/// is not a unit (then the orbit need not return).
pub fn q_orbit<R: RingScalar>(q: &R, z: &R, limit: usize) -> Option<Vec<R>> {
    q.try_inv()?;
    let mut out = vec![z.clone()];
    let mut cur = q.mul_val(z);
    while cur != *z && out.len() < limit {
        out.push(cur.clone());
        cur = q.mul_val(&cur);
    }
    Some(out)
}

/// The multiplicative order of a unit `q` (the q-spiral period), or `None` if `q` is not a
/// unit or the order exceeds `limit`.
pub fn order<R: RingScalar>(q: &R, limit: usize) -> Option<usize> {
    let orb = q_orbit(q, &R::one(), limit + 1)?;
    (orb.len() <= limit).then_some(orb.len())
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;

    #[test]
    fn primitive_root_mod_101() {
        type F = ZMod<101>;
        assert_eq!(order(&F::new(2), 200), Some(100));
        assert_eq!(order(&F::new(-1), 200), Some(2));
    }
}
