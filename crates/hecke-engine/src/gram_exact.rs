//! Exact H₃(q) Gram machinery over ℚ (milestone qou-sdx0, all-compute strangler).
//!
//! Owner, 2026-12-04: "strangle on non-exact is not just saddles, all compute".
//!
//! Every quantity here is a rational function of `q` with rational
//! coefficients, so at a rational `q` it is an exact rational. An `f64` argument
//! IS a binary rational, read without loss by [`rat`]; the `f64` API in
//! [`crate::gram`] computes the exact value and rounds once ([`to_f64`]).
//! No thresholds (`|c| < 1e-15`), no pivots chosen by size, no `sqrt`: zero
//! means zero, and the singular Markov Gram has determinant exactly `0`.

use num_bigint::BigInt;
use num_rational::BigRational;
use num_traits::{One, Signed, ToPrimitive, Zero};
use rustc_hash::FxHashMap;

use crate::gram::{NF_BASIS, TL_BASIS_INDICES};

/// Exact rational value of a finite `f64` (every finite double is `m·2^e`).
pub fn rat(q: f64) -> BigRational {
    BigRational::from_float(q).expect("q must be finite")
}

/// Round an exact rational to the nearest `f64` (one rounding).
pub fn to_f64(x: &BigRational) -> f64 {
    x.to_f64().expect("value representable as f64")
}

fn int(n: i64) -> BigRational {
    BigRational::from_integer(BigInt::from(n))
}

/// z = q³/(q² + 1), trace convention D.
pub fn markov_z(q: &BigRational) -> BigRational {
    q * q * q / (q * q + BigRational::one())
}

/// h = q − q⁻¹.
pub fn hecke_h(q: &BigRational) -> BigRational {
    q - q.recip()
}

/// Markov-trace weights on the NF basis, `[1, z, z, z², z², h z² + z]`.
pub fn trace_weights(q: &BigRational) -> [BigRational; 6] {
    let z = markov_z(q);
    let h = hecke_h(q);
    let z2 = &z * &z;
    [
        BigRational::one(),
        z.clone(),
        z.clone(),
        z2.clone(),
        z2.clone(),
        &h * &z2 + &z,
    ]
}

type Word = Vec<u8>;
type Poly = FxHashMap<Word, BigRational>;

fn add_term(p: &mut Poly, w: Word, c: BigRational) {
    let e = p.entry(w).or_insert_with(BigRational::zero);
    *e += c;
}

fn mul_polys(a: &Poly, b: &Poly) -> Poly {
    let mut r: Poly = Default::default();
    for (w1, c1) in a {
        for (w2, c2) in b {
            let mut w = w1.clone();
            w.extend_from_slice(w2);
            add_term(&mut r, w, c1 * c2);
        }
    }
    r.retain(|_, v| !v.is_zero());
    r
}

/// Hecke reduction to the NF basis with exact coefficients: σᵢσᵢ = hσᵢ + 1 and
/// the braid move to canonical form. Only exact zeros are dropped.
fn reduce_nf(mut terms: Poly, h: &BigRational) -> Poly {
    loop {
        let mut new_terms: Poly = Default::default();
        let mut changed = false;
        for (word, coeff) in &terms {
            let mut done = false;
            for p in 0..word.len().saturating_sub(1) {
                if word[p] == word[p + 1] {
                    let pre = &word[..p];
                    let suf = &word[p + 2..];
                    let mut w1: Word = pre.to_vec();
                    w1.push(word[p]);
                    w1.extend_from_slice(suf);
                    add_term(&mut new_terms, w1, coeff * h);
                    let mut w2: Word = pre.to_vec();
                    w2.extend_from_slice(suf);
                    add_term(&mut new_terms, w2, coeff.clone());
                    changed = true;
                    done = true;
                    break;
                }
            }
            if done {
                continue;
            }
            for p in 0..word.len().saturating_sub(2) {
                let (a, b, c) = (word[p], word[p + 1], word[p + 2]);
                if a == c && a.abs_diff(b) == 1 {
                    let candidate = [b, a, b];
                    if candidate < [a, b, a] {
                        let mut nw: Word = word[..p].to_vec();
                        nw.extend_from_slice(&candidate);
                        nw.extend_from_slice(&word[p + 3..]);
                        add_term(&mut new_terms, nw, coeff.clone());
                        changed = true;
                        done = true;
                        break;
                    }
                }
            }
            if !done {
                add_term(&mut new_terms, word.clone(), coeff.clone());
            }
        }
        new_terms.retain(|_, v| !v.is_zero());
        terms = new_terms;
        if !changed {
            return terms;
        }
    }
}

