//! Exact-rational `χ^λ` via the **asymmetric** seminormal gauge.
//!
//! # Why this module exists
//!
//! [`crate::seminormal::chi_q_atomic`] is `f64`, and its MPFR sibling is
//! arbitrary-precision but still *numeric*: both evaluate at one `q`. Neither
//! can produce the exact rational needed to reconstruct a character as a
//! Laurent polynomial.
//!
//! The obstacle was never the coefficient type. Hoefsmit's **symmetric**
//! seminormal form puts `b = sqrt(a·a' + 1)` off-diagonal
//! ([`crate::seminormal`], the `b_sq.abs().sqrt()` in
//! `seminormal_block_generators`), and that square root is irrational for
//! almost every `q` — so no rational or Laurent coefficient type can hold the
//! intermediate matrices, however wide.
//!
//! **The square root is a gauge artifact, not intrinsic.** Conjugating the
//! 2×2 block by `diag(1, b)` gives
//!
//! ```text
//!     [[a, b],[b, a']]   ->   [[a, b²],[1, a']]
//! ```
//!
//! which is *rational in `q`*, and conjugation leaves every trace unchanged.
//! With the root gone, and with the QOU interface weights themselves rational
//! in `q`, an entire atomic braid evaluates in exact `BigRational` arithmetic:
//! no square roots, no fraction field, no floating point.
//!
//! # Validation
//!
//! The gauge was checked before this module was written, in
//! `computations/probes/exact_rational_chi_gauge_probe.py`:
//!
//! * Hecke quadratic, braid, far-commutation and **equal traces** against the
//!   symmetric form, on all 15 shapes for `n = 3, 4, 5`.
//! * Every one of the deuteron's 11 committed symbolic characters reproduced
//!   exactly, at three independent rational `q`.
//!
//! # Scope
//!
//! This evaluates `χ^λ` exactly **at a rational `q`**. Recovering the Laurent
//! polynomial from such evaluations (interpolation) is a separate step and is
//! not done here.

use num_bigint::BigInt;
use num_rational::BigRational;
use num_traits::{One, Zero};

use crate::seminormal::standard_young_tableaux;

/// Diagonal content `col - row` of a Young cell.
fn content(row: usize, col: usize) -> i32 {
    col as i32 - row as i32
}

/// `q^e` for a signed exponent, by repeated multiplication.
///
/// Deliberately not `num_traits::Pow`: the exponent is small (bounded by the
/// content spread of the shape) and an explicit loop keeps the negative branch
/// obvious.
fn ratio_pow(q: &BigRational, e: i32) -> BigRational {
    let mut acc = BigRational::one();
    for _ in 0..e.unsigned_abs() {
        acc *= q;
    }
    if e < 0 {
        acc.recip()
    } else {
        acc
    }
}

/// One generator's action on a 1- or 2-dimensional invariant subspace, in the
/// asymmetric gauge. `b2` is `b²`; the square root is never taken.
#[derive(Debug, Clone)]
pub enum ExactBlock {
    /// `σ_k` acts diagonally: `e_i ↦ a · e_i`.
    One { i: usize, a: BigRational },
    /// `σ_k` acts as `[[a, b²], [1, a']]` on `span(e_i, e_j)`, `i < j`.
    Two {
        i: usize,
        j: usize,
        a: BigRational,
        ap: BigRational,
        b2: BigRational,
    },
}

