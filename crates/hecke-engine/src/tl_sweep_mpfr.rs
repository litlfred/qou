//! Convention-D Ocneanu trace through the Temperley–Lieb quotient, as a
//! width-changing sweep, at MPFR precision (bean `qou-sv7h`).
//!
//! Rust port of `computations/probes/light_nuclei_a2_a3/hecke_tl.py::sweep_trace`.
//! The semantics are kept identical so the Python engine (exact `fmpq` at a
//! rational q, certified `arb` balls at the pin) gates this port:
//!
//! * an element of TL_m is a vector over the Catalan(m) planar diagrams on
//!   2m boundary points (top 0..m−1, bottom m..2m−1, bottom j = m+j), the
//!   same labelling as `tl_cable_mpfr` and as the Python engine;
//! * letters act by right multiplication, σ_i ↦ q − e_i (`S`),
//!   σ_i⁻¹ ↦ q⁻¹ − e_i (`I`), σ_i − h/2 ↦ \[2\]/2 − e_i (`A`), with
//!   e_i² = δ e_i, δ = q + q⁻¹ (note: NOT the Kauffman δ of `tl_cable_mpfr`);
//! * `open` is x ↦ x ⊗ 1 (a through strand appended on the right);
//! * `close` / `lclose` are the trace-preserving conditional expectations
//!   on the rightmost / leftmost strand (a closed loop keeps the coefficient,
//!   an open arc multiplies it by δ⁻¹);
//! * the final value is Σ_t c_t · δ^{loops(closure t) − m}, the normalised
//!   Markov trace, which equals tr_D at z_D = q³/(q²+1).
//!
//! The only change from the Python engine is the data layout: a dense
//! vector per width indexed by the Dyck-mask basis of `tl_cable_mpfr`, with
//! precomputed index maps for e_i, open and close, and rayon over target
//! ranges. Every scalar step is the same product or sum, so at a given
//! precision the two engines differ only in rounding order.
//!
//! Precision. The arithmetic is plain MPFR (no balls). The Python probe's
//! `arb` radii grow by ~|σ|₁ ≈ q + δ per letter while the coefficients stay
//! O(1) (measured, see the PR), so the ball radius, not the value, is what
//! forced 2048–3072 bits there. Callers check accuracy by running two
//! precisions and comparing.

use rayon::prelude::*;
use rug::ops::CompleteRound;
use rug::{Assign, Float};
use rustc_hash::FxHashMap;

use crate::tl_cable_mpfr::{catalan, closure_loops, decode, encode, gen_masks, mul_u};

const LP_BIT: u32 = 1 << 31;

/// A crossing letter, written in the Temperley–Lieb quotient as `a − e_i`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Letter {
    /// σ_i ↦ q − e_i.
    S,
    /// σ_i⁻¹ ↦ q⁻¹ − e_i.
    I,
    /// σ_i − h/2 ↦ \[2\]/2 − e_i, the bar-antisymmetric average.
    A,
}

/// One item of a sweep program.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Op {
    /// Append a through strand on the right: x ↦ x ⊗ 1.
    Open,
    /// Conditional expectation on the rightmost strand.
    Close,
    /// Conditional expectation on the leftmost strand.
    LClose,
    /// Right-multiply by a letter on strands `i`, `i + 1` (0-indexed).
    Letter(Letter, usize),
}

/// Basis and index maps for one width m.
struct Width {
    n: usize,
    dim: usize,
    /// Dyck masks in `gen_masks` order, which is decreasing in `reverse_bits`
    /// (depth-first, opener first), so `find` is a binary search: no hash map.
    masks: Vec<u64>,
    /// tables[i] = right multiplication by e_i (0-indexed), built on first use.
    tables: Vec<Option<Map>>,
    /// map to width n+1 under x ↦ x ⊗ 1 (injective), built on first use.
    open: Option<Map>,
    /// map to width n−1 under the right / left conditional expectation,
    /// LP_BIT set when the closure made a loop. Built on first use.
    close_r: Option<Map>,
    close_l: Option<Map>,
}

