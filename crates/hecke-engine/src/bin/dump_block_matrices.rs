//! Dump per-Wedderburn-block ρ_λ(T_w) matrices for an atom's braid
//! word at q_0. Lets us audit the d_λ ≥ 4 sign-convention question
//! flagged in `docs/audits/h3-alpha-star-investigation.md` (the
//! ³H/8_11 anomaly).
//!
//! Usage:
//!   cargo run --release --bin dump-block-matrices -- --atom tritium-3H
//!   cargo run --release --bin dump-block-matrices -- --atom proton
//!
//! Atoms (registry below):
//!   proton       — Borromean σ_1 σ_2^{-1} σ_1 σ_2^{-1} on B_3
//!   neutron      — Borromean σ_1 σ_2^{-1} σ_1 σ_2^{-1} on B_3
//!   helium3-3He  — Borromean σ_1^{-1} σ_2 (×3) on B_3
//!   tritium-3H   — 14-letter word on B_5 (see joint-tower-sdp-rust witness)
//!
//! Output: pretty-printed JSON to stdout, one block per partition λ.

use hecke_engine::dense_la_mpfr::{
    dense_dense_mul_mpfr, invert_matrix_h_mpfr, sparse_to_dense_mpfr,
};
use hecke_engine::seminormal::partitions_of;
use hecke_engine::seminormal_mpfr::seminormal_matrices_mpfr;
use hecke_engine::wedderburn_psd::evaluate_all_blocks;
use rug::Float;

// Substrate q_0 — solved at MPFR precision via `qou_constants::q0::proton`
// (PROTON pin since 2026-08-15). `gram::Q_0` is kept solely for the
// `evaluate_all_blocks` PSD report boundary.
use hecke_engine::gram::Q_0;

const MPFR_DPS: u32 = 77;
const MPFR_PREC: u32 = 256;

fn build_block_matrix(
    n_strands: usize,
    braid_word: &[i32],
    shape: &[usize],
    q_str: &str,
    q: &Float,
) -> Vec<Vec<Float>> {
    let h = Float::with_val(MPFR_PREC, q) - Float::with_val(MPFR_PREC, q.clone().recip());
    let sparse_gens = seminormal_matrices_mpfr(shape, q_str, MPFR_DPS);
    let dim = if sparse_gens.is_empty() {
        1
    } else {
        sparse_gens[0].len()
    };
    let dense_gens: Vec<Vec<Vec<Float>>> = sparse_gens
        .iter()
        .map(|sg| sparse_to_dense_mpfr(sg, dim, MPFR_PREC))
        .collect();
    let dense_inv_gens: Vec<Vec<Vec<Float>>> = dense_gens
        .iter()
        .map(|d| invert_matrix_h_mpfr(d, &h, MPFR_PREC))
        .collect();

    let mut prod: Vec<Vec<Float>> = (0..dim)
        .map(|i| {
            (0..dim)
                .map(|j| Float::with_val(MPFR_PREC, if i == j { 1 } else { 0 }))
                .collect()
        })
        .collect();
    let _ = n_strands;
    for &gen in braid_word {
        let idx = gen.unsigned_abs() as usize - 1;
        if idx >= dense_gens.len() {
            continue;
        }
        let g = if gen > 0 {
            &dense_gens[idx]
        } else {
            &dense_inv_gens[idx]
        };
        prod = dense_dense_mul_mpfr(&prod, g, MPFR_PREC);
    }
    prod
}

fn registry(name: &str) -> Option<(usize, Vec<i32>)> {
    match name {
        "electron" => {
            // T_{2,3} = σ_1³ in B_2; closure = right-handed trefoil 3_1.
            Some((2, vec![1, 1, 1]))
        }
        "deuteron-2H" | "deuteron" => {
            // 6-letter word in B_3 from joint-tower-sdp-rust.witness.json:
            // σ_1 σ_2^{-1} σ_1 σ_1 σ_1 σ_2^{-1}
            Some((3, vec![1, -2, 1, 1, 1, -2]))
        }
        "proton" | "neutron" => {
            // 6-letter Borromean from joint-tower-sdp-rust.witness.json:
            // σ_1 σ_2^{-1} σ_1 σ_2^{-1} σ_1 σ_2^{-1}
            Some((3, vec![1, -2, 1, -2, 1, -2]))
        }
        "proton-H5" | "neutron-H5" => {
            // Same Borromean, Markov-stabilized H_3 → H_5 by appending
            // σ_3 σ_4. The Markov closure is unchanged; the
            // representation lives in H_5. Used to discriminate the
            // d_λ ≥ 4 H2 hypothesis from the ³H investigation.
            Some((5, vec![1, -2, 1, -2, 1, -2, 3, 4]))
        }
        "helium3-3He" | "3He" => {
            // L_6a4 alternating: σ_1^{-1} σ_2 σ_1^{-1} σ_2 σ_1^{-1} σ_2
            Some((3, vec![-1, 2, -1, 2, -1, 2]))
        }
        "tritium-3H" | "3H" => {
            // 14-letter word from joint-tower-sdp-rust.witness.json
            Some((5, vec![-1, 2, -3, 2, 1, -3, -3, 4, -3, -2, -3, -4, -3, 2]))
        }
        "natural-h5-cycle" => {
            // A "natural" 5-strand cycle that doesn't factor through any
            // H_{n-1}: σ_1 σ_2 σ_3 σ_4 σ_3 σ_2 σ_1. Discriminates
            // H2 (general d >= 4 Hoefsmit issue) from a stabilisation-
            // specific effect.
            Some((5, vec![1, 2, 3, 4, 3, 2, 1]))
        }
        "natural-h5-positive-half-twist" => {
            // The full positive half-twist Δ_5 of B_5:
            //    Δ_5 = (σ_1 σ_2 σ_3 σ_4)(σ_1 σ_2 σ_3)(σ_1 σ_2)(σ_1)
            // Δ^2 is central in B_n; Δ itself has a known PSD profile
            // in published Hoefsmit tables.
            Some((
                5,
                vec![1, 2, 3, 4, 1, 2, 3, 1, 2, 1],
            ))
        }
        _ => None,
    }
}