/// Asymmetric-gauge generators for `shape` at an exact rational `q`.
///
/// Returns `(dim, blocks)` with one `Vec<ExactBlock>` per generator
/// `σ_1 … σ_{n-1}`, mirroring [`crate::seminormal::seminormal_block_generators`]
/// but over `BigRational` and without the square root.
pub fn seminormal_blocks_exact(
    shape: &[usize],
    q: &BigRational,
) -> (usize, Vec<Vec<ExactBlock>>) {
    let n: usize = shape.iter().sum();
    let syts = standard_young_tableaux(shape);
    let dim = syts.len();
    if n == 0 || dim == 0 {
        return (dim, Vec::new());
    }

    let mut index = std::collections::HashMap::with_capacity(dim);
    for (i, t) in syts.iter().enumerate() {
        index.insert(t.clone(), i);
    }

    let one = BigRational::one();
    let h = q - q.recip(); // h = q - q^{-1}

    let mut all_blocks = Vec::with_capacity(n.saturating_sub(1));
    for k in 1..n {
        let mut blocks = Vec::with_capacity(dim);
        let mut processed = vec![false; dim];

        for i in 0..dim {
            if processed[i] {
                continue;
            }
            let cell_k = syts[i][k - 1];
            let cell_k1 = syts[i][k];
            let rho = content(cell_k1.0, cell_k1.1) - content(cell_k.0, cell_k.1);

            // a = h / (1 - q^{-2ρ})
            let a = &h / (&one - ratio_pow(q, -2 * rho));

            let mut swapped = syts[i].clone();
            swapped[k - 1] = cell_k1;
            swapped[k] = cell_k;
            let partner = index.get(&swapped).copied().filter(|&j| j != i);

            match partner {
                None => {
                    blocks.push(ExactBlock::One { i, a });
                    processed[i] = true;
                }
                Some(j) => {
                    // a' = h / (1 - q^{2ρ});  b² = a·a' + 1  (never sqrt)
                    let ap = &h / (&one - ratio_pow(q, 2 * rho));
                    let b2 = &a * &ap + &one;
                    let (lo, hi) = (i.min(j), i.max(j));
                    let (aa, aap) = if i < j {
                        (a.clone(), ap.clone())
                    } else {
                        (ap.clone(), a.clone())
                    };
                    blocks.push(ExactBlock::Two {
                        i: lo,
                        j: hi,
                        a: aa,
                        ap: aap,
                        b2,
                    });
                    processed[i] = true;
                    processed[j] = true;
                }
            }
        }
        all_blocks.push(blocks);
    }

    (dim, all_blocks)
}

/// Apply one Hecke factor `c·σ_g + d·I` to `v` on the left, exactly.
fn apply_factor_exact(
    v: &mut Vec<BigRational>,
    blocks: &[ExactBlock],
    c: &BigRational,
    d: &BigRational,
) {
    let src = v.clone();
    for b in blocks {
        match b {
            ExactBlock::One { i, a } => {
                v[*i] = c * a * &src[*i] + d * &src[*i];
            }
            ExactBlock::Two { i, j, a, ap, b2 } => {
                v[*i] = c * (a * &src[*i] + b2 * &src[*j]) + d * &src[*i];
                v[*j] = c * (&src[*i] + ap * &src[*j]) + d * &src[*j];
            }
        }
    }
}

/// `χ^λ( Π_i (c_i·σ_{g_i} + d_i·I) )` exactly, at rational `q`.
///
/// `factors` are `(c, d, gen_1based)` applied left-to-right — factor 0 is
/// rightmost in the matrix product, matching
/// [`crate::seminormal::chi_q_atomic`].
///
/// # Panics
/// If a generator index is out of range for the shape.
pub fn chi_q_atomic_exact(
    shape: &[usize],
    factors: &[(BigRational, BigRational, u32)],
    q: &BigRational,
) -> BigRational {
    let n: usize = shape.iter().sum();
    if n == 0 {
        return BigRational::one();
    }
    let (dim, all_blocks) = seminormal_blocks_exact(shape, q);
    if dim == 0 {
        return BigRational::zero();
    }

    for &(_, _, gen) in factors {
        assert!(
            gen != 0 && (gen as usize) <= all_blocks.len(),
            "chi_q_atomic_exact: invalid generator index {} for n = {} (valid 1..={})",
            gen,
            n,
            all_blocks.len()
        );
    }

    let mut trace = BigRational::zero();
    for e in 0..dim {
        let mut v = vec![BigRational::zero(); dim];
        v[e] = BigRational::one();
        for (c, d, gen) in factors.iter().rev() {
            apply_factor_exact(&mut v, &all_blocks[*gen as usize - 1], c, d);
        }
        trace += &v[e];
    }
    trace
}