/// A basis map k ↦ fwd\[k\] (target index, LP_BIT for a loop), and for
/// widths small enough the sources sorted by (target, source), so a scatter
/// can hand each thread only the sources landing in its own target range.
/// Above `sorted_max_dim()` the sorted list is skipped (it costs 4 bytes per
/// entry per map) and each thread scans the whole map instead.
struct Map {
    fwd: Vec<u32>,
    by_tgt: Option<Vec<u32>>,
}

/// Largest dimension for which a map keeps its sorted source list. Default
/// 20M (width ≤ 15); override with TL_SWEEP_SORTED_MAX_DIM.
fn sorted_max_dim() -> usize {
    std::env::var("TL_SWEEP_SORTED_MAX_DIM").ok().and_then(|v| v.parse().ok()).unwrap_or(20_000_000)
}

impl Map {
    fn new(fwd: Vec<u32>) -> Self {
        let by_tgt = (fwd.len() <= sorted_max_dim()).then(|| {
            let mut v: Vec<u32> = (0..fwd.len() as u32).collect();
            v.par_sort_unstable_by_key(|&k| ((fwd[k as usize] & !LP_BIT), k));
            v
        });
        Map { fwd, by_tgt }
    }
}

impl Width {
    fn new(n: usize) -> Self {
        assert!(n <= 31, "Dyck masks are u64 over 2n ≤ 62 positions; widths above 31 unsupported");
        let masks = gen_masks(n);
        let dim = masks.len();
        assert_eq!(dim as u64, catalan(n));
        debug_assert!(masks.windows(2).all(|w| w[0].reverse_bits() > w[1].reverse_bits()));
        Width {
            n,
            dim,
            masks,
            tables: (0..n.saturating_sub(1)).map(|_| None).collect(),
            open: None,
            close_r: None,
            close_l: None,
        }
    }

    fn ident(&self) -> u32 {
        let n = self.n;
        let mut p = vec![0u8; 2 * n];
        for j in 0..n {
            p[j] = (n + j) as u8;
            p[n + j] = j as u8;
        }
        self.find(encode(&p, n))
    }

    /// Index of a mask (binary search on the `gen_masks` order).
    fn find(&self, m: u64) -> u32 {
        let key = m.reverse_bits();
        match self.masks.binary_search_by(|x| key.cmp(&x.reverse_bits())) {
            Ok(i) => i as u32,
            Err(_) => panic!("mask {m:#x} is not a width-{} Dyck mask", self.n),
        }
    }
}

/// Python `_open`: f(p) = p if p < m else p + 1; the new strand is top m ↔ bottom 2m+1.
fn open_partner(t: &[u8], m: usize) -> Vec<u8> {
    let f = |p: u8| -> u8 { if (p as usize) < m { p } else { p + 1 } };
    let mut out = Vec::with_capacity(2 * m + 2);
    for p in 0..m {
        out.push(f(t[p]));
    }
    out.push((2 * m + 1) as u8);
    for p in m..2 * m {
        out.push(f(t[p]));
    }
    out.push(m as u8);
    out
}

/// Python `_close(t, m, k)`: partial closure of strand k (k = m−1 or 0).
fn close_partner(t: &[u8], m: usize, k: usize) -> (Vec<u8>, bool) {
    let (top, bot) = (k, m + k);
    let mut l = t.to_vec();
    let lp = l[top] as usize == bot;
    if !lp {
        let (u, v) = (l[top] as usize, l[bot] as usize);
        l[u] = v as u8;
        l[v] = u as u8;
    }
    // keep = all points except top, bot, in order; pos[p] = new label
    let mut pos = vec![u8::MAX; 2 * m];
    let mut c = 0u8;
    for p in 0..2 * m {
        if p != top && p != bot {
            pos[p] = c;
            c += 1;
        }
    }
    let mut out = Vec::with_capacity(2 * m - 2);
    for p in 0..2 * m {
        if p != top && p != bot {
            out.push(pos[l[p] as usize]);
        }
    }
    (out, lp)
}

/// Scalars at a fixed q and MPFR precision. The derived constants are
/// private so they always agree with `q`.
pub struct Ring {
    prec: u32,
    q: Float,
    qi: Float,
    d: Float,
    di: Float,
    half_d: Float,
}

