//! Certified categorical q\*-test runner (N = 5 validation, N = 6 rung).
//!
//! Reproduces the four gates of the Python N=5 reference (PR #4034) with the
//! Rust `tl_cable` engine, and extends the same construction to N = 6
//! (`cN = 5` cable, TL₁₅ = 9 694 845 diagrams). Real MPFR arithmetic.
//!
//! Usage:
//!   tl-cable-qstar 5        # validate against the #4034 witness (TL₁₂)
//!   tl-cable-qstar 6        # the N=6 rung (TL₁₅ — large offline compute)
//!
//! auditOnly; no c_k wired; no fit.

use hecke_engine::tl_cable::{jp, TlEngine, MAXP, PREC};
use rug::ops::Pow;
use rug::Float;
use rustc_hash::FxHashMap;
use std::cmp::Ordering;
use std::io::Write;
use std::time::Instant;

fn fi(v: i32) -> Float {
    Float::with_val(PREC, v)
}

fn fparse(s: &str) -> Float {
    Float::with_val(PREC, Float::parse(s).expect("valid decimal string"))
}

fn fpow10(exp: i32) -> Float {
    Float::with_val(PREC, fi(10).pow(exp))
}

fn fstr(v: &Float, digits: usize) -> String {
    v.to_string_radix(10, Some(digits))
}

/// Integer power `base^k` (exact sign for negative base).
fn fpowi(base: &Float, k: i32) -> Float {
    Float::with_val(PREC, base.pow(k))
}

const BRAID_5_2: [i32; 6] = [1, 1, 1, 2, -1, 2]; // B₃, writhe 4
const BRAID_4_1: [i32; 4] = [1, -2, 1, -2]; // B₃, writhe 0
const Q_STAR_STR: &str = "1.10997859303152"; // provenance-ok: q* (decay-sector root of S(q)), not q0

// --------- Masbaum trusted tower J'_{K_p}(N) at real q (Rmk 5.2), p = ±1 ------

/// c'_{n,p} for p = 1, −1 (Masbaum eq. before (35)); a = √q.
fn c_prime(n: i32, p: i32, a: &Float) -> Float {
    let e = (n * (n + 3)) / 2; // always integer
    match p {
        1 => {
            let s = if n % 2 == 0 { 1 } else { -1 };
            Float::with_val(PREC, fi(s) * fpowi(a, e))
        }
        -1 => fpowi(a, -e),
        _ => panic!("c_prime: p must be ±1 here"),
    }
}

/// f̃_{K_p,n} = (−1)^n · a^{−n(n+1)} · a^{n(n+3)/2} · c'_{n,p}.
fn f_tilde(n: i32, p: i32, a: &Float) -> Float {
    let sign = if n % 2 == 0 { 1 } else { -1 };
    let t = Float::with_val(PREC, fpowi(a, -(n * (n + 1))) * &fpowi(a, (n * (n + 3)) / 2));
    Float::with_val(PREC, fi(sign) * t) * c_prime(n, p, a)
}

/// J'_{K_p}(N) = Σ_{n<N} f̃_n (q^{1−N})_n (q^{1+N})_n  at real q.
fn j_twist(n_order: i32, p: i32, q: &Float) -> Float {
    let a = Float::with_val(PREC, q.clone().sqrt());
    let mut total = fi(0);
    let mut poch_m = fi(1);
    let mut poch_p = fi(1);
    for n in 0..n_order {
        if n > 0 {
            // poch_m *= 1 − q^{1−N} q^{n−1};  poch_p *= 1 − q^{1+N} q^{n−1}
            let em = 1 - n_order + (n - 1);
            let ep = 1 + n_order + (n - 1);
            poch_m *= &(fi(1) - fpowi(q, em));
            poch_p *= &(fi(1) - fpowi(q, ep));
        }
        let term = Float::with_val(PREC, f_tilde(n, p, &a) * &poch_m) * &poch_p;
        total += &term;
    }
    total
}

// -------------------------------- gate runner ---------------------------------

/// Catalan(n) = C(2n,n)/(n+1), the TL_n basis size.
fn catalan(n: usize) -> u128 {
    let mut c: u128 = 1;
    for i in 0..n as u128 {
        c = c * (2 * (n as u128) - i) / (i + 1);
    }
    c / (n as u128 + 1)
}

