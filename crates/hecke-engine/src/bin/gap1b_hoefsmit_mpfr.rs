//! Batch MPFR JSON CLI for `gap1b_4he_tetrahedral_k4_flux_ring_probe.py`.
//!
//! Reads a single `Gap1bRequest` JSON payload on stdin (or `--job FILE`) and
//! writes a `Gap1bResponse` JSON payload to stdout. Zero `f64` arithmetic.

use hecke_engine::gap1b_hoefsmit_mpfr::{evaluate_gap1b_mpfr, Gap1bRequest};
use std::io::Read;

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let input = if args.len() == 3 && args[1] == "--job" {
        std::fs::read_to_string(&args[2]).expect("failed to read --job file")
    } else {
        let mut buf = String::new();
        std::io::stdin()
            .read_to_string(&mut buf)
            .expect("failed to read Gap1bRequest JSON from stdin");
        buf
    };
    let req: Gap1bRequest = serde_json::from_str(&input).expect("invalid Gap1bRequest JSON");
    let resp = evaluate_gap1b_mpfr(&req);
    println!(
        "{}",
        serde_json::to_string(&resp).expect("failed to serialize Gap1bResponse")
    );
}
