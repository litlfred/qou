//! Wedderburn-block PSD evaluator (R3 of RUST_INTEGRATION.md) with Hoefsmit `O(|w| d_λ²)`
//! block updates and Karapetiants–Samko involutive `2×` symmetric basis folding (`qou-ca1y`).
//!
//! For a braid β = σ_{i_1} σ_{i_2} ... ∈ B_n and substrate parameter
//! q_0, evaluates ρ_λ(β) for every partition λ ⊢ n using the Hoefsmit
//! 1×1 / 2×2 block generators (`crate::seminormal::seminormal_block_generators`),
//! symmetrizes, folds any detected involutive permutation symmetry `Q` (`Q S Q = S`,
//! `Q² = I`) into `S_+ ⊕ S_-` of half dimensions (`karapetiants-samko2001`, reducing
//! `O(d_λ³)` Jacobi rotations by up to `4×–8×`), and emits a `WedderburnBlockReport`
//! per partition.

use crate::gb_nf_reducer::BraidLetter;
use crate::joint_tower_sdp_certificate::WedderburnBlockReport;
use crate::seminormal::{partitions_of, seminormal_block_generators, Block};
use rayon::prelude::*;

type Scalar = f64;

/// Apply `prod ← prod · (σ_k - shift · I)` in-place in `O(dim²)` using Hoefsmit's
/// 1×1 and 2×2 column blocks (`shift = 0` for `Pos`, `h` for `Inv`, `h/2` for `Avg`).
fn apply_hoefsmit_right(prod: &mut [Vec<Scalar>], blocks: &[Block], shift: Scalar) {
    for row in prod.iter_mut() {
        for block in blocks {
            match *block {
                Block::One { i, a } => {
                    row[i] *= a - shift;
                }
                Block::Two { i, j, a, ap, b } => {
                    let ri = row[i];
                    let rj = row[j];
                    row[i] = ri * (a - shift) + rj * b;
                    row[j] = ri * b + rj * (ap - shift);
                }
            }
        }
    }
}

/// Symmetrize: `(M + M^T) / 2`.
fn symmetrize(m: &[Vec<Scalar>]) -> Vec<Vec<Scalar>> {
    let n = m.len();
    let half: Scalar = 1.0 / 2.0;
    let mut out = vec![vec![0.0; n]; n];
    for i in 0..n {
        for j in 0..n {
            out[i][j] = half * (m[i][j] + m[j][i]);
        }
    }
    out
}

/// Symmetric eigenvalues via Jacobi rotation method (`O(d³)`). Returns sorted ascending.
fn jacobi_eigenvalues_raw(m_in: &[Vec<Scalar>]) -> Vec<Scalar> {
    let n = m_in.len();
    if n == 0 {
        return Vec::new();
    }
    if n == 1 {
        return vec![m_in[0][0]];
    }
    let tol: Scalar = 1e-12;
    let mut a: Vec<Vec<Scalar>> = m_in.to_vec();
    let max_iter = 100 * n * n;
    for _iter in 0..max_iter {
        let mut p = 0usize;
        let mut q = 1usize;
        let mut max_off: Scalar = 0.0;
        for (i, row_i) in a.iter().enumerate() {
            for (j, &val_ij) in row_i.iter().enumerate().skip(i + 1) {
                let val = val_ij.abs();
                if val > max_off {
                    max_off = val;
                    p = i;
                    q = j;
                }
            }
        }
        if max_off < tol {
            break;
        }
        let app = a[p][p];
        let aqq = a[q][q];
        let apq = a[p][q];
        let theta = (aqq - app) / (2.0 * apq);
        let t = if theta >= 0.0 {
            1.0 / (theta + (1.0 + theta * theta).sqrt())
        } else {
            1.0 / (theta - (1.0 + theta * theta).sqrt())
        };
        let c = 1.0 / (1.0 + t * t).sqrt();
        let s = t * c;
        a[p][p] = app - t * apq;
        a[q][q] = aqq + t * apq;
        a[p][q] = 0.0;
        a[q][p] = 0.0;
        for i in 0..n {
            if i != p && i != q {
                let aip = a[i][p];
                let aiq = a[i][q];
                a[i][p] = c * aip - s * aiq;
                a[p][i] = a[i][p];
                a[i][q] = s * aip + c * aiq;
                a[q][i] = a[i][q];
            }
        }
    }
    let mut eigs: Vec<Scalar> = (0..n).map(|i| a[i][i]).collect();
    eigs.sort_by(|x, y| x.partial_cmp(y).unwrap_or(std::cmp::Ordering::Equal));
    eigs
}