impl Ring {
    /// Build the ring from a decimal string for q (parsed at `prec` bits, so
    /// no binary64 value is ever involved).
    ///
    /// # Errors
    /// Returns an error if `q_dec` is not a decimal number or is zero.
    pub fn new(q_dec: &str, prec: u32) -> Result<Self, String> {
        let parsed = Float::parse(q_dec).map_err(|e| format!("bad q decimal {q_dec:?}: {e}"))?;
        let q = Float::with_val(prec, parsed);
        if q.is_zero() {
            return Err("q must be nonzero".into());
        }
        let one = Float::with_val(prec, 1);
        let qi = (&one / &q).complete(prec);
        let d = (&q + &qi).complete(prec);
        let di = (&one / &d).complete(prec);
        let half = (&one / 2u32).complete(prec);
        let half_d = (&d * &half).complete(prec);
        Ok(Ring { prec, q, qi, d, di, half_d })
    }

    /// MPFR precision in bits.
    pub fn prec(&self) -> u32 {
        self.prec
    }

    /// The deformation parameter q.
    pub fn q(&self) -> &Float {
        &self.q
    }

    /// δ = \[2\] = q + q⁻¹, the loop value.
    pub fn delta(&self) -> &Float {
        &self.d
    }

    /// The scalar `a` in `letter ↦ a − e_i`.
    pub fn letter_scalar(&self, l: Letter) -> &Float {
        match l {
            Letter::S => &self.q,
            Letter::I => &self.qi,
            Letter::A => &self.half_d,
        }
    }
}

/// Statistics of a sweep (same names as the Python engine).
#[derive(Debug, Clone, Default)]
pub struct Stats {
    pub peak_terms: usize,
    pub peak_width: usize,
    pub peak_dim: usize,
    pub final_width: usize,
    pub steps: usize,
}

/// Cache of widths shared across sweeps in one process.
#[derive(Default)]
pub struct Engine {
    widths: FxHashMap<usize, Width>,
}

fn nonzero(v: &[Float]) -> usize {
    v.par_iter().filter(|c| !c.is_zero()).count()
}

/// out[j] += Σ_{k: map[k] → j} coef(k) · vin[k], parallel over target ranges.
/// `coef(lp)` gives the multiplier for an entry with / without the loop bit;
/// `None` means multiply by 1. Either way each target sums its sources in
/// increasing k, so both paths round identically.
fn scatter(vin: &[Float], map: &Map, out: &mut [Float], c_plain: Option<&Float>, c_loop: Option<&Float>, prec: u32) {
    let nchunks = rayon::current_num_threads().max(1) * if map.by_tgt.is_some() { 8 } else { 1 };
    let chunk = out.len().div_ceil(nchunks).max(1);
    let add = |o: &mut [Float], lo: usize, k: usize, tmp: &mut Float| {
        if vin[k].is_zero() {
            return;
        }
        let e = map.fwd[k];
        let j = (e & !LP_BIT) as usize;
        match if e & LP_BIT != 0 { c_loop } else { c_plain } {
            Some(c) => {
                tmp.assign(&vin[k] * c);
                o[j - lo] += &*tmp;
            }
            None => o[j - lo] += &vin[k],
        }
    };
    out.par_chunks_mut(chunk).enumerate().for_each(|(ci, o)| {
        let lo = ci * chunk;
        let hi = lo + o.len();
        let mut tmp = Float::new(prec);
        match &map.by_tgt {
            Some(by) => {
                let tgt = |k: u32| (map.fwd[k as usize] & !LP_BIT) as usize;
                let s = by.partition_point(|&k| tgt(k) < lo);
                let e = by.partition_point(|&k| tgt(k) < hi);
                for &k in &by[s..e] {
                    add(o, lo, k as usize, &mut tmp);
                }
            }
            None => {
                for (k, &e) in map.fwd.iter().enumerate() {
                    let j = (e & !LP_BIT) as usize;
                    if j >= lo && j < hi {
                        add(o, lo, k, &mut tmp);
                    }
                }
            }
        }
    });
}

impl Engine {
    pub fn new() -> Self {
        Engine::default()
    }

