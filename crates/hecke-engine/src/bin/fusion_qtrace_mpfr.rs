//! fusion-qtrace-mpfr — batch CLI for `hecke_engine::fusion_qtrace_mpfr`
//! (bean qou-sv7h; kernel of `computations/mtower_fusion_engine.py::qtrace`).
//!
//! Input (stdin), JSON. One group per (k, n); the blocks are shared by its jobs:
//! {"prec": 768, "digits": 120,
//!  "groups": [{"blocks": [{"weight": "<dec>", "dim": d,
//!                          "ops": [[[[r, "<a>", "<b>"], …] per column] per g]}, …],
//!              "jobs": [{"name": …, "letters": [[g, "<c+>", "<c->"], …]}, …]}]}
//!
//! Output (stdout), JSON: {"results": [{"name": …, "value": "<dec>", "secs": …}, …]}

use hecke_engine::fusion_qtrace_mpfr::{qtrace, Block, Letter};
use rug::Float;
use serde::Deserialize;
use serde_json::Value;
use std::io::Read;
use std::time::Instant;

#[derive(Deserialize)]
struct BlockIn {
    weight: String,
    dim: usize,
    ops: Vec<Vec<Vec<(usize, String, String)>>>,
}

#[derive(Deserialize)]
struct Job {
    name: String,
    letters: Vec<(usize, String, String)>,
}

#[derive(Deserialize)]
struct Group {
    blocks: Vec<BlockIn>,
    jobs: Vec<Job>,
}

#[derive(Deserialize)]
struct Batch {
    prec: u32,
    #[serde(default = "default_digits")]
    digits: usize,
    groups: Vec<Group>,
}

fn default_digits() -> usize {
    120
}

fn parse(s: &str, prec: u32) -> Float {
    match Float::parse(s) {
        Ok(p) => Float::with_val(prec, p),
        Err(e) => fail(&format!("bad decimal {s:?}: {e}")),
    }
}

fn main() {
    let mut text = String::new();
    std::io::stdin().read_to_string(&mut text).unwrap_or_else(|e| fail(&format!("stdin: {e}")));
    let batch: Batch = serde_json::from_str(&text).unwrap_or_else(|e| fail(&format!("bad job JSON: {e}")));
    let p = batch.prec;
    let mut results: Vec<Value> = Vec::new();
    for grp in &batch.groups {
        let blocks: Vec<Block> = grp
            .blocks
            .iter()
            .map(|b| Block {
                weight: parse(&b.weight, p),
                dim: b.dim,
                ops: b
                    .ops
                    .iter()
                    .map(|g| {
                        g.iter()
                            .map(|col| col.iter().map(|(r, a, bb)| (*r, parse(a, p), parse(bb, p))).collect())
                            .collect()
                    })
                    .collect(),
            })
            .collect();
        for job in &grp.jobs {
            let letters: Vec<Letter> = job
                .letters
                .iter()
                .map(|(g, cp, cm)| Letter { g: *g, cp: parse(cp, p), cm: parse(cm, p) })
                .collect();
            if let Some(bad) = letters.iter().find(|l| blocks.iter().any(|b| l.g >= b.ops.len())) {
                fail(&format!("job {}: generator {} not supplied", job.name, bad.g));
            }
            let t = Instant::now();
            let v = qtrace(&blocks, &letters, p);
            results.push(serde_json::json!({
                "name": job.name,
                "value": v.to_string_radix(10, Some(batch.digits)),
                "secs": t.elapsed().as_secs_f64(),
            }));
        }
    }
    println!("{}", serde_json::json!({ "results": results }));
}

/// Print an error and exit with status 2.
fn fail(msg: &str) -> ! {
    eprintln!("fusion-qtrace-mpfr: {msg}");
    std::process::exit(2)
}
