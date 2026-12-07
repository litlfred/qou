//! The facet q-barycentre (PR #11089).

use gs_basis::scalar::RingScalar;

/// The Kennelly q-barycentre weights on the q-facet with side conductances `1, q, q^{-1}`:
/// `(1, q^2, q) / (q^2 + q + 1)`. `None` when `q` or `q^2 + q + 1` is not a unit.
///
/// lean-ref: qou:MathlibExt.Electrical.FacetStellarCotan.qBarycentre_weights computes
pub fn q_barycentre_weights<R: RingScalar>(q: &R) -> Option<[R; 3]> {
    q.try_inv()?;
    let q2 = q.mul_val(q);
    let s_inv = q2.add_val(q).add_val(&R::one()).try_inv()?;
    Some([s_inv.clone(), q2.mul_val(&s_inv), q.mul_val(&s_inv)])
}

/// The Kennelly q-barycentre of a facet with corners `a, b, c` (any coordinates in the ring)
/// and side conductances `x = c(a,b)`, `y = c(b,c)`, `z = c(c,a)`: weights proportional to
/// `(1/y, 1/z, 1/x)`. `None` when a conductance or the weight sum is not a unit.
///
/// lean-ref: qou:MathlibExt.Electrical.FacetStellarCotan.qBarycentre computes
pub fn q_barycentre<R: RingScalar>(x: &R, y: &R, z: &R, a: &[R; 2], b: &[R; 2], c: &[R; 2]) -> Option<[R; 2]> {
    let (wy, wz, wx) = (y.try_inv()?, z.try_inv()?, x.try_inv()?);
    let s_inv = wy.add_val(&wz).add_val(&wx).try_inv()?;
    let coord = |k: usize| {
        wy.mul_val(&a[k]).add_val(&wz.mul_val(&b[k])).add_val(&wx.mul_val(&c[k])).mul_val(&s_inv)
    };
    Some([coord(0), coord(1)])
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ZMod;

    #[test]
    fn weights_sum_to_one_and_match_barycentre() {
        type F = ZMod<101>;
        let q = F::new(5);
        let w = q_barycentre_weights(&q).unwrap();
        assert_eq!(w[0].add_val(&w[1]).add_val(&w[2]), F::one());
        let e = |i: i64, j: i64| [F::new(i), F::new(j)];
        let (a, b, c) = (e(1, 0), e(0, 1), e(0, 0));
        let p = q_barycentre(&F::one(), &q, &q.try_inv().unwrap(), &a, &b, &c).unwrap();
        assert_eq!(p, [w[0], w[1]]);
    }

    #[test]
    fn cube_root_of_unity_has_no_centre() {
        // In Z/7, q = 2 has q^2 + q + 1 = 0: the q-centre does not exist.
        type F = ZMod<7>;
        assert!(q_barycentre_weights(&F::new(2)).is_none());
    }
}
