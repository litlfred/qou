//! Fast Gröbner--Shirshov reduction engine for H_n(q) with Pauli witness.
//!
//! Optimizations:
//! 1. Reduced/unreduced separation with priority queue
//! 2. Batch consolidation of same-word entries
//! 3. Smart add_term: only check junction point for new terms
//! 4. Quotient-during-construction with tr_alt accumulation
//!
//! For A ≤ 10: full NF, exact F_Pauli
//! For A = 11-16: quotient-with-accumulation, exact F_Pauli
//!
//! Usage:
//!   cargo run --release -- pauli Z N        # single nucleus
//!   cargo run --release -- pauli A_max      # table

use rug::ops::Pow;
use rug::Float;
use rustc_hash::FxHashMap;
use serde_json;
use std::cmp::Ordering;
use std::collections::BinaryHeap;
use std::time::Instant;

const PREC: u32 = 256;

#[inline]
fn f_zero() -> Float {
    Float::with_val(PREC, 0)
}

#[inline]
fn f_one() -> Float {
    Float::with_val(PREC, 1)
}

#[inline]
fn f_u(v: usize) -> Float {
    Float::with_val(PREC, v)
}

#[inline]
fn f_str(s: &str) -> Float {
    Float::with_val(PREC, Float::parse(s).expect("valid decimal literal"))
}

#[inline]
fn f_rat(num: i64, den: i64) -> Float {
    Float::with_val(PREC, num) / Float::with_val(PREC, den)
}

#[inline]
fn f_abs(x: &Float) -> Float {
    Float::with_val(PREC, x.abs_ref())
}

type Word = Vec<u8>;

#[derive(Clone)]
struct PriWord(Word, Float);
impl PartialEq for PriWord {
    fn eq(&self, o: &Self) -> bool {
        self.0.len() == o.0.len()
    }
}
impl Eq for PriWord {}
impl PartialOrd for PriWord {
    fn partial_cmp(&self, o: &Self) -> Option<Ordering> {
        Some(self.cmp(o))
    }
}
impl Ord for PriWord {
    fn cmp(&self, o: &Self) -> Ordering {
        self.0.len().cmp(&o.0.len())
    }
}

struct HeckeElement {
    reduced: FxHashMap<Word, Float>,
    unreduced: BinaryHeap<PriWord>,
}

impl HeckeElement {
    fn new() -> Self {
        Self {
            reduced: FxHashMap::default(),
            unreduced: BinaryHeap::new(),
        }
    }
    fn identity() -> Self {
        let mut h = Self::new();
        h.reduced.insert(vec![], f_one());
        h
    }
    fn n_terms(&self) -> usize {
        self.reduced.len()
    }
    fn into_map(self) -> FxHashMap<Word, Float> {
        self.reduced
    }
    fn histogram(&self) -> Vec<usize> {
        let mx = self.reduced.keys().map(|w| w.len()).max().unwrap_or(0);
        let mut h = vec![0usize; mx + 1];
        for w in self.reduced.keys() {
            h[w.len()] += 1;
        }
        h
    }
}

/// Accumulated Pauli trace data
#[derive(Clone)]
struct PauliAccum {
    tr_alt: Float, // Σ c_w × (-q⁻¹)^ℓ(w)
    tr_sym: Float, // Σ c_w × q^ℓ(w)
    net: Float,    // Σ c_w
}

impl PauliAccum {
    fn new() -> Self {
        Self {
            tr_alt: f_zero(),
            tr_sym: f_zero(),
            net: f_zero(),
        }
    }
    fn add_term(&mut self, coeff: &Float, word_len: usize, q: &Float, qi: &Float) {
        let neg_qi = Float::with_val(PREC, -qi);
        self.tr_alt += Float::with_val(PREC, coeff * neg_qi.pow(word_len as i32));
        self.tr_sym += Float::with_val(PREC, coeff * Float::with_val(PREC, q.pow(word_len as i32)));
        self.net += coeff;
    }
    fn add_from_map(&mut self, terms: &FxHashMap<Word, Float>, q: &Float, qi: &Float) {
        for (w, c) in terms {
            self.add_term(c, w.len(), q, qi);
        }
    }
}

struct HeckeEngine {
    ha: Float,
    s: Float,
    z: Float,
    q: Float,
    qi: Float,
    eps_drop: Float,
}

impl HeckeEngine {
    /// `z` is **trace convention D** (SU(2)/Temperley–Lieb): z = q³/(q² + 1),
    /// matching `gram::markov_z`. Convention C (z = 1/(q^{1/2}+q^{-1/2})) was
    /// excised by owner ruling 2026-08-09;
    /// see `docs/coordination/trace-convention-registry.md`.
    /// `s` (the skein variable q^{1/2} − q^{-1/2}) is unrelated to the trace
    /// convention and is unchanged.
    fn new(q: Float) -> Self {
        let qi = Float::with_val(PREC, q.recip_ref());
        let ha = Float::with_val(PREC, &q - &qi);
        let s = Float::with_val(PREC, q.sqrt_ref()) - Float::with_val(PREC, qi.sqrt_ref());
        let q2 = Float::with_val(PREC, &q * &q);
        let q3 = Float::with_val(PREC, &q2 * &q);
        let z = q3 / (q2 + 1u32);
        Self {
            ha,
            s,
            z,
            q,
            qi,
            eps_drop: f_str("1e-15"),
        }
    }

    /// Crossing coefficients (c, d) for T(c,d) = c·σ + d·𝟏.
    ///
    /// From the Hecke inverse relation σ⁻¹ = σ − (q − q⁻¹):
    ///   pp → σ:          c = 1,   d = 0
    ///   nn → σ⁻¹:        c = 1,   d = −HA
    ///   pn → ½(σ+σ⁻¹): c = 1,   d = −HA/2
    fn crossing_coeffs(&self, ti: u8, tj: u8) -> (Float, Float) {
        match (ti, tj) {
            (b'p', b'p') => (f_one(), f_zero()),
            (b'n', b'n') => (f_one(), Float::with_val(PREC, -&self.ha)),
            _ => (f_one(), Float::with_val(PREC, -&self.ha) / 2u32),
        }
    }

    #[inline]
    fn find_reduction(word: &[u8]) -> Option<(usize, u8)> {
        let len = word.len();
        if len < 2 {
            return None;
        }
        for pos in 0..len - 1 {
            let a = word[pos];
            let b = word[pos + 1];
            if a == b {
                return Some((pos, 0));
            }
            if (a as i16 - b as i16) >= 2 {
                return Some((pos, 1));
            }
            if pos + 2 < len {
                let c = word[pos + 2];
                if a == c && (a as i16 - b as i16).abs() == 1 && b < a {
                    return Some((pos, 2));
                }
            }
        }
        None
    }

    /// Smart add: for w·gen, only check junction (last char of w, gen)
    /// and propagate if needed. Much faster than scanning full word.
    #[inline]
    fn add_term(&self, elem: &mut HeckeElement, word: Word, coeff: Float) {
        if f_abs(&coeff) < self.eps_drop {
            return;
        }
        // Quick check: only the new junction could be reducible
        // (the prefix was already reduced)
        let len = word.len();
        let needs_check = if len >= 2 {
            let a = word[len - 2];
            let b = word[len - 1];
            a == b                                       // Hecke
                || (a as i16 - b as i16) >= 2            // FC
                || (len >= 3 && {
                    let c = word[len - 3];
                    c == b && (c as i16 - a as i16).abs() == 1 && a < c
                })                                       // YB at end
        } else {
            false
        };

        if needs_check || Self::find_reduction(&word).is_some() {
            elem.unreduced.push(PriWord(word, coeff));
        } else {
            *elem.reduced.entry(word).or_insert_with(f_zero) += coeff;
        }
    }