/// Available RAM in MB from /proc/meminfo (MemAvailable); 14000 MB fallback.
fn mem_available_mb() -> u64 {
    std::fs::read_to_string("/proc/meminfo")
        .ok()
        .and_then(|s| {
            s.lines()
                .find(|l| l.starts_with("MemAvailable:"))
                .and_then(|l| l.split_whitespace().nth(1))
                .and_then(|kb| kb.parse::<u64>().ok())
                .map(|kb| kb / 1000)
        })
        .unwrap_or(14_000)
}

fn log(t0: Instant, msg: &str) {
    println!("  [{:7}s] {}", t0.elapsed().as_secs(), msg);
    std::io::stdout().flush().ok();
}

fn main() {
    let n_target: i32 = std::env::args()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(5);
    let c_n = (n_target - 1) as usize; // cable width: N=5 → 4, N=6 → 5
    let k = 3usize; // 3-strand knot braids (B₃)

    // framing magnitude exponent fe = cN(cN+2)/2 (θ_{V_N} ribbon; may be half-int);
    // sign alternates (−1)^cN. writhe(5₂)=4 ⇒ framing power = 4·fe = 2·cN·(cN+2) (exact integer).
    let fe_num = c_n * (c_n + 2);
    let fe = Float::with_val(PREC, fe_num as u64) / 2;
    let fr_sign: i32 = if c_n % 2 == 0 { 1 } else { -1 };
    let framing_pow_5two = (2 * fe_num) as i32; // 48 (N=5), 70 (N=6)

    let t0 = Instant::now();
    println!("{}", "=".repeat(78));
    println!(
        " N={} categorical q*-test (JW {}-cable, TL{}={} diagrams) — Rust MPFR engine",
        n_target,
        c_n,
        c_n * k,
        catalan(c_n * k)
    );
    println!("{}", "=".repeat(78));

    // Optional gate selector for checkpointed runs across container windows:
    //   all (default) | G1 | G2 | G3 | T1 | T2 | T3
    let sel: String = std::env::args().nth(2).unwrap_or_else(|| "all".to_string());
    let want = |g: &str| sel == "all" || sel == g;

    // engines: G1 framing needs cN·2 (unknot 2-strand); G2/G3/T need cN·k, plus
    // the cN denominator engine (always). Build only what the selected gate uses.
    let mut strand_counts = vec![c_n];
    if want("G1") {
        strand_counts.push(c_n * 2);
    }
    if want("G2") || want("G3") || want("T1") || want("T2") || want("T3") {
        strand_counts.push(c_n * k);
    }
    strand_counts.sort_unstable();
    strand_counts.dedup();

    // ---- feasibility preflight: refuse cleanly rather than OOM-crash ----
    // The largest engine (TL_{cN·k}) sets the wall. Build peak ≈ basis + index
    // map + generator tables; TL₁₅ (N=6) ≈ 1.4 GB, TL₁₈ (N=7) ≈ 77 GB.
    let big = *strand_counts.last().unwrap();
    let cat = catalan(big);
    let bytes_per_diag: u128 = 76 + (big.saturating_sub(1) as u128) * 5;
    let build_peak_mb: u128 = cat * bytes_per_diag / 1_000_000;
    let avail_mb: u128 = mem_available_mb() as u128;
    println!(
        "  feasibility: TL{} = {} diagrams; est. build peak ≈ {}.{} GB; available ≈ {}.{} GB",
        big,
        cat,
        build_peak_mb / 1000,
        (build_peak_mb % 1000) / 100,
        avail_mb / 1000,
        (avail_mb % 1000) / 100,
    );
    if 2 * big > MAXP {
        eprintln!(
            "  REFUSED: TL{} needs {} boundary points but the engine's MAXP = {} \
             (supports up to n = {}). N={} (cN={}, n={}) requires raising MAXP.",
            big, 2 * big, MAXP, MAXP / 2, n_target, c_n, big
        );
        std::process::exit(3);
    }
    if build_peak_mb * 100 > 85 * avail_mb {
        let host_gb = (build_peak_mb * 13 + 9999) / 10_000;
        eprintln!(
            "  REFUSED: estimated build peak {}.{} GB exceeds 85% of available {}.{} GB. \
             TL{} (N={}) needs a larger host (~{} GB); this is a hardware wall, not a code limit.",
            build_peak_mb / 1000,
            (build_peak_mb % 1000) / 100,
            avail_mb / 1000,
            (avail_mb % 1000) / 100,
            big,
            n_target,
            host_gb,
        );
        std::process::exit(3);
    }

    log(t0, &format!("building TL engines {:?} ...", strand_counts));
    let mut engines: FxHashMap<usize, TlEngine> = FxHashMap::default();
    for &nn in &strand_counts {
        let e = TlEngine::build(nn);
        log(t0, &format!("  TL{} built ({} diagrams)", nn, e.ndiag));
        engines.insert(nn, e);
    }

    let q_star = fparse(Q_STAR_STR);
    let ckpt_dir = format!("computations/probes/checkpoints/n{}-cable-qstar", n_target);
    std::fs::create_dir_all(&ckpt_dir).ok();
    let write_ckpt = |gate: &str, v: serde_json::Value| {
        let p = format!("{}/{}.json", ckpt_dir, gate);
        let body = serde_json::to_string_pretty(&v).unwrap();
        if std::fs::write(&p, &body).is_err() {
            let b = format!("n{}-{}.json", n_target, gate);
            std::fs::write(&b, &body).ok();
        }
        println!("  checkpoint -> {}", p);
    };

    let ctrl_tol = fpow10(-18);

    // ---- G1: unknot ribbon framing at N (cheap, TL_{cN·2}) ----
    if want("G1") {
        log(t0, "[G1] unknot framing ...");
        let mut g1_ok = true;
        let mut fr_measured: Option<Float> = None;
        for qs_str in ["1.11", "0.95"] {
            let qs = fparse(qs_str);
            let jr = jp(&[1], 2, c_n, &qs, &engines);
            let fr = Float::with_val(PREC, fi(1) / &jr);
            let sqrt_qs = Float::with_val(PREC, qs.clone().sqrt());
            let expect = Float::with_val(PREC, fi(fr_sign) * fpowi(&sqrt_qs, fe_num as i32));
            let diff_fr = Float::with_val(PREC, &fr - &expect);
            let dev = Float::with_val(PREC, &diff_fr / &expect).abs();
            g1_ok &= dev < ctrl_tol;
            if fr_measured.is_none() {
                fr_measured = Some(fr.clone());
            }
            log(t0, &format!("    q={}: fr={}  rel={}", qs_str, fstr(&fr, 12), fstr(&dev, 6)));
        }
        println!("    G1 ribbon framing: {}", if g1_ok { "PASS" } else { "FAIL" });
        write_ckpt(
            "G1",
            serde_json::json!({
                "gate": "G1",
                "passed": g1_ok,
                "computed": if g1_ok { "1" } else { "0" },
                "fr_measured": fr_measured.as_ref().map(|v| fstr(v, 30)),
                "fr_sign": fr_sign,
                "fe": fstr(&fe, 10),
            }),
        );
    }

    // ---- G2: 4₁ (w=0, framing-free) vs trusted p=−1 tower at one q ----
    if want("G2") {
        log(t0, "[G2] 4₁ vs trusted p=−1 tower ...");
        let q2 = fparse("1.06");
        let jc = jp(&BRAID_4_1, k, c_n, &q2, &engines);
        let q2_sq = Float::with_val(PREC, &q2 * &q2);
        let q2_inv_sq = Float::with_val(PREC, fi(1) / &q2_sq);
        let jt = j_twist(n_target, -1, &q2_sq);
        let jt2 = j_twist(n_target, -1, &q2_inv_sq);
        let d1 = Float::with_val(PREC, &jc - &jt);
        let d2 = Float::with_val(PREC, &jc - &jt2);
        let e1 = Float::with_val(PREC, &d1 / &jt).abs();
        let e2 = Float::with_val(PREC, &d2 / &jt).abs();
        let err2 = if e1 <= e2 { e1 } else { e2 };
        let g2_ok = err2 < ctrl_tol;
        log(t0, &format!(
            "    cable={} tower={} rel={} {}",
            fstr(&jc, 16), fstr(&jt, 16), fstr(&err2, 6), if g2_ok { "PASS" } else { "FAIL" }
        ));
        write_ckpt(
            "G2",
            serde_json::json!({
                "gate": "G2",
                "passed": g2_ok,
                "computed": fstr(&err2, 30),
                "tolerance": "1e-18",
            }),
        );
    }

    // ---- G3: 4₁ amphichiral null at q* ----
    if want("G3") {
        log(t0, "[G3] 4₁ null at q* ...");
        let a41 = jp(&BRAID_4_1, k, c_n, &q_star, &engines);
        let q_star_inv = Float::with_val(PREC, fi(1) / &q_star);
        let b41 = jp(&BRAID_4_1, k, c_n, &q_star_inv, &engines);
        let diff_41 = Float::with_val(PREC, &a41 - &b41);
        let null_rel = Float::with_val(PREC, &diff_41 / &a41).abs();
        let g3_ok = null_rel < ctrl_tol;
        log(t0, &format!(
            "    |B(4₁;q*)|/|J| = {} {}",
            fstr(&null_rel, 6), if g3_ok { "PASS" } else { "FAIL" }
        ));
        write_ckpt(
            "G3",
            serde_json::json!({
                "gate": "G3",
                "passed": g3_ok,
                "computed": fstr(&null_rel, 30),
                "tolerance": "1e-18",
            }),
        );
    }

    // ---- T1/T2/T3: B(5₂) at q*−h, q*, q*+h (each an independent checkpoint) ----
    let h = Float::with_val(PREC, fi(2) * fpow10(-8));
    let pts = [
        Float::with_val(PREC, &q_star - &h),
        q_star.clone(),
        Float::with_val(PREC, &q_star + &h),
    ];
    let j5f = |q: &Float| -> Float {
        let q_inv = Float::with_val(PREC, fi(1) / q);
        let jj = jp(&BRAID_5_2, k, c_n, q, &engines);
        let jm = jp(&BRAID_5_2, k, c_n, &q_inv, &engines);
        let fp = framing_pow_5two; // fr⁴ = q^{4·fe}
        Float::with_val(PREC, fpowi(q, fp) * &jj - fpowi(&q_inv, fp) * &jm) / 2
    };
    for i in 0..3 {
        let gate = format!("T{}", i + 1);
        if want(&gate) {
            log(t0, &format!("[{}] B(5₂) at point {}/3 ...", gate, i + 1));
            let b = j5f(&pts[i]);
            log(t0, &format!("    B = {}", fstr(&b, 16)));
            write_ckpt(&gate, serde_json::json!({"gate": gate, "B": fstr(&b, 40)}));
        }
    }

    println!("  ({}s total)", t0.elapsed().as_secs());

    // ---- aggregate: combine the 6 checkpoints into the final results witness ----
    if sel == "all" || sel == "aggregate" {
        aggregate(n_target, c_n, k, &ckpt_dir);
    }
}

