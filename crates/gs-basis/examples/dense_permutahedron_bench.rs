//! Benchmark and equality witness: sparse `BokutShiaoHecke::word_to_perm_basis` against
//! `DensePermutahedron::word_to_perm_basis_hybrid` (switch at n!/50), random positive words,
//! i64 coefficients with h = q0 = 1. Prints one JSON object (the witness) on stdout.
//!
//! No float in the witness (precision ratchet, `computations/witness_raw_float64_audit.py`):
//! timings are integer nanoseconds per word, the support fraction is the exact pair
//! `max_support / perm_count` (plus its reduced string), and the speedup is the ratio of the two
//! integer timings, written as a two-decimal string computed in integer arithmetic.
//!
//! `cargo run --release -p gs-basis --example dense_permutahedron_bench`
use gs_basis::{BokutShiaoHecke, DensePermutahedron};
use std::time::Instant;

fn main() {
    let mut seed: u64 = 12345;
    let mut rnd = |m: usize| -> usize {
        seed ^= seed << 13;
        seed ^= seed >> 7;
        seed ^= seed << 17;
        (seed % m as u64) as usize
    };
    let mut rows = Vec::new();
    let mut all_identical = true;
    for &n in &[6usize, 7, 8, 9] {
        for &lm in &[4usize, 8, 12] {
            let len = lm * n;
            let words = if n <= 7 { 10 } else { 2 };
            let ws: Vec<Vec<usize>> = (0..words)
                .map(|_| (0..len).map(|_| rnd(n - 1)).collect())
                .collect();
            let eng = BokutShiaoHecke::<i64>::with_quadratic(n, 1, 1);
            let d = DensePermutahedron::new(n);
            let t0 = Instant::now();
            let sp: Vec<_> = ws.iter().map(|w| eng.word_to_perm_basis(w)).collect();
            let ts = t0.elapsed().as_nanos() / words as u128;
            let t1 = Instant::now();
            let hy: Vec<_> = ws
                .iter()
                .map(|w| d.word_to_perm_basis_hybrid(&eng, w, 50))
                .collect();
            let th = (t1.elapsed().as_nanos() / words as u128).max(1);
            let max_support = sp.iter().map(|s| s.len()).max().unwrap();
            let perm_count = d.len();
            let g = gcd(max_support, perm_count);
            // ts / th to two decimals, rounded half up, in integers
            let centi = (ts * 100 + th / 2) / th;
            let speedup = format!("{}.{:02}", centi / 100, centi % 100);
            let identical = sp == hy;
            all_identical &= identical;
            rows.push(format!(
                "{{\"n\":{n},\"word_length\":{len},\"words\":{words},\"max_support\":{max_support},\"perm_count\":{perm_count},\"max_support_fraction\":\"{}/{}\",\"sparse_ns_per_word\":{ts},\"hybrid_ns_per_word\":{th},\"speedup\":\"{speedup}\",\"identical\":{identical}}}",
                max_support / g,
                perm_count / g
            ));
        }
    }
    // Provenance (bean qou-7aum): name the producer and the commit it ran at,
    // so the provenance audit can attribute this witness.
    let commit_sha = std::process::Command::new("git")
        .args(["rev-parse", "HEAD"])
        .output()
        .ok()
        .filter(|o| o.status.success())
        .map(|o| String::from_utf8_lossy(&o.stdout).trim().to_string())
        .filter(|s| !s.is_empty())
        .unwrap_or_else(|| "unknown".to_string());
    println!(
        "{{\"schema\":\"qou-witness/v1\",\"computation\":\"dense-permutahedron-sweep\",\"engine\":\"rust gs-basis\",\"scriptFile\":\"crates/gs-basis/examples/dense_permutahedron_bench.rs\",\"commitSha\":\"{commit_sha}\",\"switch_divisor\":50,\"coefficients\":\"i64, h = q0 = 1\",\"seed\":12345,\"q0Anchor\":\"independent\",\"q0AnchorReason\":\"integer timing benchmark at h = q0 = 1; the physical q0 is not read\",\"all_identical\":{all_identical},\"rows\":[{}]}}",
        rows.join(",")
    );
}

fn gcd(a: usize, b: usize) -> usize {
    if b == 0 {
        a
    } else {
        gcd(b, a % b)
    }
}