/// Detect whether the order-reversing involution `Q(i) = n - 1 - i` commutes with
/// symmetric matrix `m` (`m[Q(i)][Q(j)] == m[i][j]`), enabling Karapetiants–Samko `2×`
/// orthogonal block folding into `S_+` (`⌈n/2⌉`) and `S_-` (`⌊n/2⌋`).
fn detect_reversal_involution(m: &[Vec<Scalar>], tol: Scalar) -> Option<Vec<usize>> {
    let n = m.len();
    if n < 4 {
        return None;
    }
    let inv: Vec<usize> = (0..n).map(|i| n - 1 - i).collect();
    for i in 0..n {
        let qi = inv[i];
        for j in i..n {
            let qj = inv[j];
            if (m[qi][qj] - m[i][j]).abs() > tol {
                return None;
            }
        }
    }
    Some(inv)
}

/// Fold a symmetric matrix `m` commuting with involutive permutation `inv` (`inv[inv[i]] == i`)
/// via the Karapetiants–Samko orthogonal projectors `(I ± Q)/√2` into `S_+` and `S_-`,
/// returning exact sorted eigenvalues in `O((n/2)³)` work.
pub fn karapetiants_samko_folded_eigenvalues(
    m: &[Vec<Scalar>],
    inv: &[usize],
) -> Vec<Scalar> {
    let n = m.len();
    let mut seen = vec![false; n];
    let mut fixed: Vec<usize> = Vec::new();
    let mut pairs: Vec<(usize, usize)> = Vec::new();
    for i in 0..n {
        if seen[i] {
            continue;
        }
        let j = inv[i];
        seen[i] = true;
        if j == i {
            fixed.push(i);
        } else {
            seen[j] = true;
            pairs.push(if i < j { (i, j) } else { (j, i) });
        }
    }
    if pairs.is_empty() {
        return jacobi_eigenvalues_raw(m);
    }

    let inv_sqrt2: Scalar = (1.0 as Scalar / 2.0).sqrt();
    let half: Scalar = 1.0 / 2.0;
    let nf = fixed.len();
    let np = pairs.len();
    let d_plus = nf + np;

    // Orthonormal symmetric block S_+:
    //   fixed basis e_f; pair basis (e_i + e_j) / sqrt(2).
    let mut s_plus = vec![vec![0.0; d_plus]; d_plus];
    for (a, &fa) in fixed.iter().enumerate() {
        for (b, &fb) in fixed.iter().enumerate() {
            s_plus[a][b] = m[fa][fb];
        }
        for (p, &(pi, pj)) in pairs.iter().enumerate() {
            let v = (m[fa][pi] + m[fa][pj]) * inv_sqrt2;
            s_plus[a][nf + p] = v;
            s_plus[nf + p][a] = v;
        }
    }
    for (p, &(pi, pj)) in pairs.iter().enumerate() {
        for (q, &(qi, qj)) in pairs.iter().enumerate().skip(p) {
            let v = half * (m[pi][qi] + m[pi][qj] + m[pj][qi] + m[pj][qj]);
            s_plus[nf + p][nf + q] = v;
            s_plus[nf + q][nf + p] = v;
        }
    }

    // Orthonormal antisymmetric block S_-:
    //   pair basis (e_i - e_j) / sqrt(2).
    let mut s_minus = vec![vec![0.0; np]; np];
    for (p, &(pi, pj)) in pairs.iter().enumerate() {
        for (q, &(qi, qj)) in pairs.iter().enumerate().skip(p) {
            let v = half * ((m[pi][qi] - m[pi][qj]) - (m[pj][qi] - m[pj][qj]));
            s_minus[p][q] = v;
            s_minus[q][p] = v;
        }
    }

    let mut eigs = jacobi_eigenvalues_raw(&s_plus);
    eigs.extend(jacobi_eigenvalues_raw(&s_minus));
    eigs.sort_by(|x, y| x.partial_cmp(y).unwrap_or(std::cmp::Ordering::Equal));
    eigs
}

fn symmetric_eigenvalues(m_in: &[Vec<Scalar>]) -> Vec<Scalar> {
    let mut max_abs: Scalar = 1.0;
    for row in m_in {
        for &v in row {
            let av = v.abs();
            if av > max_abs {
                max_abs = av;
            }
        }
    }
    let tol: Scalar = 1e-13 * max_abs;
    if let Some(inv) = detect_reversal_involution(m_in, tol) {
        return karapetiants_samko_folded_eigenvalues(m_in, &inv);
    }
    jacobi_eigenvalues_raw(m_in)
}

/// Evaluate ρ_λ(β) for every partition λ ⊢ n, then emit per-block
/// PSD reports — **extended-braid version** accepting σ_avg crossings.
pub fn evaluate_all_blocks_letters(
    n: usize,
    braid_word: &[BraidLetter],
    q: Scalar,
) -> Vec<WedderburnBlockReport> {
    evaluate_all_blocks_letters_capped(n, braid_word, q, usize::MAX)
}