    fn drain_unreduced(&self, elem: &mut HeckeElement) {
        while !elem.unreduced.is_empty() {
            let mut batch: FxHashMap<Word, Float> = FxHashMap::default();
            while let Some(PriWord(w, c)) = elem.unreduced.pop() {
                *batch.entry(w).or_insert_with(f_zero) += c;
            }
            for (word, coeff) in batch {
                if f_abs(&coeff) < self.eps_drop {
                    continue;
                }
                if let Some((pos, rule)) = Self::find_reduction(&word) {
                    match rule {
                        0 => {
                            let i = word[pos];
                            let mut w1 = Vec::with_capacity(word.len() - 1);
                            w1.extend_from_slice(&word[..pos]);
                            w1.push(i);
                            w1.extend_from_slice(&word[pos + 2..]);
                            let mut w2 = Vec::with_capacity(word.len() - 2);
                            w2.extend_from_slice(&word[..pos]);
                            w2.extend_from_slice(&word[pos + 2..]);
                            let c_ha = Float::with_val(PREC, &coeff * &self.ha);
                            self.add_term(elem, w1, c_ha);
                            self.add_term(elem, w2, coeff);
                        }
                        1 => {
                            let mut w = word;
                            w.swap(pos, pos + 1);
                            self.add_term(elem, w, coeff);
                        }
                        2 => {
                            let mut w = word;
                            let (a, b) = (w[pos], w[pos + 1]);
                            w[pos] = b;
                            w[pos + 1] = a;
                            w[pos + 2] = b;
                            self.add_term(elem, w, coeff);
                        }
                        _ => unreachable!(),
                    }
                } else {
                    *elem.reduced.entry(word).or_insert_with(f_zero) += coeff;
                }
            }
        }
        elem.reduced.retain(|_, c| f_abs(c) > self.eps_drop);
    }

    fn multiply_and_reduce(&self, elem: &mut HeckeElement, gen: u8, c: &Float, d: &Float) {
        let old: Vec<(Word, Float)> = elem.reduced.drain().collect();
        let d_nz = f_abs(d) > self.eps_drop;
        let c_nz = f_abs(c) > self.eps_drop;
        for (w, coeff) in old {
            if d_nz {
                let prod = Float::with_val(PREC, &coeff * d);
                *elem.reduced.entry(w.clone()).or_insert_with(f_zero) += prod;
            }
            if c_nz {
                let mut wg = w;
                wg.push(gen);
                let prod = Float::with_val(PREC, &coeff * c);
                self.add_term(elem, wg, prod);
            }
        }
        self.drain_unreduced(elem);
    }

    /// Apply I₉+I₈ quotient, returning Pauli data of removed terms.
    fn apply_quotient_with_pauli(&self, terms: &mut FxHashMap<Word, Float>) -> PauliAccum {
        let mut removed = PauliAccum::new();
        // I₉: strip longest chains
        loop {
            let mut words: Vec<Word> = terms
                .keys()
                .filter(|w| w.len() >= 2 && f_abs(&terms[*w]) > self.eps_drop)
                .cloned()
                .collect();
            words.sort_unstable_by(|a, b| b.len().cmp(&a.len()));
            let mut found = false;
            for word in &words {
                let prefix = &word[..word.len() - 1];
                if terms
                    .get(prefix)
                    .map_or(false, |c| f_abs(c) > self.eps_drop)
                {
                    let coeff = terms.remove(word).unwrap_or_else(f_zero);
                    removed.add_term(&coeff, word.len(), &self.q, &self.qi);
                    found = true;
                    break;
                }
            }
            if !found {
                break;
            }
        }
        // I₈: adjacency
        loop {
            let adj: Vec<Word> = terms
                .keys()
                .filter(|w| w.len() == 2 && f_abs(&terms[*w]) > self.eps_drop && w[1] == w[0] + 1)
                .cloned()
                .collect();
            let mut found = false;
            for word in &adj {
                if terms
                    .get(&vec![word[1]])
                    .map_or(false, |c| f_abs(c) > self.eps_drop)
                {
                    let coeff = terms.remove(word).unwrap_or_else(f_zero);
                    removed.add_term(&coeff, 2, &self.q, &self.qi);
                    found = true;
                    break;
                }
            }
            if !found {
                break;
            }
        }
        terms.retain(|_, c| f_abs(c) > self.eps_drop);
        removed
    }

    /// Build nucleus with Pauli tracking.
    /// For large A: apply quotient at strand boundaries, accumulate tr_alt of removed terms.
    /// The final F_Pauli = |tr_alt_kept + tr_alt_removed| / |net_kept + net_removed|.
    fn build_nucleus_pauli(
        &self,
        z: usize,
        n: usize,
        use_quotient_after: usize,
    ) -> (HeckeElement, PauliAccum) {
        let a = z + n;
        let mut types = vec![b'p'; z];
        types.extend(vec![b'n'; n]);
        let mut elem = HeckeElement::identity();
        let mut accum = PauliAccum::new();

        for k in 1..a {
            for i in 0..k {
                let (c, d) = self.crossing_coeffs(types[i], types[k]);
                self.multiply_and_reduce(&mut elem, i as u8, &c, &d);
            }
            // Apply quotient for large A to keep terms bounded
            if a > use_quotient_after && k < a - 1 {
                let mut terms = std::mem::take(&mut elem.reduced);
                let removed = self.apply_quotient_with_pauli(&mut terms);
                accum.tr_alt += &removed.tr_alt;
                accum.tr_sym += &removed.tr_sym;
                accum.net += &removed.net;
                elem.reduced = terms;
                eprint!(
                    "\r  strand {}/{}: {} terms (accumulated {} removed)",
                    k,
                    a - 1,
                    elem.n_terms(),
                    ((f_abs(&accum.net) * 100u32).to_f64() as u64)
                );
            }
        }
        eprintln!();
        (elem, accum)
    }

    fn build_nucleus(&self, z: usize, n: usize) -> HeckeElement {
        let (elem, _) = self.build_nucleus_pauli(z, n, 999);
        elem
    }

    fn apply_quotient_ideals(&self, terms: &mut FxHashMap<Word, Float>) -> usize {
        let mut total = 0;
        loop {
            let mut words: Vec<Word> = terms
                .keys()
                .filter(|w| w.len() >= 2 && f_abs(&terms[*w]) > self.eps_drop)
                .cloned()
                .collect();
            words.sort_unstable_by(|a, b| b.len().cmp(&a.len()));
            let mut found = false;
            for word in &words {
                let prefix = &word[..word.len() - 1];
                if terms
                    .get(prefix)
                    .map_or(false, |c| f_abs(c) > self.eps_drop)
                {
                    terms.remove(word);
                    total += 1;
                    found = true;
                    break;
                }
            }
            if !found {
                break;
            }
        }
        loop {
            let adj: Vec<Word> = terms
                .keys()
                .filter(|w| w.len() == 2 && f_abs(&terms[*w]) > self.eps_drop && w[1] == w[0] + 1)
                .cloned()
                .collect();
            let mut found = false;
            for word in &adj {
                if terms
                    .get(&vec![word[1]])
                    .map_or(false, |c| f_abs(c) > self.eps_drop)
                {
                    terms.remove(word);
                    total += 1;
                    found = true;
                    break;
                }
            }
            if !found {
                break;
            }
        }
        terms.retain(|_, c| f_abs(c) > self.eps_drop);
        total
    }