    /// Drop the cached basis and maps of LARGE widths (dimension ≥ 3M, i.e.
    /// width ≥ 15) outside m − 1 ..= m + 1. A dropped width is rebuilt if the
    /// sweep comes back to it. Small widths stay cached: they are cheap to keep
    /// and the sweep revisits them often.
    fn evict_far(&mut self, m: usize) {
        self.widths.retain(|&w, wd| (w + 1 >= m && w <= m + 1) || wd.dim < 3_000_000);
    }

    fn width(&mut self, n: usize) -> &mut Width {
        self.widths.entry(n).or_insert_with(|| Width::new(n))
    }

    fn ensure_table(&mut self, n: usize, i: usize) {
        let w = self.width(n);
        if w.tables[i].is_none() {
            let g = i + 1;
            let t: Vec<u32> = w
                .masks
                .par_iter()
                .map(|&m| {
                    let mut p = decode(m, n);
                    let lp = mul_u(&mut p, g, n);
                    let j = w.find(encode(&p, n));
                    if lp == 1 { j | LP_BIT } else { j }
                })
                .collect();
            w.tables[i] = Some(Map::new(t));
        }
    }

    fn ensure_open(&mut self, n: usize) {
        self.width(n + 1);
        if self.widths[&n].open.is_none() {
            let up = &self.widths[&(n + 1)];
            let w = &self.widths[&n];
            let t: Vec<u32> = w
                .masks
                .par_iter()
                .map(|&m| up.find(encode(&open_partner(&decode(m, n), n), n + 1)))
                .collect();
            self.widths.get_mut(&n).unwrap().open = Some(Map::new(t));
        }
    }

    fn ensure_close(&mut self, n: usize, left: bool) {
        self.width(n - 1);
        let have = if left { self.widths[&n].close_l.is_some() } else { self.widths[&n].close_r.is_some() };
        if !have {
            let dn = &self.widths[&(n - 1)];
            let w = &self.widths[&n];
            let k = if left { 0 } else { n - 1 };
            let t: Vec<u32> = w
                .masks
                .par_iter()
                .map(|&m| {
                    let (p, lp) = close_partner(&decode(m, n), n, k);
                    let j = dn.find(encode(&p, n - 1));
                    if lp { j | LP_BIT } else { j }
                })
                .collect();
            let wm = self.widths.get_mut(&n).unwrap();
            let t = Map::new(t);
            if left { wm.close_l = Some(t) } else { wm.close_r = Some(t) }
        }
    }