fn basis_poly(i: usize) -> Poly {
    let mut p: Poly = Default::default();
    p.insert(NF_BASIS[i].to_vec(), BigRational::one());
    p
}

/// `G[i][j] = tr_M(b_i b_j)`, exact.
pub fn gram_matrix(q: &BigRational) -> [[BigRational; 6]; 6] {
    gram_with_weights(q, &trace_weights(q))
}

/// The Gram matrix for an explicit weight vector (exact NF reduction).
pub fn gram_with_weights(q: &BigRational, tr: &[BigRational; 6]) -> [[BigRational; 6]; 6] {
    let h = hecke_h(q);
    let mut g: [[BigRational; 6]; 6] = Default::default();
    for i in 0..6 {
        for j in 0..6 {
            let nf = reduce_nf(mul_polys(&basis_poly(i), &basis_poly(j)), &h);
            let mut acc = BigRational::zero();
            for (k, w) in NF_BASIS.iter().enumerate() {
                if let Some(c) = nf.get(*w) {
                    acc += c * &tr[k];
                }
            }
            g[i][j] = acc;
        }
    }
    g
}

/// Radical of the Markov form: `v_i = (−1/q)^{len(w_i)}`, exact.
pub fn gram_radical(q: &BigRational) -> [BigRational; 6] {
    let m = -q.recip();
    let mut v: [BigRational; 6] = Default::default();
    for (i, w) in NF_BASIS.iter().enumerate() {
        let mut x = BigRational::one();
        for _ in 0..w.len() {
            x *= &m;
        }
        v[i] = x;
    }
    v
}

/// Exact Gauss–Jordan inverse over ℚ (any non-zero pivot; no size test).
pub fn invert<const N: usize>(a: &[[BigRational; N]; N]) -> Option<[[BigRational; N]; N]> {
    let mut m: Vec<Vec<BigRational>> = (0..N)
        .map(|i| {
            let mut row: Vec<BigRational> = a[i].to_vec();
            row.extend((0..N).map(|j| if i == j { BigRational::one() } else { BigRational::zero() }));
            row
        })
        .collect();
    for i in 0..N {
        let piv = (i..N).find(|&r| !m[r][i].is_zero())?;
        m.swap(i, piv);
        let p = m[i][i].clone();
        for x in m[i].iter_mut() {
            *x /= &p;
        }
        for r in 0..N {
            if r == i || m[r][i].is_zero() {
                continue;
            }
            let f = m[r][i].clone();
            let (pivot_row, row_r) = if r < i {
                let (lo, hi) = m.split_at_mut(i);
                (&hi[0], &mut lo[r])
            } else {
                let (lo, hi) = m.split_at_mut(r);
                (&lo[i], &mut hi[0])
            };
            for j in 0..2 * N {
                let t = &f * &pivot_row[j];
                row_r[j] -= t;
            }
        }
    }
    let mut inv: [[BigRational; N]; N] = std::array::from_fn(|_| std::array::from_fn(|_| BigRational::zero()));
    for i in 0..N {
        for j in 0..N {
            inv[i][j] = m[i][N + j].clone();
        }
    }
    Some(inv)
}

/// Exact determinant over ℚ (fraction-free elimination is not needed at N ≤ 6).
pub fn det<const N: usize>(a: &[[BigRational; N]; N]) -> BigRational {
    let mut m: Vec<Vec<BigRational>> = a.iter().map(|r| r.to_vec()).collect();
    let mut d = BigRational::one();
    for i in 0..N {
        let Some(piv) = (i..N).find(|&r| !m[r][i].is_zero()) else {
            return BigRational::zero();
        };
        if piv != i {
            m.swap(i, piv);
            d = -d;
        }
        let p = m[i][i].clone();
        d *= &p;
        for r in i + 1..N {
            if m[r][i].is_zero() {
                continue;
            }
            let f = &m[r][i] / &p;
            for j in i..N {
                let t = &f * &m[i][j];
                m[r][j] -= t;
            }
        }
    }
    d
}