/// Convenience: build a `BigRational` from an `i64` numerator/denominator.
pub fn ratio(num: i64, den: i64) -> BigRational {
    BigRational::new(BigInt::from(num), BigInt::from(den))
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The asymmetric gauge must still be a representation: the Hecke
    /// quadratic and the braid relation hold exactly, with no square root
    /// anywhere. This is the property the whole module rests on.
    #[test]
    fn asymmetric_gauge_satisfies_hecke_and_braid() {
        let q = ratio(3, 2);
        let one = BigRational::one();
        let qi = q.recip();

        for shape in [vec![3usize], vec![2, 1], vec![1, 1, 1], vec![3, 1], vec![2, 2]] {
            let (dim, blocks) = seminormal_blocks_exact(&shape, &q);
            if dim == 0 || blocks.is_empty() {
                continue;
            }
            // Dense matrices from the block form.
            let dense = |bs: &[ExactBlock]| -> Vec<Vec<BigRational>> {
                let mut m = vec![vec![BigRational::zero(); dim]; dim];
                for b in bs {
                    match b {
                        ExactBlock::One { i, a } => m[*i][*i] = a.clone(),
                        ExactBlock::Two { i, j, a, ap, b2 } => {
                            m[*i][*i] = a.clone();
                            m[*j][*j] = ap.clone();
                            m[*i][*j] = b2.clone();
                            m[*j][*i] = one.clone();
                        }
                    }
                }
                m
            };
            let mul = |x: &Vec<Vec<BigRational>>, y: &Vec<Vec<BigRational>>| {
                let mut r = vec![vec![BigRational::zero(); dim]; dim];
                for i in 0..dim {
                    for k in 0..dim {
                        if x[i][k].is_zero() {
                            continue;
                        }
                        for j in 0..dim {
                            r[i][j] += &x[i][k] * &y[k][j];
                        }
                    }
                }
                r
            };

            let mats: Vec<_> = blocks.iter().map(|b| dense(b)).collect();

            // (σ - q)(σ + q^{-1}) = 0
            for m in &mats {
                let mut lhs = m.clone();
                let mut rhs = m.clone();
                for i in 0..dim {
                    lhs[i][i] -= &q;
                    rhs[i][i] += &qi;
                }
                let p = mul(&lhs, &rhs);
                for row in &p {
                    for x in row {
                        assert!(x.is_zero(), "Hecke quadratic failed for {:?}", shape);
                    }
                }
            }

            // braid: σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}
            for i in 0..mats.len().saturating_sub(1) {
                let l = mul(&mul(&mats[i], &mats[i + 1]), &mats[i]);
                let r = mul(&mul(&mats[i + 1], &mats[i]), &mats[i + 1]);
                for a in 0..dim {
                    for b in 0..dim {
                        assert_eq!(l[a][b], r[a][b], "braid failed for {:?}", shape);
                    }
                }
            }
        }
    }

    /// `χ` of the identity word is the dimension — a non-vacuity check that
    /// the trace loop actually sums the diagonal.
    #[test]
    fn chi_of_empty_product_is_dimension() {
        let q = ratio(2, 1);
        for shape in [vec![3usize], vec![2, 1], vec![2, 2]] {
            let (dim, _) = seminormal_blocks_exact(&shape, &q);
            let chi = chi_q_atomic_exact(&shape, &[], &q);
            assert_eq!(chi, BigRational::from(BigInt::from(dim as i64)));
        }
    }
}

#[cfg(test)]
mod a3_bench {
    //! Cost measurement for the A = 3 exact-rational route (bean `qou-lrnd`).
    //!
    //! Run with `cargo test --release --lib a3_bench -- --ignored --nocapture`.
    use super::*;
    use std::time::Instant;