fn print_matrix(prefix: &str, m: &[Vec<Float>]) {
    for (i, row) in m.iter().enumerate() {
        print!("{prefix}row {i}: [");
        for (j, v) in row.iter().enumerate() {
            if j > 0 {
                print!(", ");
            }
            print!("{:>10.6}", v.to_f64());
        }
        println!("]");
    }
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let atom_name = args
        .iter()
        .position(|a| a == "--atom")
        .and_then(|i| args.get(i + 1))
        .map(String::as_str)
        .unwrap_or("tritium-3H");

    let (n_strands, braid_word) = match registry(atom_name) {
        Some(r) => r,
        None => {
            eprintln!(
                "Unknown atom '{atom_name}'. Try: proton, neutron, helium3-3He, tritium-3H"
            );
            std::process::exit(2);
        }
    };

    let q0_mpfr = qou_constants::q0::proton(MPFR_PREC);
    let q0_str = q0_mpfr.to_string_radix(10, Some(MPFR_DPS as usize));

    println!("# atom: {atom_name}");
    println!("# n_strands: {n_strands}");
    println!("# q_0: {Q_0}");
    println!("# braid_word: {braid_word:?}");
    println!();

    // PSD report (symmetric-part min eigenvalue per block, same as
    // sdp_verifier uses).
    let reports = evaluate_all_blocks(n_strands, &braid_word, Q_0);
    println!("## Wedderburn PSD report (symmetric-part eigenvalues)");
    println!("  λ                     d_λ  min eig (sym)  max eig (sym)  PSD?");
    let mut all_psd = true;
    let mut any_undetermined = false;
    for r in &reports {
        // A block skipped by the dimension cap has no verdict. Scoring it as
        // "not PSD" (which this did until 2026-08-29) turns "we did not look"
        // into "we looked and it failed" -- see bean qou-ia6f.
        let mark = match r.psd_symmetric_part {
            Some(true) => "✓",
            Some(false) => {
                all_psd = false;
                "✗"
            }
            None => {
                any_undetermined = true;
                "?"
            }
        };
        match (r.min_eigenvalue, r.max_eigenvalue) {
            (Some(lo), Some(hi)) => println!(
                "  {:<22} {:>3}  {:>13.6}  {:>13.6}  {}",
                format!("{:?}", r.partition),
                r.d_lambda,
                lo,
                hi,
                mark,
            ),
            _ => println!(
                "  {:<22} {:>3}  {:>13}  {:>13}  {}",
                format!("{:?}", r.partition),
                r.d_lambda,
                "skipped",
                "skipped",
                mark,
            ),
        }
    }
    println!(
        "  ALL PSD: {}",
        match (all_psd, any_undetermined) {
            (false, _) => "NO",
            (true, true) => "UNDETERMINED (some blocks skipped by the dim cap)",
            (true, false) => "YES (α* = 1)",
        }
    );
    println!();

    for shape in partitions_of(n_strands) {
        let m = build_block_matrix(n_strands, &braid_word, &shape, &q0_str, &q0_mpfr);
        let dim = m.len();
        println!("## λ = {shape:?},  d_λ = {dim}");
        if dim > 8 {
            println!("(matrix omitted — d_λ > 8; use --dim-limit override)");
        } else {
            print_matrix("  ", &m);
        }
        // Compute trace and Frobenius norm for quick audit at 256-bit MPFR precision.
        let mut trace = Float::with_val(MPFR_PREC, 0);
        for i in 0..dim {
            trace += &m[i][i];
        }
        let mut frob_sq = Float::with_val(MPFR_PREC, 0);
        for row in &m {
            for v in row {
                frob_sq += Float::with_val(MPFR_PREC, v * v);
            }
        }
        let frob = frob_sq.sqrt();
        println!(
            "  trace = {:.6}, Frobenius norm = {:.6}",
            trace.to_f64(),
            frob.to_f64()
        );
        // Min/max diagonal.
        let mut diag_min = Float::with_val(MPFR_PREC, rug::float::Special::Infinity);
        let mut diag_max = Float::with_val(MPFR_PREC, rug::float::Special::NegInfinity);
        for i in 0..dim {
            if m[i][i] < diag_min {
                diag_min = m[i][i].clone();
            }
            if m[i][i] > diag_max {
                diag_max = m[i][i].clone();
            }
        }
        println!(
            "  diag min = {:.6}, diag max = {:.6}",
            diag_min.to_f64(),
            diag_max.to_f64()
        );
        println!();
    }
}