/// Read a checkpoint JSON field.
fn ckpt_read(dir: &str, gate: &str) -> Option<serde_json::Value> {
    let p = format!("{}/{}.json", dir, gate);
    let s = std::fs::read_to_string(&p).ok()?;
    serde_json::from_str(&s).ok()
}

fn get_mpfr(v: &serde_json::Value, key: &str) -> Option<Float> {
    let item = v.get(key)?;
    let s = match item {
        serde_json::Value::String(st) => st.clone(),
        serde_json::Value::Number(num) => num.to_string(),
        _ => return None,
    };
    Float::parse(&s).ok().map(|p| Float::with_val(PREC, p))
}

fn mpfr_sign(v: &Float) -> i32 {
    match v.cmp0() {
        Some(Ordering::Greater) => 1,
        Some(Ordering::Less) => -1,
        _ => 0,
    }
}

/// Combine the six gate checkpoints (G1,G2,G3,T1,T2,T3) into the final results
/// witness + the 3-point certificate. Missing checkpoints are reported so a
/// partially-run N=6 is transparent.
fn aggregate(n_target: i32, c_n: usize, k: usize, ckpt_dir: &str) {
    let mut assertions: Vec<serde_json::Value> = Vec::new();
    let mut all_present = true;
    let mut all_passed = true;
    let get_bool = |v: &serde_json::Value, key: &str| v.get(key).and_then(|x| x.as_bool());

    let ctrl_tol = fpow10(-18);

    // G1, G2, G3
    for (gate, name, src) in [
        ("G1", format!("gate_unknot_ribbon_framing_N{}", n_target),
         "fr = ±q^{cN(cN+2)/2} ribbon framing (sign (−1)^cN) from the writhe-1 unknot".to_string()),
        ("G2", format!("gate_41_N{}_matches_trusted_tower", n_target),
         format!("4₁ {}-cable J' (framing-free) = trusted Masbaum p=−1 tower", c_n)),
        ("G3", format!("gate_41_N{}_null_at_qstar", n_target),
         "B(4₁;q*) = 0 — mirror/bar control".to_string()),
    ] {
        match ckpt_read(ckpt_dir, gate) {
            Some(v) => {
                let computed = get_mpfr(&v, "computed");
                let (tol_str, passed) = if gate == "G1" {
                    ("0.5", get_bool(&v, "passed").unwrap_or(false))
                } else {
                    ("1e-18", computed.as_ref().map(|c| c < &ctrl_tol).unwrap_or(false))
                };
                all_passed &= passed;
                assertions.push(serde_json::json!({
                    "name": name,
                    "computed": computed.as_ref().map(|c| fstr(c, 30)),
                    "expected": if gate == "G1" { "1" } else { "0" },
                    "tolerance": tol_str,
                    "passed": passed,
                    "source": src,
                }));
            }
            None => { all_present = false; println!("  MISSING checkpoint {}", gate); }
        }
    }

    // T certificate from the 3 B samples
    let bs: Vec<Option<Float>> = (1..=3)
        .map(|i| ckpt_read(ckpt_dir, &format!("T{}", i)).and_then(|v| get_mpfr(&v, "B")))
        .collect();
    let two_h = Float::with_val(PREC, fi(4) * fpow10(-8));
    let cert_limit = Float::with_val(PREC, fi(1) / 100);
    let (b_star, slope_rel, cert, no_zero, signs) = if bs.iter().all(|b| b.is_some()) {
        let bv: Vec<&Float> = bs.iter().map(|b| b.as_ref().unwrap()).collect();
        let b_star = bv[1].clone();
        let s_vec: Vec<i32> = bv.iter().map(|v| mpfr_sign(v)).collect();
        let sc = s_vec.windows(2).filter(|w| w[0] != w[1]).count();
        let b_nonzero = b_star.cmp0().map(|o| o != Ordering::Equal).unwrap_or(false);
        let (slope_rel, cert, no_zero) = if b_nonzero {
            let diff = Float::with_val(PREC, bv[2] - bv[0]).abs();
            let b_abs = Float::with_val(PREC, b_star.clone().abs());
            let slope = Float::with_val(PREC, &diff / &b_abs) / &two_h;
            let c_val = Float::with_val(PREC, &slope * &two_h);
            let nz = sc == 0 && c_val < cert_limit;
            (Some(slope), Some(c_val), nz)
        } else {
            (None, None, false)
        };
        all_passed &= no_zero;
        assertions.push(serde_json::json!({
            "name": format!("N{}_no_qstar_zero_certificate", n_target),
            "computed": if no_zero { "1" } else { "0" },
            "expected": "1",
            "tolerance": "0.5",
            "passed": no_zero,
            "source": "3-point + slope-bound certificate: same sign at q*±2e-8 and q*, slope·window ≪ 1",
        }));
        (Some(b_star), slope_rel, cert, no_zero, s_vec)
    } else {
        all_present = false;
        for i in 1..=3 { if bs[i-1].is_none() { println!("  MISSING checkpoint T{}", i); } }
        (None, None, None, false, vec![])
    };

    let all_passed = all_passed && all_present;
    println!("{}", "=".repeat(78));
    println!("  N={} aggregate: all_present={} allPassed={}", n_target, all_present, all_passed);
    if let Some(ref b) = b_star {
        println!(
            "  B(q*) = {}  signs = {:?}  slope ≈ {}  cert = {}  no_zero={}",
            fstr(b, 12),
            signs,
            slope_rel.as_ref().map(|v| fstr(v, 6)).unwrap_or_else(|| "inf".to_string()),
            cert.as_ref().map(|v| fstr(v, 6)).unwrap_or_else(|| "inf".to_string()),
            no_zero
        );
    }

    let out = serde_json::json!({
        "engine": "hecke-engine (rust, tl_cable, 192-bit MPFR gates)",
        "n_target": n_target,
        "cable_width": c_n,
        "tl_strands": c_n * k,
        "assertions": assertions,
        "allPassed": all_passed,
        "all_present": all_present,
        "B_qstar": b_star.as_ref().map(|v| fstr(v, 40)),
        "B_samples": [
            bs[0].as_ref().map(|v| fstr(v, 40)),
            bs[1].as_ref().map(|v| fstr(v, 40)),
            bs[2].as_ref().map(|v| fstr(v, 40)),
        ],
        "rel_slope": slope_rel.as_ref().map(|v| fstr(v, 20)),
        "certificate_s2h": cert.as_ref().map(|v| fstr(v, 20)),
        "signs": signs,
    });
    let out_path = format!("computations/probes/qbeta-5two-n{}-cable-qstar-rust.results.json", n_target);
    let body = serde_json::to_string_pretty(&out).unwrap();
    if std::fs::write(&out_path, &body).is_err() {
        std::fs::write(format!("n{}-results.json", n_target), &body).ok();
    }
    println!("  results -> {}", out_path);
    std::process::exit(if all_passed { 0 } else { 1 });
}