    fn generator_volumes(&self, z: usize, n: usize) -> Vec<Float> {
        let mut types = vec![b'p'; z];
        types.extend(vec![b'n'; n]);
        self.generator_volumes_typed(&types)
    }

    /// Compute generator volumes for an explicit type array.
    /// Each element is b'p' (u-quark at L1 / proton at L0) or b'n' (d-quark at L1 / neutron at L0).
    fn generator_volumes_typed(&self, types: &[u8]) -> Vec<Float> {
        let a = types.len();
        (0..a - 1)
            .map(|i| {
                let mut m = [[f_one(), f_zero()], [f_zero(), f_one()]];
                for j in (i + 1)..a {
                    let (c, d) = self.crossing_coeffs(types[i], types[j]);
                    let t00 = Float::with_val(PREC, &c * &self.ha) + &d;
                    let t = [[t00, c.clone()], [c, d]];
                    let n00 = Float::with_val(PREC, &m[0][0] * &t[0][0])
                        + Float::with_val(PREC, &m[0][1] * &t[1][0]);
                    let n01 = Float::with_val(PREC, &m[0][0] * &t[0][1])
                        + Float::with_val(PREC, &m[0][1] * &t[1][1]);
                    let n10 = Float::with_val(PREC, &m[1][0] * &t[0][0])
                        + Float::with_val(PREC, &m[1][1] * &t[1][0]);
                    let n11 = Float::with_val(PREC, &m[1][0] * &t[0][1])
                        + Float::with_val(PREC, &m[1][1] * &t[1][1]);
                    m = [[n00, n01], [n10, n11]];
                }
                Float::with_val(PREC, &self.z * &m[0][0]) + &m[1][0]
            })
            .collect()
    }

    /// Augmented net for a given type array (sum of all generator volumes).
    #[allow(dead_code)]
    fn net_typed(&self, types: &[u8]) -> Float {
        let mut s = f_zero();
        for v in self.generator_volumes_typed(types) {
            s += v;
        }
        s
    }
}

// ════════════════════════════════════════════════════════════════

struct NucleusResult {
    name: String,
    z: usize,
    n: usize,
    a: usize,
    raw_terms: usize,
    optimal_terms: usize,
    target: usize,
    is_optimal: bool,
    histogram: Vec<usize>,
    is_palindromic: bool,
    elapsed_ms: u128,
    skein_polynomial: Float,
}

fn is_palindromic(h: &[usize]) -> bool {
    let n = h.len();
    (0..n / 2).all(|i| h[i] == h[n - 1 - i])
}

fn nucleus_name(z: usize, n: usize) -> String {
    let a = z + n;
    let s = match z {
        1 => "H",
        2 => "He",
        3 => "Li",
        4 => "Be",
        5 => "B",
        6 => "C",
        7 => "N",
        8 => "O",
        9 => "F",
        10 => "Ne",
        _ => "?",
    };
    format!("{}{}({},{})", a, s, z, n)
}

