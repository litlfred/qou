//! Braid words, the signed crossing matrix and crossing changes (the combinatorial core of
//! vortex reconnection), and the two Hecke crossing projectors.
//!
//! The crossing matrix is integer-valued and exact. A crossing change (flip one letter from
//! `sigma_i` to `sigma_i^{-1}` or back) is the reconnection move: the paper proves it moves
//! the crossing count of the two strands meeting there by exactly `-2 sgn e`, so their
//! linking number by `-sgn e`, and leaves every other pair unchanged.

use gs_basis::scalar::RingScalar;

/// A braid letter: generator index `i` (strands `i` and `i + 1`) and sign
/// (`true` = `sigma_i`, `false` = `sigma_i^{-1}`).
///
/// lean-ref: qou:QOU.FluidDynamics.VortexLink.Letter defines
pub type Letter = (usize, bool);

/// The crossing sign of a letter.
///
/// lean-ref: qou:QOU.FluidDynamics.VortexLink.sgn computes
pub fn sgn(e: bool) -> i64 {
    if e {
        1
    } else {
        -1
    }
}

/// Running state on `strands` strands: which strand label sits at each position, and the
/// symmetric signed crossing matrix.
///
/// lean-ref: qou:QOU.FluidDynamics.VortexLink.St defines
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct BraidState {
    pub pos: Vec<usize>,
    pub c: Vec<Vec<i64>>,
}

impl BraidState {
    /// Identity positions and zero crossings.
    ///
    /// lean-ref: qou:QOU.FluidDynamics.VortexLink.init computes
    pub fn init(strands: usize) -> Self {
        Self { pos: (0..strands).collect(), c: vec![vec![0; strands]; strands] }
    }

    /// Apply one letter. Panics if `i + 1 >= strands`.
    ///
    /// lean-ref: qou:QOU.FluidDynamics.VortexLink.step computes
    pub fn step(&mut self, (i, e): Letter) {
        let (a, b) = (self.pos[i], self.pos[i + 1]);
        let s = sgn(e);
        if a == b {
            self.c[a][a] += 2 * s;
        } else {
            self.c[a][b] += s;
            self.c[b][a] += s;
        }
        self.pos.swap(i, i + 1);
    }

    /// Run a word.
    ///
    /// lean-ref: qou:QOU.FluidDynamics.VortexLink.run computes
    pub fn run(strands: usize, w: &[Letter]) -> Self {
        let mut s = Self::init(strands);
        for &l in w {
            s.step(l);
        }
        s
    }

    /// The final permutation is the identity (a pure braid: each strand closes on itself).
    pub fn is_pure(&self) -> bool {
        self.pos.iter().enumerate().all(|(k, &p)| k == p)
    }

    /// Twice the linking number of strands `a` and `b` (the crossing count). For a pure braid
    /// the linking number is half of this.
    pub fn twice_linking(&self, a: usize, b: usize) -> i64 {
        self.c[a][b]
    }

    /// `sum_{x,y} C(x,y) Gamma_x Gamma_y`, which is twice the mutual helicity
    /// `sum_{x,y} (C(x,y)/2) Gamma_x Gamma_y` of the paper (kept doubled so it is exact in any
    /// ring, including ones where 2 is not a unit).
    pub fn twice_mutual_helicity<R: RingScalar>(&self, gamma: &[R]) -> R {
        let n = self.c.len();
        let mut s = R::zero();
        for x in 0..n {
            for y in 0..n {
                if x != y {
                    s = s.add_val(&R::from_i64(self.c[x][y]).mul_val(&gamma[x]).mul_val(&gamma[y]));
                }
            }
        }
        s
    }
}

/// Flip letter `k` of a word (the reconnection move).
pub fn crossing_change(w: &[Letter], k: usize) -> Vec<Letter> {
    let mut v = w.to_vec();
    v[k].1 = !v[k].1;
    v
}

/// The two crossing projectors of the Hecke relation `(sigma - q)(sigma + q^{-1}) = 0`, as
/// coefficients `[c_1, c_sigma]` in the basis `{1, sigma}`:
/// `P_+ = (sigma + q^{-1}) / [2]` (eigenvalue `q`) and `P_- = (q - sigma) / [2]`
/// (eigenvalue `-q^{-1}`), with `[2] = q + q^{-1}`. `None` unless `q` and `[2]` are units.
///
/// **Reading** when the two are called pass-through and exchange branches; the projectors
/// themselves follow from the Hecke relation.
pub fn hecke_projectors<R: RingScalar>(q: &R) -> Option<([R; 2], [R; 2])> {
    let qi = q.try_inv()?;
    let two_inv = q.add_val(&qi).try_inv()?;
    Some(([qi.mul_val(&two_inv), two_inv.clone()], [q.mul_val(&two_inv), two_inv.neg_val()]))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;

    #[test]
    fn hopf_has_linking_one() {
        let s = BraidState::run(2, &[(0, true), (0, true)]);
        assert!(s.is_pure());
        assert_eq!(s.twice_linking(0, 1), 2);
        let u = BraidState::run(2, &[(0, true), (0, false)]);
        assert_eq!(u.twice_linking(0, 1), 0);
    }

    #[test]
    fn crossing_change_moves_only_one_pair() {
        // Borromean word (s1 s2^-1)^3 on three strands
        let w: Vec<Letter> = (0..3).flat_map(|_| [(0, true), (1, false)]).collect();
        let before = BraidState::run(3, &w);
        assert!(before.is_pure());
        for k in 0..w.len() {
            let mid = BraidState::run(3, &w[..k]);
            let (a, b) = (mid.pos[w[k].0], mid.pos[w[k].0 + 1]);
            let after = BraidState::run(3, &crossing_change(&w, k));
            for x in 0..3 {
                for y in 0..3 {
                    let d = after.c[x][y] - before.c[x][y];
                    let on = (x, y) == (a, b) || (x, y) == (b, a);
                    assert_eq!(d, if on { -2 * sgn(w[k].1) } else { 0 });
                }
            }
        }
    }

    #[test]
    fn hecke_projectors_are_orthogonal_idempotents() {
        type F = ZMod<101>;
        let q = F::new(3);
        let (p, m) = hecke_projectors(&q).unwrap();
        // multiply in {1, sigma} with sigma^2 = (q - q^-1) sigma + 1
        let h = q.sub_val(&q.try_inv().unwrap());
        let mul = |x: &[F; 2], y: &[F; 2]| {
            let ss = x[1].mul_val(&y[1]);
            [x[0].mul_val(&y[0]).add_val(&ss), x[0].mul_val(&y[1]).add_val(&x[1].mul_val(&y[0])).add_val(&ss.mul_val(&h))]
        };
        assert_eq!(mul(&p, &p), p);
        assert_eq!(mul(&m, &m), m);
        assert_eq!(mul(&p, &m), [F::zero(), F::zero()]);
        assert_eq!(p[0].add_val(&m[0]), F::one());
        assert_eq!(p[1].add_val(&m[1]), F::zero());
    }
}
