//! CPU reference kernels, line for line twins of the WGSL compute shaders.

/// Fraction bits of coordinates and weights: one is `2^16`.
pub const FRACTION_BITS: u32 = 16;

/// The weight one, `2^16`.
pub const ONE: u32 = 1 << FRACTION_BITS;

/// A triangle of three points, in units of `2^-16`.
pub type Tri = [[i32; 3]; 3];

/// The shares `s` as fixed-point weights that sum to exactly [`ONE`]. Each weight
/// is within one unit of the exact share. `None` when all shares are zero.
pub fn weights(s: [u32; 3]) -> Option<[u32; 3]> {
    let total: u64 = s.iter().map(|&x| u64::from(x)).sum();
    if total == 0 {
        return None;
    }
    // Round the partial sums, so that the last one is exactly ONE.
    let upto = |k: usize| {
        let part: u64 = s[..k].iter().map(|&x| u64::from(x)).sum();
        (part * u64::from(ONE) / total) as u32
    };
    Some([0, 1, 2].map(|k| upto(k + 1) - upto(k)))
}

/// Twin of the WGSL `mix3`: `⌊(w0·x0 + w1·x1 + w2·x2) / 2^16⌋` using only 32-bit
/// integers, for weights that sum to [`ONE`].
///
/// Split `x = 2^16·h + l` with `0 ≤ l < 2^16`. Then `Σ w·h` lies between the extreme
/// values of `2^16·h` and `Σ w·l < 2^32`, so neither sum overflows.
pub fn mix3(x: [i32; 3], w: [u32; 3]) -> i32 {
    let mut high = 0i32;
    let mut low = 0u32;
    for k in 0..3 {
        // Partial sums can wrap; the total does not.
        high = high.wrapping_add((x[k] >> 16).wrapping_mul(w[k] as i32));
        low += (x[k] as u32 & 0xffff) * w[k];
    }
    high.wrapping_add((low >> 16) as i32)
}

/// Twin of `cs_expand`: each parent `(a, b, c)` becomes
/// `(a, b, m), (b, c, m), (c, a, m)` with `m` the [`mix3`] of its corners.
///
/// Drawing only: the weights are rounded to the grid. The exact ones (for the
/// q-barycentric rule) belong to `qou-mesh`, whose `qBarycentre` carries the Lean
/// reference.
///
/// # Panics
/// If the weights do not sum to [`ONE`].
pub fn subdivide_expand(parents: &[Tri], w: [u32; 3]) -> Vec<Tri> {
    assert_eq!(w.iter().map(|&x| u64::from(x)).sum::<u64>(), u64::from(ONE), "weights must sum to one");
    let mut out = Vec::with_capacity(parents.len() * 3);
    for [a, b, c] in parents {
        let m = [0, 1, 2].map(|k| mix3([a[k], b[k], c[k]], w));
        out.push([*a, *b, m]);
        out.push([*b, *c, m]);
        out.push([*c, *a, m]);
    }
    out
}

/// Twin of the WGSL `add_mod` (`a, b < p < 2^31`).
pub fn add_mod_u32(a: u32, b: u32, p: u32) -> u32 {
    let s = a + b;
    if s >= p {
        s - p
    } else {
        s
    }
}

/// Twin of the WGSL `mul_mod`: double-and-add using only `u32`.
pub fn mul_mod_u32(a: u32, b: u32, p: u32) -> u32 {
    let mut r = 0u32;
    for k in (0..32).rev() {
        r = add_mod_u32(r, r, p);
        if (b >> k) & 1 == 1 {
            r = add_mod_u32(r, a, p);
        }
    }
    r
}

/// Twin of `cs_sweep_step`: `next = M · cur (mod p)` with `M` in CSR by rows.
pub fn sweep_step_mod_p(row_ptr: &[u32], col_idx: &[u32], vals: &[u32], cur: &[u32], p: u32) -> Vec<u32> {
    (0..row_ptr.len() - 1)
        .map(|i| {
            let mut acc = 0;
            for e in row_ptr[i] as usize..row_ptr[i + 1] as usize {
                acc = add_mod_u32(acc, mul_mod_u32(vals[e], cur[col_idx[e] as usize], p), p);
            }
            acc
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    const P: u32 = 2_147_483_647;

    #[test]
    fn u32_mul_mod_matches_u64() {
        let xs = [0u32, 1, 2, 12_345, 65_536, 1 << 30, P - 2, P - 1];
        for &a in &xs {
            for &b in &xs {
                assert_eq!(mul_mod_u32(a, b, P), ((a as u64 * b as u64) % P as u64) as u32);
            }
        }
    }

    #[test]
    fn expand_conserves_count_and_centre() {
        let t: Tri = [[0, 0, 0], [3 << 16, 0, 0], [0, 3 << 16, 0]];
        let w = weights([1, 1, 1]).unwrap();
        assert_eq!(w.iter().sum::<u32>(), ONE);
        let out = subdivide_expand(&[t], w);
        assert_eq!(out.len(), 3);
        assert!(out[0][2][..2].iter().all(|x| (x - (1 << 16)).abs() <= 3));
        assert_eq!(weights([0; 3]), None);
        assert_eq!(weights([u32::MAX, 0, 0]), Some([ONE, 0, 0]));
    }

    #[test]
    fn mix3_is_the_exact_floor() {
        let xs = [i32::MIN, i32::MIN + 1, -65_537, -65_536, -1, 0, 1, 65_535, 65_536, i32::MAX - 1, i32::MAX];
        let ws = [[ONE, 0, 0], [0, 0, ONE], [1, ONE - 2, 1], [21_845, 21_845, 21_846], [40_000, 25_000, 536]];
        for &a in &xs {
            for &b in &xs {
                for &c in &xs {
                    for w in ws {
                        let exact: i64 = [a, b, c].iter().zip(w).map(|(&x, w)| i64::from(x) * i64::from(w)).sum();
                        assert_eq!(i64::from(mix3([a, b, c], w)), exact >> 16);
                    }
                }
            }
        }
    }

    #[test]
    fn csr_step_on_hecke_rank_two() {
        // H_2 at h = 1: rows of M_sigma, cur = (1, 0) -> sigma = (0, 1).
        let row_ptr = [0u32, 1, 3];
        let col_idx = [1u32, 0, 1];
        let vals = [1u32, 1, 1];
        assert_eq!(sweep_step_mod_p(&row_ptr, &col_idx, &vals, &[1, 0], P), vec![0, 1]);
        assert_eq!(sweep_step_mod_p(&row_ptr, &col_idx, &vals, &[0, 1], P), vec![1, 1]);
    }
}