    /// Normalised convention-D trace of `program` (starting from width 0).
    /// `log` is called every `every` steps with a progress line.
    pub fn sweep_trace(&mut self, program: &[Op], r: &Ring, mut log: impl FnMut(&str), every: usize) -> (Float, Stats) {
        let prec = r.prec();
        let zero_vec = |dim: usize| -> Vec<Float> { (0..dim).map(|_| Float::with_val(prec, 0)).collect() };
        let mut m = 0usize;
        self.width(0);
        let mut x = zero_vec(1);
        x[self.widths[&0].ident() as usize].assign(1);
        let mut st = Stats { peak_terms: 1, peak_dim: 1, steps: program.len(), ..Default::default() };
        let neg_one = Float::with_val(prec, -1);
        let neg_d = (-&r.d).complete(prec);
        let t0 = std::time::Instant::now();
        // reused output buffer for letters (same width in, same width out)
        let mut spare: Vec<Float> = Vec::new();
        for (s, op) in program.iter().enumerate() {
            match *op {
                Op::Open => {
                    self.ensure_open(m);
                    let dim = self.widths[&(m + 1)].dim;
                    let mut y = zero_vec(dim);
                    scatter(&x, self.widths[&m].open.as_ref().unwrap(), &mut y, None, None, prec);
                    x = y;
                    m += 1;
                    spare = Vec::new();
                    self.evict_far(m);
                }
                Op::Close | Op::LClose => {
                    let left = *op == Op::LClose;
                    self.ensure_close(m, left);
                    let dim = self.widths[&(m - 1)].dim;
                    let mut y = zero_vec(dim);
                    let w = &self.widths[&m];
                    let map = if left { w.close_l.as_ref() } else { w.close_r.as_ref() }.unwrap();
                    // loop: keep c; open arc: c·δ⁻¹
                    scatter(&x, map, &mut y, Some(&r.di), None, prec);
                    x = y;
                    m -= 1;
                    spare = Vec::new();
                    self.evict_far(m);
                }
                Op::Letter(kind, i) => {
                    assert!(i + 1 < m, "letter e_{i} out of range at width {m}");
                    self.ensure_table(m, i);
                    let a = r.letter_scalar(kind);
                    let mut y = std::mem::take(&mut spare);
                    if y.len() == x.len() {
                        y.par_iter_mut().zip(x.par_iter()).for_each(|(o, c)| o.assign(c * a));
                    } else {
                        y = x.par_iter().map(|c| (c * a).complete(prec)).collect();
                    }
                    // y[t·e] += −c (open) or −δ·c (loop)
                    scatter(&x, self.widths[&m].tables[i].as_ref().unwrap(), &mut y, Some(&neg_one), Some(&neg_d), prec);
                    spare = std::mem::replace(&mut x, y);
                }
            }
            let dim = self.widths[&m].dim;
            if dim > st.peak_dim {
                st.peak_dim = dim;
            }
            if m > st.peak_width {
                st.peak_width = m;
            }
            if every > 0 && (s % every == 0 || dim >= 1_000_000) {
                let nz = nonzero(&x);
                if nz > st.peak_terms {
                    st.peak_terms = nz;
                }
                if s % every == 0 {
                    log(&format!("step {s}/{} m={m} dim={dim} nonzero={nz} ({:.1}s)", program.len(), t0.elapsed().as_secs_f64()));
                }
            }
        }
        // final: Σ c · δ^{loops − m}
        let w = &self.widths[&m];
        let tot = w
            .masks
            .par_iter()
            .zip(x.par_iter())
            .filter(|(_, c)| !c.is_zero())
            .map(|(&mk, c)| {
                let k = closure_loops(&decode(mk, m), m) as i64 - m as i64;
                let mut f = Float::with_val(prec, 1);
                if k > 0 {
                    for _ in 0..k {
                        f *= &r.d;
                    }
                } else {
                    for _ in 0..(-k) {
                        f *= &r.di;
                    }
                }
                (c * &f).complete(prec)
            })
            .reduce(|| Float::with_val(prec, 0), |mut a, b| {
                a += &b;
                a
            });
        st.final_width = m;
        (tot, st)
    }
}

/// Parse the Python program encoding: ("open",) → `["o"]`, ("close",) → `["c"]`,
/// ("lclose",) → `["l"]`, (kind, i) → `[kind, i]` with kind one of S, I, A.
///
/// # Errors
/// Returns an error for an unknown tag or a letter without an index.
pub fn parse_op(tag: &str, i: Option<usize>) -> Result<Op, String> {
    let letter = |l| i.map(|i| Op::Letter(l, i)).ok_or_else(|| format!("letter {tag} needs an index"));
    match tag {
        "o" | "open" => Ok(Op::Open),
        "c" | "close" => Ok(Op::Close),
        "l" | "lclose" => Ok(Op::LClose),
        "S" => letter(Letter::S),
        "I" => letter(Letter::I),
        "A" => letter(Letter::A),
        _ => Err(format!("unknown op {tag:?}")),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// tr(1) on n strands is 1; tr(σ_0) on 2 strands is z_D = q²/[2].
    #[test]
    fn small_traces() {
        let r = Ring::new("1.5", 128).unwrap();
        let mut e = Engine::new();
        let (v, _) = e.sweep_trace(&[Op::Open, Op::Open, Op::Open], &r, |_| {}, 0);
        assert!((v - 1u32).abs() < 1e-30);
        let (v, _) = e.sweep_trace(&[Op::Open, Op::Open, Op::Letter(Letter::S, 0)], &r, |_| {}, 0);
        let zd = (r.q() * r.q()).complete(128) / r.delta();
        assert!((v - zd).abs() < 1e-30);
        // closing both strands of σ_0 gives the same trace
        let (v2, _) = e.sweep_trace(&[Op::Open, Op::Open, Op::Letter(Letter::S, 0), Op::Close, Op::LClose], &r, |_| {}, 0);
        let (v1, _) = e.sweep_trace(&[Op::Open, Op::Open, Op::Letter(Letter::S, 0)], &r, |_| {}, 0);
        assert!((v1 - v2).abs() < 1e-30);
    }
}