    /// All partitions of `n`, weakly decreasing.
    fn partitions(n: usize) -> Vec<Vec<usize>> {
        fn go(n: usize, max: usize, cur: &mut Vec<usize>, out: &mut Vec<Vec<usize>>) {
            if n == 0 {
                out.push(cur.clone());
                return;
            }
            for part in (1..=max.min(n)).rev() {
                cur.push(part);
                go(n - part, part, cur, out);
                cur.pop();
            }
        }
        let mut out = Vec::new();
        go(n, n, &mut Vec::new(), &mut out);
        out
    }

    /// The A = 3 (Z=2, N=1) canonical crossing list, transcribed from
    /// `canonical_braid_crossings.atom_canonical_crossings(2, 1, True)`.
    /// `(gen0, kind)` — gen is 0-based as in the Python.
    const A3_CROSSINGS: &[(u32, &str)] = &[
        (0, "sigma"),
        (0, "sigma"),
        (0, "sigma"),
        (0, "sigma"),
        (0, "averaged"),
        (0, "sigma"),
        (0, "sigma"),
        (1, "sigma_inv"),
        (1, "sigma_inv"),
        (1, "sigma_inv"),
        (1, "averaged"),
        (2, "sigma"),
        (3, "sigma"),
        (3, "sigma"),
        (3, "sigma"),
        (3, "sigma"),
        (3, "averaged"),
        (3, "sigma"),
        (3, "sigma"),
        (4, "sigma_inv"),
        (4, "sigma_inv"),
        (4, "sigma_inv"),
        (4, "averaged"),
        (5, "averaged_weighted"),
        (6, "sigma"),
        (6, "sigma"),
        (6, "sigma"),
        (6, "averaged"),
        (6, "averaged"),
        (6, "sigma"),
        (6, "sigma"),
        (7, "sigma_inv"),
        (7, "sigma_inv"),
        (7, "sigma_inv"),
        (7, "sigma_inv"),
    ];

    fn build_factors(q: &BigRational) -> Vec<(BigRational, BigRational, u32)> {
        let one = BigRational::one();
        let h = q.clone() - one.clone() / q.clone();
        let qm1 = q.clone() - one.clone();
        let qi = one.clone() / q.clone();
        let qi4 = qi.clone() * qi.clone() * qi.clone() * qi.clone();
        let three = BigRational::from_integer(3.into());
        let delta = qm1.clone() * qm1 * (one.clone() - qi4) / three;
        let half = BigRational::new(1.into(), 2.into());
        let quarter = BigRational::new(1.into(), 4.into());

        A3_CROSSINGS
            .iter()
            .map(|&(g, kind)| {
                let d = match kind {
                    "sigma" => BigRational::zero(),
                    "sigma_inv" => -h.clone(),
                    "averaged" => -(h.clone() * half.clone()),
                    "averaged_weighted" => {
                        -(h.clone() * (half.clone() - delta.clone() * quarter.clone()))
                    }
                    other => panic!("unknown crossing kind {other}"),
                };
                (one.clone(), d, g + 1)
            })
            .collect()
    }

    /// Does the cost depend on the HEIGHT of the sampled `q`?
    ///
    /// Interpolation needs ~157 distinct rational points, and exact rational
    /// arithmetic grows with numerator/denominator size, so a cost that scales
    /// with height would change the plan. Measured on the worst n=9 shape
    /// only (`[4,3,1,1]`, dim 216) — ~1/8 the full-partition cost and
    /// representative of it.
    #[test]
    #[ignore = "cost measurement, not a correctness gate"]
    fn a3_cost_vs_q_height() {
        let shape = vec![4usize, 3, 1, 1];
        for (num, den) in [
            (11i64, 10i64),
            (3, 2),
            (101, 100),
            (157, 1),
            (1_000_003, 999_983),
        ] {
            let q = BigRational::new(num.into(), den.into());
            let factors = build_factors(&q);
            let t = Instant::now();
            let _ = chi_q_atomic_exact(&shape, &factors, &q);
            println!("HEIGHT q={num}/{den}: {:.3} s", t.elapsed().as_secs_f64());
        }
    }