/// Variant that **skips partitions with `d_λ > max_dim`** to keep
/// compute tractable at large `n`, using `O(|w| d_λ²)` Hoefsmit block
/// products and Karapetiants–Samko folded symmetric eigensolves.
pub fn evaluate_all_blocks_letters_capped(
    n: usize,
    braid_word: &[BraidLetter],
    q: Scalar,
    max_dim: usize,
) -> Vec<WedderburnBlockReport> {
    if n < 2 {
        return Vec::new();
    }
    let h = q - 1.0 / q;
    let half_h = h / 2.0;
    let psd_tol: Scalar = 1e-9;
    let parts = partitions_of(n);
    parts
        .par_iter()
        .filter_map(|shape| {
            let (dim, block_gens) = seminormal_block_generators(shape, q);
            if dim > max_dim {
                return Some(WedderburnBlockReport {
                    partition: shape.clone(),
                    d_lambda: dim,
                    matrix_at_q_0_sym_eigvals: Vec::new(),
                    min_eigenvalue: None,
                    max_eigenvalue: None,
                    psd_symmetric_part: None,
                    skipped_dim_cap: true,
                });
            }
            let mut prod = vec![vec![0.0; dim]; dim];
            for (i, row) in prod.iter_mut().enumerate() {
                row[i] = 1.0;
            }
            for &letter in braid_word {
                let (idx, shift) = match letter {
                    BraidLetter::Pos(i) => (i.saturating_sub(1), 0.0),
                    BraidLetter::Inv(i) => (i.saturating_sub(1), h),
                    BraidLetter::Avg(i) => (i.saturating_sub(1), half_h),
                };
                if idx < block_gens.len() {
                    apply_hoefsmit_right(&mut prod, &block_gens[idx], shift);
                }
            }
            let sym = symmetrize(&prod);
            let eigs = symmetric_eigenvalues(&sym);
            let min_eig = eigs.first().copied().unwrap_or(0.0);
            let max_eig = eigs.last().copied().unwrap_or(0.0);
            Some(WedderburnBlockReport {
                partition: shape.clone(),
                d_lambda: dim,
                matrix_at_q_0_sym_eigvals: eigs,
                min_eigenvalue: Some(min_eig),
                max_eigenvalue: Some(max_eig),
                psd_symmetric_part: Some(min_eig >= -psd_tol),
                skipped_dim_cap: false,
            })
        })
        .collect()
}

/// Evaluate ρ_λ(β) for every partition λ ⊢ n, then emit per-block PSD reports.
pub fn evaluate_all_blocks(n: usize, braid_word: &[i32], q: Scalar) -> Vec<WedderburnBlockReport> {
    if n < 2 {
        return Vec::new();
    }
    let letters: Vec<BraidLetter> = braid_word
        .iter()
        .filter_map(|&g| {
            if g > 0 {
                Some(BraidLetter::Pos(g as usize))
            } else if g < 0 {
                Some(BraidLetter::Inv((-g) as usize))
            } else {
                None
            }
        })
        .collect();
    evaluate_all_blocks_letters_capped(n, &letters, q, usize::MAX)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn h2_electron_blocks() {
        let q = 1.1 + 97.0 / 10000.0;
        let blocks = evaluate_all_blocks(2, &[1, 1, 1], q);
        assert_eq!(blocks.len(), 2);
        for b in &blocks {
            assert_eq!(b.d_lambda, 1);
            assert_eq!(b.matrix_at_q_0_sym_eigvals.len(), 1);
            if b.partition == vec![2] {
                let expected = q.powi(3);
                assert!(
                    (b.matrix_at_q_0_sym_eigvals[0] - expected).abs() < 1e-9,
                    "trivial block: expected {} got {}",
                    expected,
                    b.matrix_at_q_0_sym_eigvals[0]
                );
            }
        }
    }

    #[test]
    fn h3_proton_borromean() {
        let q = 1.1 + 97.0 / 10000.0;
        let blocks = evaluate_all_blocks(3, &[1, -2, 1, -2, 1, -2], q);
        assert_eq!(blocks.len(), 3);
        let dims: Vec<usize> = blocks.iter().map(|b| b.d_lambda).collect();
        assert!(dims.contains(&1));
        assert!(dims.contains(&2));
    }

    #[test]
    fn karapetiants_samko_folding_matches_unfolded_jacobi() {
        let m = vec![
            vec![4.0, 1.0, -0.5, 0.25],
            vec![1.0, 3.0, 0.75, -0.5],
            vec![-0.5, 0.75, 3.0, 1.0],
            vec![0.25, -0.5, 1.0, 4.0],
        ];
        let inv = vec![3, 2, 1, 0];
        let e_raw = jacobi_eigenvalues_raw(&m);
        let e_fold = karapetiants_samko_folded_eigenvalues(&m, &inv);
        assert_eq!(e_raw.len(), e_fold.len());
        for (a, b) in e_raw.iter().zip(e_fold.iter()) {
            assert!((a - b).abs() < 1e-12, "eig mismatch: {a} vs {b}");
        }
    }
}
