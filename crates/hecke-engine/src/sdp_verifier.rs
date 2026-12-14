//! Phase R5-minimal: Wedderburn-block PSD-cone verifier with Yudovich cosymmetry
//! active-face closed-form `α*` quotient (`qou-ca1y`, `yudovich1991`).
//!
//! For a candidate Hecke element `T_w`, poses
//!
//! ```text
//!     find  α* := max{α ∈ [0, 1] :
//!         α · ρ_λ(T_w)_sym + (1 − α) · I_{d_λ}  ⪰ 0  ∀ λ ⊢ n}
//! ```
//!
//! Every mode with eigenvalue `ε_i ≥ 0` satisfies `α ε_i + (1 − α) ≥ min(ε_i, 1) ≥ 0`
//! across all `α ∈ [0, 1]` and lies in the cosymmetry-inactive slack complement.
//! Projecting onto the active minimum-eigenvalue face `ε_min = min_{λ, i} ε_i(λ)` yields
//! the exact closed-form SDP value without bisection or repeated block evaluations:
//!
//! - `ε_min ≥ −tol`  ⇒  `α* = 1`, `min_eigenvalue_at_alpha_star = ε_min`
//! - `ε_min < −tol`  ⇒  `α* = 1 / (1 − ε_min) ∈ (0, 1)`, `min_eigenvalue_at_alpha_star = 0`.

use crate::gb_nf_reducer::BraidLetter;
use crate::joint_tower_sdp_certificate::WedderburnBlockReport;
use crate::wedderburn_psd::{evaluate_all_blocks, evaluate_all_blocks_letters_capped};

type Scalar = f64;

/// Result of the PSD-cone verifier.
#[derive(Debug, Clone)]
pub struct SdpVerifierReport {
    pub n: usize,
    pub q0: Scalar,
    /// Optimal mixing `α* ∈ [0, 1]`.
    pub alpha_star: Scalar,
    pub solver_status: String,
    pub n_blocks: usize,
    pub block_dims: Vec<usize>,
    pub iterations: u32,
    /// Min eigenvalue across all evaluated blocks at `α = α*`.
    pub min_eigenvalue_at_alpha_star: Scalar,
}

/// Exact Yudovich cosymmetry active-face `α*` extraction from pre-evaluated Wedderburn blocks
/// (`O(Σ d_λ)` single pass, `0` redundant block builds, `0` bisection steps).
pub fn solve_alpha_psd_from_blocks(
    n: usize,
    q: Scalar,
    blocks: &[WedderburnBlockReport],
) -> SdpVerifierReport {
    let block_dims: Vec<usize> = blocks.iter().map(|b| b.d_lambda).collect();
    let n_blocks = blocks.len();
    if n < 2 || blocks.is_empty() {
        return SdpVerifierReport {
            n,
            q0: q,
            alpha_star: 1.0,
            solver_status: "trivial n < 2 (feasible at α = 1)".to_string(),
            n_blocks,
            block_dims,
            iterations: 1,
            min_eigenvalue_at_alpha_star: 1.0,
        };
    }

    let mut global_min = Scalar::INFINITY;
    for b in blocks {
        for &e in &b.matrix_at_q_0_sym_eigvals {
            if e < global_min {
                global_min = e;
            }
        }
    }

    let psd_tol: Scalar = 1e-9;
    if !global_min.is_finite() || global_min >= -psd_tol {
        let min_rep = if global_min.is_finite() { global_min } else { 1.0 };
        return SdpVerifierReport {
            n,
            q0: q,
            alpha_star: 1.0,
            solver_status: "feasible at α = 1 (Yudovich active-face quotient)".to_string(),
            n_blocks,
            block_dims,
            iterations: 1,
            min_eigenvalue_at_alpha_star: min_rep,
        };
    }

    let alpha_star = 1.0 / (1.0 - global_min);
    let min_at_star = alpha_star * global_min + (1.0 - alpha_star);
    SdpVerifierReport {
        n,
        q0: q,
        alpha_star,
        solver_status: format!(
            "analytic Yudovich active-face quotient in 1 step; gap (1 − α*) = {:.4e}",
            1.0 - alpha_star
        ),
        n_blocks,
        block_dims,
        iterations: 1,
        min_eigenvalue_at_alpha_star: min_at_star,
    }
}

/// Evaluate all Wedderburn blocks once and extract `α* ∈ [0, 1]` on the active face.
pub fn solve_alpha_psd(n: usize, braid_word: &[i32], q: Scalar) -> SdpVerifierReport {
    if n < 2 {
        return solve_alpha_psd_from_blocks(n, q, &[]);
    }
    let blocks = evaluate_all_blocks(n, braid_word, q);
    solve_alpha_psd_from_blocks(n, q, &blocks)
}

/// Extended `BraidLetter` variant of `solve_alpha_psd` skipping blocks with `d_λ > max_dim`.
pub fn solve_alpha_psd_letters(
    n: usize,
    braid_word: &[BraidLetter],
    q: Scalar,
    max_dim: usize,
) -> SdpVerifierReport {
    if n < 2 {
        return solve_alpha_psd_from_blocks(n, q, &[]);
    }
    let blocks = evaluate_all_blocks_letters_capped(n, braid_word, q, max_dim);
    solve_alpha_psd_from_blocks(n, q, &blocks)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn proton_borromean_alpha_one() {
        let q = 1.1 + 97.0 / 10000.0;
        let report = solve_alpha_psd(3, &[1, -2, 1, -2, 1, -2], q);
        assert!(
            report.alpha_star > 1.0 - 1e-3,
            "α* = {} expected ≈ 1.0",
            report.alpha_star
        );
        assert_eq!(report.n_blocks, 3);
    }

    #[test]
    fn deuteron_alpha_quantifies_gap() {
        let q = 1.1 + 97.0 / 10000.0;
        let report = solve_alpha_psd(3, &[1, -2, 1, 1, 1, -2], q);
        assert_eq!(report.n_blocks, 3);
        assert!(
            report.alpha_star >= 0.0 && report.alpha_star <= 1.0,
            "α* = {} should be in [0,1]",
            report.alpha_star
        );
        assert!(
            report.alpha_star < 1.0 - 1e-4,
            "α* = {} expected < 1 since standard block NOT PSD",
            report.alpha_star
        );
        assert!(
            report.min_eigenvalue_at_alpha_star.abs() < 1e-12,
            "min eig at α* = {} should be ≈ 0 (on PSD boundary)",
            report.min_eigenvalue_at_alpha_star
        );
    }
}
