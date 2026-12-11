//! CPU reference kernels, line for line twins of the WGSL compute shaders.

/// A triangle of three points in R^3.
pub type Tri = [[f32; 3]; 3];

/// Twin of `cs_expand`: each parent `(a, b, c)` becomes
/// `(a, b, m), (b, c, m), (c, a, m)` with `m = wa·a + wb·b + wc·c`.
///
/// Drawing only. The exact weights (for the q-barycentric rule) belong to
/// `qou-mesh`, whose `qBarycentre` carries the Lean reference.
pub fn subdivide_expand(parents: &[Tri], w: [f32; 3]) -> Vec<Tri> {
    let mut out = Vec::with_capacity(parents.len() * 3);
    for [a, b, c] in parents {
        let m = [0, 1, 2].map(|k| w[0] * a[k] + w[1] * b[k] + w[2] * c[k]);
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
        let t: Tri = [[0.0, 0.0, 0.0], [1.0, 0.0, 0.0], [0.0, 1.0, 0.0]];
        let out = subdivide_expand(&[t], [1.0 / 3.0; 3]);
        assert_eq!(out.len(), 3);
        assert!((out[0][2][0] - 1.0 / 3.0).abs() < 1e-6);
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
