//! tl-sweep-mpfr — batch CLI for `hecke_engine::tl_sweep_mpfr` (bean qou-sv7h).
//!
//! Input (stdin or --job FILE), JSON:
//! {"prec": 256, "q": "1.10997…", "digits": 60,
//!  "jobs": [{"name": "12C seq over", "program": [["o"], ["S", 3], ["c"], ["l"], …]}, …]}
//!
//! Output (stdout), JSON:
//! {"results": [{"name": …, "value": "<decimal>", "secs": …, "peak_width": …,
//!               "peak_dim": …, "peak_terms": …, "final_width": …, "steps": …}, …]}
//!
//! Widths are cached across jobs in one process. Progress goes to stderr.

use hecke_engine::tl_sweep_mpfr::{parse_op, Engine, Ring};
use serde::{Deserialize, Serialize};
use serde_json::Value;
use std::io::Read;
use std::time::Instant;

#[derive(Deserialize)]
struct Job {
    name: String,
    program: Vec<Vec<Value>>,
}

#[derive(Deserialize)]
struct Batch {
    prec: u32,
    q: String,
    #[serde(default = "default_digits")]
    digits: usize,
    #[serde(default)]
    log_every: usize,
    jobs: Vec<Job>,
}

fn default_digits() -> usize {
    60
}

#[derive(Serialize)]
struct JobResult {
    name: String,
    value: String,
    secs: f64,
    peak_width: usize,
    peak_dim: usize,
    peak_terms: usize,
    final_width: usize,
    steps: usize,
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let text = if args.len() == 3 && args[1] == "--job" {
        std::fs::read_to_string(&args[2]).expect("cannot read job file")
    } else {
        let mut s = String::new();
        std::io::stdin().read_to_string(&mut s).expect("cannot read stdin");
        s
    };
    let batch: Batch = serde_json::from_str(&text).expect("bad job JSON");
    let ring = Ring::new(&batch.q, batch.prec).unwrap_or_else(|e| fail(&e));
    let mut eng = Engine::new();
    let mut results = Vec::new();
    for job in &batch.jobs {
        let prog: Vec<_> = job
            .program
            .iter()
            .map(|it| {
                let tag = it[0].as_str().expect("op tag must be a string");
                let i = it.get(1).map(|v| v.as_u64().expect("index must be an integer") as usize);
                parse_op(tag, i).unwrap_or_else(|e| fail(&e))
            })
            .collect();
        let t = Instant::now();
        let name = job.name.clone();
        let (v, st) = eng.sweep_trace(&prog, &ring, |m| eprintln!("[tl-sweep-mpfr] {name}: {m}"), batch.log_every);
        let secs = t.elapsed().as_secs_f64();
        eprintln!("[tl-sweep-mpfr] {name}: done in {secs:.2}s (peak width {}, dim {})", st.peak_width, st.peak_dim);
        results.push(JobResult {
            name: job.name.clone(),
            value: v.to_string_radix(10, Some(batch.digits)),
            secs,
            peak_width: st.peak_width,
            peak_dim: st.peak_dim,
            peak_terms: st.peak_terms,
            final_width: st.final_width,
            steps: st.steps,
        });
    }
    println!("{}", serde_json::json!({"results": results}));
}

/// Print an error and exit with status 2.
fn fail(msg: &str) -> ! {
    eprintln!("tl-sweep-mpfr: {msg}");
    std::process::exit(2)
}