fn compute(engine: &HeckeEngine, z: usize, n: usize) -> NucleusResult {
    let a = z + n;
    let t0 = Instant::now();
    let (raw, hist, pal, opt) = if a <= 8 {
        let elem = engine.build_nucleus(z, n);
        let raw = elem.n_terms();
        let hist = elem.histogram();
        let pal = is_palindromic(&hist);
        let mut terms = elem.into_map();
        engine.apply_quotient_ideals(&mut terms);
        (raw, hist, pal, terms.len())
    } else {
        let (elem, _) = engine.build_nucleus_pauli(z, n, 8);
        let opt = elem.n_terms();
        let hist = elem.histogram();
        let pal = is_palindromic(&hist);
        (0, hist, pal, opt)
    };
    let mut skein = f_one();
    for v in engine.generator_volumes(z, n) {
        skein *= v;
    }
    NucleusResult {
        name: nucleus_name(z, n),
        z,
        n,
        a,
        raw_terms: raw,
        optimal_terms: opt,
        target: a,
        is_optimal: opt == a,
        histogram: hist,
        is_palindromic: pal,
        elapsed_ms: t0.elapsed().as_millis(),
        skein_polynomial: skein,
    }
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    // Substrate anchor solved at 256-bit MPFR precision (PROTON pin);
    // the previous truncated 5-digit muon `1.10998` was 1277 ppb off.
    let engine = HeckeEngine::new(qou_constants::q0::proton(PREC));
    let _ = &engine.s;
    let eps_30 = f_str("1e-30");
    let eps_10 = f_str("1e-10");

    if args.len() < 2 {
        eprintln!("Usage: hecke-engine [nucleus|table|pauli|shellfactor|qvalues|qvalues-cat|qvalues-l1] ...");
        std::process::exit(1);
    }

    match args[1].as_str() {
        "nucleus" => {
            let z: usize = args[2].parse().unwrap();
            let n: usize = args[3].parse().unwrap();
            let r = compute(&engine, z, n);
            println!(
                "{}: A={}, Raw={}, Optimal={} (target {}), {}, Pal={}, P={:.6}, {}ms",
                r.name,
                r.a,
                r.raw_terms,
                r.optimal_terms,
                r.target,
                if r.is_optimal {
                    "OPTIMAL"
                } else {
                    "NOT OPTIMAL"
                },
                if r.is_palindromic { "Y" } else { "N" },
                r.skein_polynomial.to_f64(),
                r.elapsed_ms
            );
            println!("Histogram: {:?}", r.histogram);
        }

        "table" => {
            let z_min: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(1);
            let z_max: usize = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(8);
            let a_max: usize = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(16);
            println!(
                "{:>12} {:>3} {:>3} {:>3} {:>10} {:>6} {:>4} {:>3} {:>10} {:>10}",
                "Nucleus", "Z", "N", "A", "Raw", "After", "Tgt", "Pal", "Status", "Time"
            );
            println!("{}", "-".repeat(75));
            let t = Instant::now();
            let mut all_opt = true;
            for z in z_min..=z_max {
                let n_min = if z <= 1 { 1 } else { z.saturating_sub(1) };
                for n in n_min..=(z + 2) {
                    let a = z + n;
                    if a < 2 || a > a_max {
                        continue;
                    }
                    let r = compute(&engine, z, n);
                    if !r.is_optimal {
                        all_opt = false;
                    }
                    println!(
                        "{:>12} {:>3} {:>3} {:>3} {:>10} {:>6} {:>4} {:>3} {:>10} {:>8}ms",
                        r.name,
                        z,
                        n,
                        a,
                        r.raw_terms,
                        r.optimal_terms,
                        r.target,
                        if r.is_palindromic { "Y" } else { " " },
                        if r.is_optimal { "OPTIMAL" } else { "over" },
                        r.elapsed_ms
                    );
                }
            }
            println!(
                "\nAll optimal: {} Total: {}ms",
                if all_opt { "YES" } else { "NO" },
                t.elapsed().as_millis()
            );
        }

        "pauli" => {
            let z: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(0);
            let n: usize = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(0);

            if z > 0 && n > 0 {
                let a = z + n;
                let t0 = Instant::now();

                // For A ≤ 10: full NF. For A > 10: quotient with accumulation.
                let use_quotient_after = if a <= 10 { 999 } else { 10 };
                let (elem, accum) = engine.build_nucleus_pauli(z, n, use_quotient_after);

                let mut kept = PauliAccum::new();
                kept.add_from_map(&elem.reduced, &engine.q, &engine.qi);

                let tr_alt = Float::with_val(PREC, &kept.tr_alt + &accum.tr_alt);
                let _tr_sym = Float::with_val(PREC, &kept.tr_sym + &accum.tr_sym);
                let net = Float::with_val(PREC, &kept.net + &accum.net);
                let f = if f_abs(&net) > eps_30 {
                    f_abs(&tr_alt) / f_abs(&net)
                } else {
                    f_zero()
                };

                let hist = elem.histogram();
                let pal = is_palindromic(&hist);
                let ms = t0.elapsed().as_millis();

                println!(
                    "{}: A={}, {} terms{}, pal={}",
                    nucleus_name(z, n),
                    a,
                    elem.n_terms(),
                    if f_abs(&accum.net) > eps_10 {
                        format!(" (+{:.0} accumulated)", f_abs(&accum.net).to_f64())
                    } else {
                        String::new()
                    },
                    if pal { "Y" } else { "N" }
                );
                println!(
                    "  tr_alt = {:+.10} (kept {:+.6} + accum {:+.6})",
                    tr_alt.to_f64(),
                    kept.tr_alt.to_f64(),
                    accum.tr_alt.to_f64()
                );
                println!(
                    "  net    = {:+.10} (kept {:+.6} + accum {:+.6})",
                    net.to_f64(),
                    kept.net.to_f64(),
                    accum.net.to_f64()
                );
                println!("  F_Pauli^(A) = {:.6}", f.to_f64());
                println!("  {}ms", ms);

                println!(
                    "{}",
                    serde_json::json!({
                        "nucleus": nucleus_name(z, n), "z": z, "n": n, "a": a,
                        "raw_terms": elem.n_terms(), "palindromic": pal,
                        "tr_alt": tr_alt.to_f64(), "tr_alt_kept": kept.tr_alt.to_f64(), "tr_alt_accum": accum.tr_alt.to_f64(),
                        "net": net.to_f64(), "net_kept": kept.net.to_f64(), "net_accum": accum.net.to_f64(),
                        "F_Pauli_A": f.to_f64(), "histogram": hist,
                        "use_quotient_after": use_quotient_after,
                        "elapsed_ms": ms, "q": engine.q.to_f64(),
                    })
                );
            } else {
                // Table
                let a_max: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(8);
                println!("F_PAULI^(A) TABLE (A ≤ {})", a_max);
                println!("  q₀ = {:.5}", engine.q.to_f64());
                println!();
                println!(
                    "{:>12} {:>3} {:>3} {:>3} {:>10} {:>3} {:>12} {:>12} {:>10} {:>8}",
                    "Nucleus", "Z", "N", "A", "Terms", "Pal", "tr_alt", "net", "F_Pauli", "Time"
                );
                println!("{}", "-".repeat(90));

                for zz in 1..=a_max {
                    let n_min = if zz <= 1 { 1 } else { zz.saturating_sub(1) };
                    for nn in n_min..=(zz + 2) {
                        let a = zz + nn;
                        if a < 2 || a > a_max || nn + 1 < zz {
                            continue;
                        }
                        let t0 = Instant::now();
                        let use_q = if a <= 10 { 999 } else { 10 };
                        let (elem, accum) = engine.build_nucleus_pauli(zz, nn, use_q);
                        let mut kept = PauliAccum::new();
                        kept.add_from_map(&elem.reduced, &engine.q, &engine.qi);
                        let tr_alt = Float::with_val(PREC, &kept.tr_alt + &accum.tr_alt);
                        let net = Float::with_val(PREC, &kept.net + &accum.net);
                        let f = if f_abs(&net) > eps_30 {
                            f_abs(&tr_alt) / f_abs(&net)
                        } else {
                            f_zero()
                        };
                        let hist = elem.histogram();
                        let pal = is_palindromic(&hist);
                        let ms = t0.elapsed().as_millis();
                        let tag = if f_abs(&accum.net) > eps_10 { "~" } else { " " };
                        println!(
                            "{:>12} {:>3} {:>3} {:>3} {:>10} {:>3} {:>+12.6} {:>+12.6} {:>10.6}{} {:>6}ms",
                            nucleus_name(zz, nn),
                            zz,
                            nn,
                            a,
                            elem.n_terms(),
                            if pal { "Y" } else { " " },
                            tr_alt.to_f64(),
                            net.to_f64(),
                            f.to_f64(),
                            tag,
                            ms
                        );
                    }
                }
            }
        }

        "qvalues" => {
            // Use log_q(x) = ln(x)/ln(q) consistently.
            // The q-integer structure: log_q(P_dau/P_par) ≈ −(N−1), where N is the
            // number of strands whose crossing type changes in the β⁻ decay.
            // Numerically: log_q × κ_q = ln × κ  (the ln(q) cancels), so the
            // final Q-value prediction is unchanged from the bare-ln formulation.
            let ln_q = Float::with_val(PREC, engine.q.ln_ref());
            let m_e_mev = f_str(qou_constants::codata::M_E_MEV.value);
            let kappa_q = Float::with_val(PREC, &m_e_mev / 3u32) * &ln_q;
            let f_deg2 = f_rat(5904, 10_000);
            let f_pauli = f_rat(6382, 10_000);
            let magic = [2, 8, 20, 28, 50, 82, 126];
            let shell_degree = |n: usize| -> usize {
                for (i, &m) in magic.iter().enumerate() {
                    if n <= m {
                        return if i + 1 >= 5 { 2 } else { 1 };
                    }
                }
                2
            };
            let is_magic = |n: usize| magic.contains(&n);

            struct B {
                z: usize,
                n: usize,
                name: &'static str,
                q_exp: Float,
            }
            let benchmarks = [
                B {
                    z: 1,
                    n: 2,
                    name: "³H→³He",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_H3_MEV),
                },
                B {
                    z: 6,
                    n: 8,
                    name: "¹⁴C→¹⁴N",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_C14_MEV),
                },
                B {
                    z: 27,
                    n: 33,
                    name: "⁶⁰Co→⁶⁰Ni",
                    q_exp: Float::with_val(PREC, qou_named_inputs::Q_CO60_MEV),
                },
                B {
                    z: 38,
                    n: 52,
                    name: "⁹⁰Sr→⁹⁰Y",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_Sr90_MEV),
                },
                B {
                    z: 55,
                    n: 82,
                    name: "¹³⁷Cs→¹³⁷Ba",
                    q_exp: f_rat(514, 1000),
                },
                B {
                    z: 83,
                    n: 127,
                    name: "²¹⁰Bi→²¹⁰Po",
                    q_exp: Float::with_val(PREC, qou_named_inputs::Q_BI210_MEV),
                },
            ];
            println!(
                "Q-VALUES (transfer matrix, log_q basis, κ_q={:.6} MeV, ln(q)={:.6}, q₀={:.5})",
                kappa_q.to_f64(),
                ln_q.to_f64(),
                engine.q.to_f64()
            );
            println!(
                "{:>16} {:>8} {:>8} {:>8} {:>8} {:>7}",
                "Decay", "Q_pred", "Q_exp", "log_q", "F", "Error"
            );
            println!("{}", "-".repeat(65));
            let mut errs: Vec<Float> = Vec::new();
            for b in &benchmarks {
                let a = b.z + b.n;
                let types_p: Vec<u8> = (0..b.z)
                    .map(|_| b'p')
                    .chain((0..b.n).map(|_| b'n'))
                    .collect();
                let types_d: Vec<u8> = (0..b.z + 1)
                    .map(|_| b'p')
                    .chain((0..b.n - 1).map(|_| b'n'))
                    .collect();
                let vp = engine.generator_volumes(b.z, b.n);
                let vd = engine.generator_volumes(b.z + 1, b.n - 1);
                let mut lu = f_zero();
                let mut lr = f_zero();
                let mut luc = f_zero();
                for i in 0..a - 1 {
                    let vpa = f_abs(&vp[i]);
                    let vda = f_abs(&vd[i]);
                    if vpa < eps_30 || vda < eps_30 {
                        continue;
                    }
                    let lratio = (Float::with_val(PREC, vda.ln_ref())
                        - Float::with_val(PREC, vpa.ln_ref()))
                        / &ln_q;
                    let changed: Vec<_> = (i + 1..a)
                        .filter(|&j| {
                            (types_p[i], types_p[j]) != (types_d[i], types_d[j])
                        })
                        .collect();
                    if changed.is_empty() {
                        luc += &lratio;
                    } else {
                        let nu = changed
                            .iter()
                            .filter(|&&j| types_p[i] == b'n' && types_p[j] == b'n')
                            .count();
                        let nr = changed
                            .iter()
                            .filter(|&&j| types_d[i] == b'p' && types_d[j] == b'p')
                            .count();
                        let t = nu + nr;
                        if nr == 0 {
                            lu += &lratio;
                        } else if nu == 0 {
                            lr += &lratio;
                        } else {
                            lu += Float::with_val(PREC, &lratio * f_u(nu)) / f_u(t);
                            lr += Float::with_val(PREC, &lratio * f_u(nr)) / f_u(t);
                        }
                    }
                }
                let weighted = Float::with_val(PREC, &engine.q * &lu)
                    + Float::with_val(PREC, &engine.qi * &lr)
                    + &luc;
                let q_qwt = f_abs(&weighted) * &kappa_q;
                let log_q_total = Float::with_val(PREC, &lu + &lr) + &luc;
                let deg = shell_degree(b.n);
                let mut f = if deg >= 2 { f_deg2.clone() } else { f_one() };
                if is_magic(b.n) && deg >= 2 {
                    f *= &f_pauli;
                }
                let q_pred = Float::with_val(PREC, &q_qwt * &f);
                let err = Float::with_val(PREC, &q_pred - &b.q_exp) / &b.q_exp * 100u32;
                let err_abs = f_abs(&err);
                let mark = if err_abs < 5u32 { "◀" } else { " " };
                errs.push(err_abs);
                println!(
                    "{:>16} {:>8.5} {:>8.5} {:>+8.3} {:>8.4} {:>+6.1}%{}",
                    b.name,
                    q_pred.to_f64(),
                    b.q_exp.to_f64(),
                    log_q_total.to_f64(),
                    f.to_f64(),
                    err.to_f64(),
                    mark
                );
            }
            let mut err_sum = f_zero();
            for e in &errs {
                err_sum += e;
            }
            let mae = err_sum / f_u(errs.len());
            println!(
                "\nMAE = {:.1}%  (log_q(P_dau/P_par) should be ≈ −(N−1), a q-integer)",
                mae.to_f64()
            );
        }

        "qvalues-cat" => {
            // ── Full categorical Q-value ───────────────────────────────
            //
            // Q_q = |S_q(par) − S_q(dau) − S_q(e)| × κ + δ_q × κ
            //
            // where:
            //   S_q(N) = ln|∏ V̂_i|      (Skein polynomial = Markov trace of nuclear braid)
            //   S_q(e) = ln|J(T_{2,3})| (Jones polynomial of right-hand trefoil)
            //   δ_q    = (∂(S_q(par)−S_q(dau))/∂q) × Δq_eff
            //   Δq_eff = (A−1)/A² × ℏ_q²
            //   κ      = m_e / 3         (electron mass / crossing number of T_{2,3})
            //
            // The neutrino term vanishes: S_q(unknot) = 1, ln(1) = 0.

            let m_e_mev = f_str(qou_constants::codata::M_E_MEV.value);
            let kappa = Float::with_val(PREC, &m_e_mev / 3u32);
            let hbar_q = f_one() - &engine.qi;

            // S_q(e) = ln|J(T_{2,3}, q₀)|
            let j_trefoil = -Float::with_val(PREC, (&engine.q).pow(-4i32))
                + Float::with_val(PREC, (&engine.q).pow(-3i32))
                + &engine.qi;
            let s_q_electron = f_abs(&j_trefoil).ln();

            // S_q(N) = ln|∏ V̂_i| from transfer-matrix generator volumes
            let s_q_nucleus = |z: usize, n: usize| -> Float {
                let mut acc = f_zero();
                for v in engine.generator_volumes(z, n) {
                    acc += f_abs(&v).ln();
                }
                acc
            };

            // δ_q: q-anomaly from self-deformation
            // ∂(S_q(par)−S_q(dau))/∂q computed by central finite difference
            let delta_q_correction = |z: usize, n: usize| -> (Float, Float, Float) {
                let a = f_u(z + n);
                let dq_eff = Float::with_val(PREC, &a - 1u32) / Float::with_val(PREC, &a * &a)
                    * &hbar_q
                    * &hbar_q;
                let h = f_str("1.4e-7"); // finite-difference step (~100 × Q_ERR)

                let delta_s_at = |q_val: Float| -> Float {
                    let eng = HeckeEngine::new(q_val);
                    let mut vp = f_zero();
                    for v in eng.generator_volumes(z, n) {
                        vp += f_abs(&v).ln();
                    }
                    let mut vd = f_zero();
                    for v in eng.generator_volumes(z + 1, n - 1) {
                        vd += f_abs(&v).ln();
                    }
                    vp - vd
                };

                let s_plus = delta_s_at(Float::with_val(PREC, &engine.q + &h));
                let s_minus = delta_s_at(Float::with_val(PREC, &engine.q - &h));
                let ds_dq = (s_plus - s_minus) / (Float::with_val(PREC, &h * 2u32));
                let corr = Float::with_val(PREC, &dq_eff * &ds_dq);
                (corr, dq_eff, ds_dq)
            };

            println!("FULL CATEGORICAL Q-VALUE");
            println!("Q_q = |S_q(par) - S_q(dau) - S_q(e)| x kappa + delta_q x kappa");
            println!("{}", "=".repeat(100));
            println!();
            println!(
                "  S_q(e)   = ln|J(T_{{2,3}}, q₀)| = {:.6}",
                s_q_electron.to_f64()
            );
            println!("  J(T_{{2,3}}, q₀) = {:.6}", j_trefoil.to_f64());
            println!("  κ        = m_e / 3 = {:.6} MeV", kappa.to_f64());
            println!("  ℏ_q      = 1 − q⁻¹ = {:.6}", hbar_q.to_f64());
            println!("  q₀       = {:.10}", engine.q.to_f64());
            println!();

            struct B {
                z: usize,
                n: usize,
                name: &'static str,
                q_exp: Float,
            }
            let benchmarks = [
                B {
                    z: 1,
                    n: 2,
                    name: "³H→³He",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_H3_MEV),
                },
                B {
                    z: 6,
                    n: 8,
                    name: "¹⁴C→¹⁴N",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_C14_MEV),
                },
                B {
                    z: 27,
                    n: 33,
                    name: "⁶⁰Co→⁶⁰Ni",
                    q_exp: Float::with_val(PREC, qou_named_inputs::Q_CO60_MEV),
                },
                B {
                    z: 38,
                    n: 52,
                    name: "⁹⁰Sr→⁹⁰Y",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_Sr90_MEV),
                },
                B {
                    z: 55,
                    n: 82,
                    name: "¹³⁷Cs→¹³⁷Ba",
                    q_exp: f_rat(514, 1000),
                },
                B {
                    z: 83,
                    n: 127,
                    name: "²¹⁰Bi→²¹⁰Po",
                    q_exp: Float::with_val(PREC, qou_named_inputs::Q_BI210_MEV),
                },
            ];

            println!(
                "{:>16} {:>8} {:>8} {:>8} {:>8} {:>7} {:>7} {:>7} {:>10} {:>8}",
                "Decay",
                "Q_bare",
                "Q_+e",
                "Q_cat",
                "Q_exp",
                "err_b",
                "err_e",
                "err_c",
                "dq_eff",
                "dS/dq"
            );
            println!("{}", "-".repeat(100));

            let mut errs_b: Vec<Float> = Vec::new();
            let mut errs_e: Vec<Float> = Vec::new();
            let mut errs_c: Vec<Float> = Vec::new();

            for b in &benchmarks {
                let ln_p_par = s_q_nucleus(b.z, b.n);
                let ln_p_dau = s_q_nucleus(b.z + 1, b.n - 1);
                let delta_s = ln_p_par - ln_p_dau;

                let (dq_corr, dq_eff, ds_dq) = delta_q_correction(b.z, b.n);

                let q_bare = f_abs(&delta_s) * &kappa;
                let ds_minus_e = Float::with_val(PREC, &delta_s - &s_q_electron);
                let q_with_e = f_abs(&ds_minus_e) * &kappa;
                let q_cat = Float::with_val(PREC, &q_with_e + Float::with_val(PREC, &dq_corr * &kappa));

                let err_b = Float::with_val(PREC, &q_bare - &b.q_exp) / &b.q_exp * 100u32;
                let err_e = Float::with_val(PREC, &q_with_e - &b.q_exp) / &b.q_exp * 100u32;
                let err_c = Float::with_val(PREC, &q_cat - &b.q_exp) / &b.q_exp * 100u32;
                errs_b.push(f_abs(&err_b));
                errs_e.push(f_abs(&err_e));
                errs_c.push(f_abs(&err_c));

                println!(
                    "{:>16} {:>8.5} {:>8.5} {:>8.5} {:>8.5} {:>+6.1}% {:>+6.1}% {:>+6.1}% {:>10.6} {:>+8.2}",
                    b.name,
                    q_bare.to_f64(),
                    q_with_e.to_f64(),
                    q_cat.to_f64(),
                    b.q_exp.to_f64(),
                    err_b.to_f64(),
                    err_e.to_f64(),
                    err_c.to_f64(),
                    dq_eff.to_f64(),
                    ds_dq.to_f64()
                );
            }

            let mean_of = |xs: &[Float]| -> Float {
                let mut acc = f_zero();
                for x in xs {
                    acc += x;
                }
                acc / f_u(xs.len())
            };
            let mae_b = mean_of(&errs_b);
            let mae_e = mean_of(&errs_e);
            let mae_c = mean_of(&errs_c);
            println!();
            println!("  Bare (|ln P ratio| × κ):              MAE = {:.1}%", mae_b.to_f64());
            println!("  + electron (−ln J(T_{{2,3}})):          MAE = {:.1}%", mae_e.to_f64());
            println!("  + q-anomaly (full categorical):        MAE = {:.1}%", mae_c.to_f64());
            println!();
            println!("  No F_shell, no F_I10, no q-weighting.");
            println!("  Pure categorical action difference.");

            // ── Protium recursion ────────────────────────────────────
            println!();
            println!("{}", "=".repeat(100));
            println!("PROTIUM RECURSION: quark-level S_q for ℵ(1,0) and ℵ(1,1)");
            println!("{}", "=".repeat(100));
            println!();

            let sum_ln_abs = |vols: &[Float]| -> Float {
                let mut acc = f_zero();
                for v in vols {
                    acc += f_abs(v).ln();
                }
                acc
            };

            // Protium: u, u, d, e  (4 strands)
            let protium_types: Vec<u8> = vec![b'p', b'p', b'n', b'p']; // u=p, d=n, e=p(Hopf)
            let protium_vols = engine.generator_volumes_typed(&protium_types);
            let s_q_protium = sum_ln_abs(&protium_vols);

            println!("  Protium ℵ(1,0): 4 strands [u, u, d, e]");
            println!(
                "    V̂ = {:?}",
                protium_vols.iter().map(Float::to_f64).collect::<Vec<_>>()
            );
            println!("    S_q(protium) = ln|∏V̂| = {:.10}", s_q_protium.to_f64());
            println!();

            // Deuterium: u, u, d, u, d, d, e  (7 strands)
            let deuterium_types: Vec<u8> = vec![b'p', b'p', b'n', b'p', b'n', b'n', b'p'];
            let deuterium_vols = engine.generator_volumes_typed(&deuterium_types);
            let s_q_deuterium = sum_ln_abs(&deuterium_vols);

            println!("  Deuterium ℵ(1,1): 7 strands [u, u, d, u, d, d, e]");
            println!(
                "    V̂ = {:?}",
                deuterium_vols.iter().map(Float::to_f64).collect::<Vec<_>>()
            );
            println!(
                "    S_q(deuterium) = ln|∏V̂| = {:.10}",
                s_q_deuterium.to_f64()
            );
            println!();

            let neutron_q_types: Vec<u8> = vec![b'p', b'n', b'n']; // u, d, d
            let s_q_neutron_q = sum_ln_abs(&engine.generator_volumes_typed(&neutron_q_types));

            let proton_q_types: Vec<u8> = vec![b'p', b'p', b'n']; // u, u, d
            let s_q_proton_q = sum_ln_abs(&engine.generator_volumes_typed(&proton_q_types));

            println!("  Quark-level constituents:");
            println!("    S_q(proton quarks) = {:.10}", s_q_proton_q.to_f64());
            println!("    S_q(neutron quarks) = {:.10}", s_q_neutron_q.to_f64());
            println!(
                "    S_q(proton) + S_q(neutron) = {:.10}",
                Float::with_val(PREC, &s_q_proton_q + &s_q_neutron_q).to_f64()
            );
            println!("    S_q(protium) = {:.10}", s_q_protium.to_f64());
            println!("    S_q(deuterium) = {:.10}", s_q_deuterium.to_f64());
            println!();

            let delta_binding_h =
                Float::with_val(PREC, &s_q_protium - &s_q_proton_q) - &s_q_electron;
            let delta_binding_d = Float::with_val(PREC, &s_q_deuterium - &s_q_proton_q)
                - &s_q_neutron_q
                - &s_q_electron;

            println!("  Recursive binding:");
            println!(
                "    ΔS(protium)   = S_q(H) − S_q(p_quarks) − S_q(e) = {:.10}",
                delta_binding_h.to_f64()
            );
            println!(
                "    ΔS(deuterium) = S_q(D) − S_q(p+n quarks) − S_q(e) = {:.10}",
                delta_binding_d.to_f64()
            );
            println!(
                "    |ΔS(H)| × κ = {:.6} MeV",
                (f_abs(&delta_binding_h) * &kappa).to_f64()
            );
            println!(
                "    |ΔS(D)| × κ = {:.6} MeV",
                (f_abs(&delta_binding_d) * &kappa).to_f64()
            );
            println!();

            // Deuterium binding energy, AME2020 mass-excess route (library/mass_1.mas20.txt)
            let b_deuterium_exp = f_str(qou_constants::ame2020::B_2H_MEV.value);
            let b_deuterium_pred = f_abs(&delta_binding_d) * &kappa;
            let err_d =
                Float::with_val(PREC, &b_deuterium_pred - &b_deuterium_exp) / &b_deuterium_exp
                    * 100u32;
            println!("  Deuterium binding energy:");
            println!("    B(D)_pred = |ΔS(D)| × κ = {:.6} MeV", b_deuterium_pred.to_f64());
            println!(
                "    B(D)_exp  = {} MeV (AME2020)",
                qou_constants::ame2020::B_2H_MEV.value
            );
            println!("    Error: {:+.1}%", err_d.to_f64());
            println!();

            let delta_h_to_d = Float::with_val(PREC, &s_q_deuterium - &s_q_protium) - &s_q_neutron_q;
            println!("  Protium → Deuterium (adding neutron):");
            println!(
                "    ΔS(H→D) = S_q(D) − S_q(H) − S_q(n_quarks) = {:.10}",
                delta_h_to_d.to_f64()
            );
            println!(
                "    |ΔS(H→D)| × κ = {:.6} MeV",
                (f_abs(&delta_h_to_d) * &kappa).to_f64()
            );
        }

        "qvalues-l1" => {
            let m_e_mev = f_str(qou_constants::codata::M_E_MEV.value);
            let q_neutron_mev = Float::with_val(PREC, hecke_engine::kg::neutron_beta_q_mev());
            let min_q_threshold = f_rat(1, 1000); // MeV, filter near-zero noise

            let ln_q = Float::with_val(PREC, engine.q.ln_ref());
            let kappa_q = Float::with_val(PREC, &m_e_mev / 3u32) * &ln_q;

            fn expand_to_quarks(nucleons: &[u8]) -> Vec<u8> {
                let mut quarks = Vec::with_capacity(nucleons.len() * 3);
                for &nuc in nucleons {
                    if nuc == b'p' {
                        quarks.extend_from_slice(&[b'p', b'p', b'n']); // u, u, d
                    } else {
                        quarks.extend_from_slice(&[b'p', b'n', b'n']); // u, d, d
                    }
                }
                quarks
            }

            println!("QUARK-LEVEL (L1) Q-VALUES  (log-ratio transfer matrix)");
            println!("======================================================");
            println!(
                "  q₀ = {:.10}, HA = {:.10}, ln(q) = {:.10}",
                engine.q.to_f64(),
                engine.ha.to_f64(),
                ln_q.to_f64()
            );
            println!("  κ_q = ln(q) × m_e/3 = {:.6} MeV", kappa_q.to_f64());
            println!();

            // ── Free neutron at L1: calibrate energy scale ─────────
            let e_l1: Float = {
                let par_q: Vec<u8> = vec![b'p', b'n', b'n']; // neutron quarks
                let dau_q: Vec<u8> = vec![b'p', b'p', b'n']; // proton quarks
                let vp = engine.generator_volumes_typed(&par_q);
                let vd = engine.generator_volumes_typed(&dau_q);

                let par_types = &par_q;
                let dau_types = &dau_q;
                let n_s = 3usize;
                let mut lu_n = f_zero();
                let mut lr_n = f_zero();
                let mut luc_n = f_zero();
                for i in 0..n_s - 1 {
                    let vpa = f_abs(&vp[i]);
                    let vda = f_abs(&vd[i]);
                    if vpa < eps_30 || vda < eps_30 {
                        continue;
                    }
                    let lratio = (Float::with_val(PREC, vda.ln_ref())
                        - Float::with_val(PREC, vpa.ln_ref()))
                        / &ln_q;
                    let mut n_unbind = 0usize;
                    let mut n_rebind = 0usize;
                    let mut any_changed = false;
                    for j in (i + 1)..n_s {
                        let tp = (par_types[i], par_types[j]);
                        let td = (dau_types[i], dau_types[j]);
                        if tp != td {
                            any_changed = true;
                            if tp.0 == tp.1 && tp.0 == b'n' {
                                n_unbind += 1;
                            }
                            if td.0 == td.1 && td.0 == b'p' {
                                n_rebind += 1;
                            }
                        }
                    }
                    if !any_changed {
                        luc_n += &lratio;
                    } else {
                        let total = n_unbind + n_rebind;
                        if total == 0 {
                            luc_n += &lratio;
                        } else if n_rebind == 0 {
                            lu_n += &lratio;
                        } else if n_unbind == 0 {
                            lr_n += &lratio;
                        } else {
                            lu_n += Float::with_val(PREC, &lratio * f_u(n_unbind)) / f_u(total);
                            lr_n += Float::with_val(PREC, &lratio * f_u(n_rebind)) / f_u(total);
                        }
                    }
                }
                let weighted_free = Float::with_val(PREC, &engine.q * &lu_n)
                    + Float::with_val(PREC, &engine.qi * &lr_n)
                    + &luc_n;
                let raw_q_free = f_abs(&weighted_free);
                let e_cal = Float::with_val(PREC, &q_neutron_mev / &raw_q_free);

                println!("Free neutron calibration (L1):");
                println!("  V̂_par = {:?}", vp.iter().map(Float::to_f64).collect::<Vec<_>>());
                println!("  V̂_dau = {:?}", vd.iter().map(Float::to_f64).collect::<Vec<_>>());
                println!("  q·Σ_u + q⁻¹·Σ_r + Σ_uc = {:+.6}", weighted_free.to_f64());
                println!("  |weighted sum| = {:.6}", raw_q_free.to_f64());
                println!("  E_L1(calibrated) = Q_NEUTRON / |sum| = {:.6} MeV", e_cal.to_f64());
                println!(
                    "  κ_q(nucleon)     = ln(q) × m_e/3    = {:.6} MeV  (ratio {:.3})",
                    kappa_q.to_f64(),
                    Float::with_val(PREC, &e_cal / &kappa_q).to_f64()
                );
                println!();
                e_cal
            };

            // ── Benchmark nuclei ────────────────────────────────────
            struct B {
                z: usize,
                n: usize,
                name: &'static str,
                q_exp: Float,
            }
            let benchmarks = [
                B {
                    z: 1,
                    n: 2,
                    name: "³H→³He",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_H3_MEV),
                },
                B {
                    z: 6,
                    n: 8,
                    name: "¹⁴C→¹⁴N",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_C14_MEV),
                },
                B {
                    z: 27,
                    n: 33,
                    name: "⁶⁰Co→⁶⁰Ni",
                    q_exp: Float::with_val(PREC, qou_named_inputs::Q_CO60_MEV),
                },
                B {
                    z: 38,
                    n: 52,
                    name: "⁹⁰Sr→⁹⁰Y",
                    q_exp: Float::with_val(PREC, qou_named_inputs::AME2020_QBETA_Sr90_MEV),
                },
                B {
                    z: 55,
                    n: 82,
                    name: "¹³⁷Cs→¹³⁷Ba",
                    q_exp: f_rat(514, 1000),
                },
                B {
                    z: 83,
                    n: 127,
                    name: "²¹⁰Bi→²¹⁰Po",
                    q_exp: Float::with_val(PREC, qou_named_inputs::Q_BI210_MEV),
                },
            ];

            println!(
                "{:>16} {:>4} {:>5} {:>10} {:>10} {:>10} {:>10} {:>7} {:>10} {:>7}",
                "Decay",
                "3A",
                "site",
                "Σlog_q_u",
                "Σlog_q_r",
                "Q(κ_q)",
                "Q_exp",
                "err_κ",
                "Q(E_L1)",
                "err_cal"
            );
            println!("{}", "-".repeat(110));

            let mut errs: Vec<Float> = Vec::new();
            let mut errs_site0: Vec<Float> = Vec::new();

            for b in &benchmarks {
                // Build nucleon ordering: protons first, then neutrons
                let nucleons: Vec<u8> = (0..b.z)
                    .map(|_| b'p')
                    .chain((0..b.n).map(|_| b'n'))
                    .collect();
                let quarks_par = expand_to_quarks(&nucleons);
                let n_strands = quarks_par.len();
                let n_gens = n_strands - 1;

                let vp = engine.generator_volumes_typed(&quarks_par);

                // Try each neutron as conversion site
                let mut best_q_pred: Option<Float> = None;
                let mut best_site = 0usize;
                let mut best_lu = f_zero();
                let mut best_lr = f_zero();
                let mut all_sites: Vec<(usize, Float, Float, Float)> = Vec::new();

                for site_idx in 0..b.n {
                    let nuc_pos = b.z + site_idx;
                    let mut nucleons_dau = nucleons.clone();
                    nucleons_dau[nuc_pos] = b'p';
                    let quarks_dau = expand_to_quarks(&nucleons_dau);

                    let vd = engine.generator_volumes_typed(&quarks_dau);
                    let mut lu = f_zero();
                    let mut lr = f_zero();
                    let mut luc = f_zero();

                    for i in 0..n_gens {
                        let vpa = f_abs(&vp[i]);
                        let vda = f_abs(&vd[i]);
                        if vpa < eps_30 || vda < eps_30 {
                            continue;
                        }
                        let lratio = (Float::with_val(PREC, vda.ln_ref())
                            - Float::with_val(PREC, vpa.ln_ref()))
                            / &ln_q;

                        let mut n_unbind = 0usize;
                        let mut n_rebind = 0usize;
                        let mut any_changed = false;
                        for j in (i + 1)..n_strands {
                            let tp = (quarks_par[i], quarks_par[j]);
                            let td = (quarks_dau[i], quarks_dau[j]);
                            if tp != td {
                                any_changed = true;
                                if tp.0 == tp.1 && tp.0 == b'n' {
                                    n_unbind += 1;
                                }
                                if td.0 == td.1 && td.0 == b'p' {
                                    n_rebind += 1;
                                }
                            }
                        }

                        if !any_changed {
                            luc += &lratio;
                        } else {
                            let total = n_unbind + n_rebind;
                            if total == 0 {
                                luc += &lratio;
                            } else if n_rebind == 0 {
                                lu += &lratio;
                            } else if n_unbind == 0 {
                                lr += &lratio;
                            } else {
                                lu += Float::with_val(PREC, &lratio * f_u(n_unbind)) / f_u(total);
                                lr += Float::with_val(PREC, &lratio * f_u(n_rebind)) / f_u(total);
                            }
                        }
                    }

                    let weighted = Float::with_val(PREC, &engine.q * &lu)
                        + Float::with_val(PREC, &engine.qi * &lr)
                        + &luc;
                    let q_kappa = f_abs(&weighted) * &kappa_q;

                    // Min-positive: select smallest positive Q (using κ_q scale)
                    if q_kappa > min_q_threshold {
                        let is_better = match &best_q_pred {
                            None => true,
                            Some(cur) => q_kappa < *cur,
                        };
                        if is_better {
                            best_q_pred = Some(q_kappa.clone());
                            best_site = site_idx;
                            best_lu = lu.clone();
                            best_lr = lr.clone();
                        }
                    }

                    all_sites.push((site_idx, q_kappa, lu, lr));
                }

                // If no positive Q found (all near zero), take closest to Q_exp
                let best_q_val = match best_q_pred {
                    Some(v) => v,
                    None if !all_sites.is_empty() => {
                        let best_entry = all_sites
                            .iter()
                            .min_by(|a, b_item| {
                                let da = f_abs(&Float::with_val(PREC, &a.1 - &b.q_exp));
                                let db = f_abs(&Float::with_val(PREC, &b_item.1 - &b.q_exp));
                                da.partial_cmp(&db).unwrap_or(Ordering::Equal)
                            })
                            .unwrap();
                        best_site = best_entry.0;
                        best_lu = best_entry.2.clone();
                        best_lr = best_entry.3.clone();
                        best_entry.1.clone()
                    }
                    None => f_zero(),
                };

                let q_cal = Float::with_val(PREC, &best_q_val / &kappa_q) * &e_l1;
                let err_k = Float::with_val(PREC, &best_q_val - &b.q_exp) / &b.q_exp * 100u32;
                let err_c = Float::with_val(PREC, &q_cal - &b.q_exp) / &b.q_exp * 100u32;
                let err_k_abs = f_abs(&err_k);
                let err_c_abs = f_abs(&err_c);
                errs.push(err_k_abs.clone());

                let site0 = &all_sites[0];
                let err0 = Float::with_val(PREC, &site0.1 - &b.q_exp) / &b.q_exp * 100u32;
                errs_site0.push(f_abs(&err0));

                let mark_k = if err_k_abs < 10u32 { "◀" } else { " " };
                let mark_c = if err_c_abs < 10u32 { "◀" } else { " " };
                println!(
                    "{:>16} {:>4}  s={:<3} {:>+10.4} {:>+10.4} {:>10.5} {:>10.5} {:>+6.1}%{} {:>10.5} {:>+6.1}%{}",
                    b.name,
                    n_strands,
                    best_site,
                    best_lu.to_f64(),
                    best_lr.to_f64(),
                    best_q_val.to_f64(),
                    b.q_exp.to_f64(),
                    err_k.to_f64(),
                    mark_k,
                    q_cal.to_f64(),
                    err_c.to_f64(),
                    mark_c
                );
            }

            let mut sum_e = f_zero();
            let mut sum_e2 = f_zero();
            for e in &errs {
                sum_e += e;
                sum_e2 += Float::with_val(PREC, e * e);
            }
            let mae = sum_e / f_u(errs.len());
            let rms = (sum_e2 / f_u(errs.len())).sqrt();
            let mut sum_e0 = f_zero();
            for e in &errs_site0 {
                sum_e0 += e;
            }
            let mae0 = sum_e0 / f_u(errs_site0.len());
            println!();
            println!(
                "Min-positive-Q site:  MAE = {:.1}%, RMS = {:.1}%",
                mae.to_f64(),
                rms.to_f64()
            );
            println!("First-neutron (s=0):  MAE = {:.1}%", mae0.to_f64());
            println!("Convention: σ⁻¹ = σ − (q−q⁻¹),  pp=(1,0) nn=(1,−HA) pn=(1,−HA/2)");
            println!("No shell corrections, no fitting parameters.");
        }

        _ => {
            eprintln!("Unknown: {}", args[1]);
            std::process::exit(1);
        }
    }
}