    #[test]
    #[ignore = "cost measurement, not a correctness gate"]
    fn time_one_a3_evaluation_point() {
        let q = BigRational::new(11.into(), 10.into());
        let factors = build_factors(&q);
        let shapes = partitions(9);
        assert_eq!(shapes.len(), 30, "p(9) = 30");
        println!(
            "A=3: n=9, {} factors, {} partitions",
            factors.len(),
            shapes.len()
        );

        let t0 = Instant::now();
        let mut worst = (0f64, Vec::new(), 0usize);
        let mut total_dim = 0usize;
        for shape in &shapes {
            let ts = Instant::now();
            let (dim, _) = seminormal_blocks_exact(shape, &q);
            let _chi = chi_q_atomic_exact(shape, &factors, &q);
            let el = ts.elapsed().as_secs_f64();
            total_dim += dim;
            if el > worst.0 {
                worst = (el, shape.clone(), dim);
            }
        }
        let total = t0.elapsed().as_secs_f64();
        println!("ALL 30 PARTITIONS: {total:.3} s   (sum of dims = {total_dim})");
        println!(
            "worst shape: {:?} dim={} at {:.3} s",
            worst.1, worst.2, worst.0
        );
        println!("=> one evaluation point costs {total:.3} s");
    }
}

/// `χ^λ(w)` exactly at rational `q`, for a signed braid word `w` read left to right.
///
/// Letter `+k` is `σ_k` and `-k` is `σ_k^{-1} = σ_k - (q - q^{-1})` (1-based generators).
/// The word `l_1 l_2 … l_m` is the matrix product with `l_m` rightmost, so the factor list
/// handed to [`chi_q_atomic_exact`] (factor 0 rightmost) is the reversed word.
/// Domain-neutral: no physics names; exact `BigRational`, no square root, no float.
pub fn chi_word_exact(shape: &[usize], word: &[i32], q: &BigRational) -> BigRational {
    let h = q - q.recip();
    let one = BigRational::one();
    let zero = BigRational::zero();
    let factors: Vec<(BigRational, BigRational, u32)> = word
        .iter()
        .rev()
        .map(|&l| {
            assert!(l != 0, "chi_word_exact: letter 0 is not a generator");
            let d = if l > 0 { zero.clone() } else { -h.clone() };
            (one.clone(), d, l.unsigned_abs())
        })
        .collect();
    chi_q_atomic_exact(shape, &factors, q)
}

#[cfg(test)]
mod word_tests {
    use super::*;

    /// One-row shape: every σ acts as q, so χ(w) = q^{writhe}; one-column: (-1/q)^{writhe}.
    #[test]
    fn one_dim_shapes_give_writhe_powers() {
        let q = ratio(3, 2);
        let w = [1, 1, -2, 1, -2]; // writhe 1
        assert_eq!(chi_word_exact(&[3], &w, &q), q.clone());
        assert_eq!(chi_word_exact(&[1, 1, 1], &w, &q), -q.recip());
    }

    /// Two-dim (2,1) block of H_3: χ(σ_1) = q - 1/q, χ(σ_1 σ_2) = -1, χ(σ_1σ_2σ_1) = 0.
    #[test]
    fn standard_rep_h3_values() {
        let q = ratio(5, 3);
        assert_eq!(chi_word_exact(&[2, 1], &[1], &q), &q - q.recip());
        assert_eq!(chi_word_exact(&[2, 1], &[1, 2], &q), ratio(-1, 1));
        assert_eq!(chi_word_exact(&[2, 1], &[1, 2, 1], &q), BigRational::zero());
    }

    /// σ σ^{-1} is the identity: χ = dimension.
    #[test]
    fn inverse_cancels() {
        let q = ratio(7, 4);
        assert_eq!(chi_word_exact(&[2, 2], &[2, -2, 3, -3], &q), ratio(2, 1));
    }
}