/// Moore–Penrose inverse of the singular Markov Gram on `H₃(q)/rad`, exact.
///
/// With the rational kernel vector `r` (not normalised) and `β = α/(rᵀr)`,
/// `(G + β r rᵀ)⁻¹ − r rᵀ/(β (rᵀr)²) = G⁺` — the rank-one-shift identity of
/// the f64 version with `u = r/|r|` substituted, so no square root appears.
/// `α` = mean |diagonal| as before (any α ≠ 0 gives the same G⁺).
pub fn gram_quotient_inverse(q: &BigRational) -> [[BigRational; 6]; 6] {
    let g = gram_matrix(q);
    let r = gram_radical(q);
    let rr: BigRational = r.iter().map(|x| x * x).fold(BigRational::zero(), |a, b| a + b);
    let alpha = (0..6).map(|i| g[i][i].abs()).fold(BigRational::zero(), |a, b| a + b) / int(6);
    let beta = &alpha / &rr;
    let mut shifted = g.clone();
    for i in 0..6 {
        for j in 0..6 {
            shifted[i][j] += &beta * &r[i] * &r[j];
        }
    }
    let mut inv = invert(&shifted).expect("rank-one shift of the Markov Gram is invertible");
    let c = (&beta * &rr * &rr).recip();
    for i in 0..6 {
        for j in 0..6 {
            inv[i][j] -= &c * &r[i] * &r[j];
        }
    }
    inv
}

/// TL quotient form (principal 5×5 submatrix on [`TL_BASIS_INDICES`]), exact.
pub fn gram_matrix_tl(q: &BigRational) -> [[BigRational; 5]; 5] {
    let g = gram_matrix(q);
    std::array::from_fn(|a| std::array::from_fn(|b| g[TL_BASIS_INDICES[a]][TL_BASIS_INDICES[b]].clone()))
}

/// Closed-form TL determinant `−(q⁴+1)(q²−q+1)⁴(q²+q+1)⁴/(q²+1)¹⁰`, exact.
pub fn det_gram_tl_closed_form(q: &BigRational) -> BigRational {
    let one = BigRational::one();
    let q2 = q * q;
    let a = &q2 - q + &one;
    let b = &q2 + q + &one;
    let num = (&q2 * &q2 + &one) * num_traits::pow(a, 4) * num_traits::pow(b, 4);
    -num / num_traits::pow(&q2 + &one, 10)
}

/// Apply [`to_f64`] entrywise.
pub fn round_mat<const N: usize>(m: &[[BigRational; N]; N]) -> [[f64; N]; N] {
    std::array::from_fn(|i| std::array::from_fn(|j| to_f64(&m[i][j])))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn q0() -> BigRational {
        rat(crate::gram::Q_0)
    }

    #[test]
    fn markov_gram_is_exactly_singular() {
        assert!(det(&gram_matrix(&q0())).is_zero());
    }

    #[test]
    fn radical_is_an_exact_null_vector() {
        let q = q0();
        let g = gram_matrix(&q);
        let r = gram_radical(&q);
        for i in 0..6 {
            let s = (0..6).fold(BigRational::zero(), |a, j| a + &g[i][j] * &r[j]);
            assert!(s.is_zero(), "row {i}: {s}");
        }
    }

    #[test]
    fn tl_det_matches_closed_form_exactly() {
        for q in [q0(), BigRational::new(5.into(), 4.into()), BigRational::new(3.into(), 2.into())] {
            assert_eq!(det(&gram_matrix_tl(&q)), det_gram_tl_closed_form(&q));
        }
    }

    #[test]
    fn pseudoinverse_is_exact_moore_penrose() {
        // G G⁺ G = G and G⁺ G G⁺ = G⁺, exactly.
        let q = BigRational::new(5.into(), 4.into());
        let g = gram_matrix(&q);
        let p = gram_quotient_inverse(&q);
        let mul = |a: &[[BigRational; 6]; 6], b: &[[BigRational; 6]; 6]| -> [[BigRational; 6]; 6] {
            std::array::from_fn(|i| std::array::from_fn(|j| (0..6).fold(BigRational::zero(), |s, k| s + &a[i][k] * &b[k][j])))
        };
        assert_eq!(mul(&mul(&g, &p), &g), g);
        assert_eq!(mul(&mul(&p, &g), &p), p);
    }
}