/// Dense `dim × dim` exact matrix of `σ_g` (`sign = +1`) or `σ_g^{-1} = σ_g - h` (`sign = -1`).
fn generator_matrix_exact(
    dim: usize,
    blocks: &[ExactBlock],
    sign: i32,
    h: &BigRational,
) -> Vec<Vec<BigRational>> {
    let mut m = vec![vec![BigRational::zero(); dim]; dim];
    for b in blocks {
        match b {
            ExactBlock::One { i, a } => m[*i][*i] = a.clone(),
            ExactBlock::Two { i, j, a, ap, b2 } => {
                m[*i][*i] = a.clone();
                m[*i][*j] = b2.clone();
                m[*j][*i] = BigRational::one();
                m[*j][*j] = ap.clone();
            }
        }
    }
    if sign < 0 {
        for (k, row) in m.iter_mut().enumerate() {
            row[k] -= h;
        }
    }
    m
}

fn mat_mul_exact(a: &[Vec<BigRational>], b: &[Vec<BigRational>]) -> Vec<Vec<BigRational>> {
    let n = a.len();
    let mut out = vec![vec![BigRational::zero(); n]; n];
    for i in 0..n {
        for (k, aik) in a[i].iter().enumerate() {
            if aik.is_zero() {
                continue;
            }
            for j in 0..n {
                if !b[k][j].is_zero() {
                    out[i][j] += aik * &b[k][j];
                }
            }
        }
    }
    out
}

/// Row counts of the sub-tableau holding entries `1..=k` (the shape `μ_p` of `T|_{1..k}`).
fn first_k_shape(syt: &[(usize, usize)], k: usize) -> Vec<usize> {
    let mut rows: Vec<usize> = Vec::new();
    for &(r, _c) in &syt[..k] {
        if rows.len() <= r {
            rows.resize(r + 1, 0);
        }
        rows[r] += 1;
    }
    rows
}

/// Per-`μ_p` contributions to `χ^λ(β_left · σ_k^{±1} · β_right)` exactly, at rational `q`.
///
/// For `β = β_left · σ_{k}^{bridge_sign} · β_right` with `β_left` inside `H_k`
/// (generators `1..k-1`) and `β_right` inside `H_{n-k}` (generators `k+1..n-1`),
/// returns, for each shape `μ_p ⊢ k` occurring as `T|_{1..k}` of a standard tableau `T`
/// of shape `λ`, the trace `Tr[ B_p[μ_p] · M[μ_p] · B_n[μ_p] ]` of the diagonal
/// `μ_p`-blocks. The contributions sum to the full character. Sub-block traces are
/// invariant under the global diagonal rescaling that relates the natural seminormal
/// forms, so they agree with the sympy reference in
/// `computations/derived_chi_catalogue_matrix_m.py::chi_lambda_mu_p_contributions`.
///
/// Words are `(sign, generator_1based)`. Output is ordered by first appearance of `μ_p`
/// in the standard-tableau order. Exact `BigRational`; no float, no square root.
///
/// # Panics
/// On a generator outside its half, `bridge_sign ∉ {±1}`, or `k_split ∉ [1, n-1]`.
pub fn chi_mu_p_contributions_exact(
    shape: &[usize],
    word_left: &[(i32, u32)],
    bridge_sign: i32,
    word_right: &[(i32, u32)],
    k_split: usize,
    q: &BigRational,
) -> Vec<(Vec<usize>, BigRational)> {
    let n: usize = shape.iter().sum();
    assert!(k_split >= 1 && k_split < n, "k_split={k_split} outside [1, {}]", n - 1);
    assert!(bridge_sign == 1 || bridge_sign == -1, "bridge_sign must be ±1");
    for &(_, g) in word_left {
        assert!(g >= 1 && (g as usize) < k_split, "left generator σ_{g} not in H_{k_split}");
    }
    for &(_, g) in word_right {
        assert!((g as usize) > k_split && (g as usize) < n, "right generator σ_{g} not in H_(n-k)");
    }
    let (dim, all_blocks) = seminormal_blocks_exact(shape, q);
    let h = q - q.recip();
    let eye: Vec<Vec<BigRational>> = (0..dim)
        .map(|i| {
            (0..dim)
                .map(|j| if i == j { BigRational::one() } else { BigRational::zero() })
                .collect()
        })
        .collect();
    let gen = |g: u32, s: i32| generator_matrix_exact(dim, &all_blocks[g as usize - 1], s, &h);
    let word_matrix = |w: &[(i32, u32)]| {
        w.iter()
            .fold(eye.clone(), |acc, &(s, g)| mat_mul_exact(&acc, &gen(g, s)))
    };
    let bp = word_matrix(word_left);
    let m = gen(k_split as u32, bridge_sign);
    let bn = word_matrix(word_right);

    let syts = standard_young_tableaux(shape);
    let mut order: Vec<Vec<usize>> = Vec::new();
    let mut groups: std::collections::HashMap<Vec<usize>, Vec<usize>> =
        std::collections::HashMap::new();
    for (i, t) in syts.iter().enumerate() {
        let mu = first_k_shape(t, k_split);
        if !groups.contains_key(&mu) {
            order.push(mu.clone());
        }
        groups.entry(mu).or_default().push(i);
    }
    order
        .into_iter()
        .map(|mu| {
            let idx = &groups[&mu];
            // Tr[A B C] over the index set, with A, B, C restricted to it.
            let mut tr = BigRational::zero();
            for &a in idx {
                for &b in idx {
                    if bp[a][b].is_zero() {
                        continue;
                    }
                    for &c in idx {
                        if !m[b][c].is_zero() && !bn[c][a].is_zero() {
                            tr += &bp[a][b] * &m[b][c] * &bn[c][a];
                        }
                    }
                }
            }
            (mu, tr)
        })
        .collect()
}

#[cfg(test)]
mod mu_p_tests {
    use super::*;

    fn to_word(w: &[(i32, u32)]) -> Vec<i32> {
        w.iter().map(|&(s, g)| s * g as i32).collect()
    }

    /// The μ_p contributions sum to the full character, for every shape of H_6, split 3.
    #[test]
    fn contributions_sum_to_character_h6() {
        let q = ratio(11, 7);
        let left = [(1, 1u32), (-1, 2), (1, 1)];
        let right = [(1, 4u32), (1, 5), (-1, 4)];
        for shape in [
            vec![6], vec![5, 1], vec![4, 2], vec![4, 1, 1], vec![3, 3], vec![3, 2, 1],
            vec![3, 1, 1, 1], vec![2, 2, 2], vec![2, 2, 1, 1], vec![2, 1, 1, 1, 1], vec![1; 6],
        ] {
            for bridge in [1, -1] {
                let parts = chi_mu_p_contributions_exact(&shape, &left, bridge, &right, 3, &q);
                let total: BigRational = parts.iter().map(|(_, v)| v.clone()).sum();
                let mut full = to_word(&left);
                full.push(bridge * 3);
                full.extend(to_word(&right));
                assert_eq!(total, chi_word_exact(&shape, &full, &q), "shape {shape:?} bridge {bridge}");
            }
        }
    }

    /// Every μ_p ⊢ k that fits inside λ appears exactly once.
    #[test]
    fn mu_p_keys_are_partitions_of_k() {
        let q = ratio(3, 2);
        let parts = chi_mu_p_contributions_exact(&[3, 2, 1], &[(1, 1)], 1, &[(1, 4), (1, 5)], 3, &q);
        let mut keys: Vec<Vec<usize>> = parts.iter().map(|(m, _)| m.clone()).collect();
        keys.sort();
        assert_eq!(keys, vec![vec![1, 1, 1], vec![2, 1], vec![3]]);
    }
}
