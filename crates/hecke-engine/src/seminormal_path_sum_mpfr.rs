//! Arbitrary-precision MPFR (`>= 280-bit` / `>= 85 dps`, zero `f64`) dimension-free
//! Hoefsmit seminormal path-sum character kernel for level-local braid words (`qou-s7ld`).
//!
//! ## Mathematical Identity (`LevelLocalPathSumContraction.lean`)
//!
//! In Young's seminormal representation `V^λ` of `H_n(q)` (`(σ_g - q)(σ_g + q⁻¹) = 0`,
//! `h = q - q⁻¹`), generator `σ_g` mixes a standard Young tableau `T` only with `s_g · T`
//! (entries `g` and `g + 1` swapped), modifying only the intermediate shape `λ^{(g)}` at
//! level `g` of the Gelfand–Tsetlin path `∅ = λ^{(0)} ⊂ λ^{(1)} ⊂ … ⊂ λ^{(n)} = λ`.
//!
//! Whenever a word factors as `β = F_1 F_2 ⋯ F_m` into contiguous segments whose generator
//! sets occupy pairwise-disjoint level intervals `[a_j, b_j]`, no later factor can undo an
//! off-diagonal transition at a level outside its interval, so every diagonal matrix entry
//! factorizes across segments:
//!
//! ```text
//! ⟨T | F_1 ⋯ F_m | T⟩ = ∏_{j = 1}^m ⟨T | F_j | T⟩      for every T ∈ SYT(λ),
//! χ^λ(T_β) = ∑_{T ∈ SYT(λ)} ∏_{j = 1}^m ⟨T | F_j | T⟩.
//! ```
//!
//! Because `⟨T | F_j | T⟩` depends only on the boxes of entries `a_j, …, b_j + 1` in `T`,
//! the sum over `SYT(λ)` contracts as a transfer matrix along `(λ^{(k)}, box(k))` without
//! ever constructing `V^λ` (`dim V^λ` up to `6 × 10^5` at `n = 18` never enters).
//!
//! All arithmetic uses MPFR [`rug::Float`] with `prec_bits = max(288, dps_to_bits(dps + 12))`
//! (`>= 280` bits for `dps >= 80`, `325` bits at `dps = 85`) and [`rug::Integer`] for exact
//! hook-length dimensions on empty words. No `f64` appears anywhere in this module.

use crate::seminormal::partitions_of;
use crate::seminormal_mpfr::dps_to_bits;
use rayon::prelude::*;
use rug::{ops::Pow, Float, Integer};
use std::collections::{BTreeSet, HashMap};
use std::sync::RwLock;

const NO_BOX: (u8, u8) = (255, 255);

/// Compute internal MPFR working precision in bits with `+12` guard decimal digits
/// (enforcing `>= 288 > 280` bits whenever `dps >= 80`).
#[inline]
pub fn path_sum_work_prec_bits(dps: u32) -> u32 {
    let eff_dps = dps.max(15).saturating_add(12);
    let bits = dps_to_bits(eff_dps);
    if dps >= 80 {
        bits.max(288)
    } else {
        bits.max(192)
    }
}

/// Compact key for memoizing local segment weights on `(row, col)` box tuples.
#[derive(Clone, Debug, PartialEq, Eq, Hash)]
struct BoxKeyVec {
    inline_len: u8,
    inline: [(u8, u8); 8],
    spill: Vec<(u8, u8)>,
}

impl BoxKeyVec {
    #[inline]
    fn from_slice(boxes: &[(u8, u8)]) -> Self {
        if boxes.len() <= 8 {
            let mut inline = [(0u8, 0u8); 8];
            inline[..boxes.len()].copy_from_slice(boxes);
            Self {
                inline_len: boxes.len() as u8,
                inline,
                spill: Vec::new(),
            }
        } else {
            Self {
                inline_len: 255,
                inline: [(0u8, 0u8); 8],
                spill: boxes.to_vec(),
            }
        }
    }
}

#[inline]
fn box_content(b: (u8, u8)) -> i32 {
    (b.1 as i32) - (b.0 as i32)
}

#[inline]
fn swap_standard(b1: (u8, u8), b2: (u8, u8)) -> bool {
    b1.0 != b2.0 && b1.1 != b2.1
}

#[derive(Clone, Debug)]
struct OrbitRow {
    diag_a: Float,
    partner: Option<(usize, Float)>,
}

struct SegmentWeightMpfr {
    gens: Vec<usize>,
    a: usize,
    b: usize,
    /// `(sign, gen_1based, shift_d)` in original word order inside this segment.
    letters: Vec<(i32, usize, Float)>,
    q: Float,
    h: Float,
    prec: u32,
    cache: RwLock<HashMap<BoxKeyVec, Float>>,
}

impl SegmentWeightMpfr {
    fn new(
        gens: Vec<usize>,
        letters: Vec<(i32, usize, Float)>,
        q: Float,
        h: Float,
        prec: u32,
    ) -> Self {
        let a = *gens.first().expect("non-empty segment generators");
        let b = *gens.last().expect("non-empty segment generators");
        Self {
            gens,
            a,
            b,
            letters,
            q,
            h,
            prec,
            cache: RwLock::new(HashMap::with_capacity(256)),
        }
    }

    fn eval_orbit_weight(&self, boxes: &[(u8, u8)]) -> Float {
        // BFS over all standard re-fillings reachable by swapping non-adjacent consecutive boxes.
        let mut nodes: Vec<Vec<(u8, u8)>> = vec![boxes.to_vec()];
        let mut idx_map: HashMap<Vec<(u8, u8)>, usize> = HashMap::new();
        idx_map.insert(boxes.to_vec(), 0);

        let mut head = 0usize;
        while head < nodes.len() {
            let cur = nodes[head].clone();
            head += 1;
            for &g in &self.gens {
                let off = g - self.a;
                if swap_standard(cur[off], cur[off + 1]) {
                    let mut nxt = cur.clone();
                    nxt.swap(off, off + 1);
                    if !idx_map.contains_key(&nxt) {
                        let new_id = nodes.len();
                        idx_map.insert(nxt.clone(), new_id);
                        nodes.push(nxt);
                    }
                }
            }
        }

        let n_nodes = nodes.len();
        let mut gen_mats: HashMap<usize, Vec<OrbitRow>> = HashMap::with_capacity(self.gens.len());
        for &g in &self.gens {
            let off = g - self.a;
            let mut rows = Vec::with_capacity(n_nodes);
            for t in &nodes {
                let rho = box_content(t[off + 1]) - box_content(t[off]);
                let q_neg2rho = self.q.clone().pow(-2 * rho);
                let denom = Float::with_val(self.prec, 1) - q_neg2rho;
                let diag_a = Float::with_val(self.prec, &self.h) / denom;

                if swap_standard(t[off], t[off + 1]) {
                    let mut swapped = t.clone();
                    swapped.swap(off, off + 1);
                    let j = idx_map[&swapped];
                    let q_pos2rho = self.q.clone().pow(2 * rho);
                    let denom_p = Float::with_val(self.prec, 1) - q_pos2rho;
                    let a_prime = Float::with_val(self.prec, &self.h) / denom_p;
                    let b_sq = Float::with_val(self.prec, &diag_a) * &a_prime
                        + Float::with_val(self.prec, 1);
                    let b_off = b_sq.abs().sqrt();
                    rows.push(OrbitRow {
                        diag_a,
                        partner: Some((j, b_off)),
                    });
                } else {
                    rows.push(OrbitRow {
                        diag_a,
                        partner: None,
                    });
                }
            }
            gen_mats.insert(g, rows);
        }

        // Apply segment letters right-to-left to e_0 so `v[0] = ⟨T | F_seg | T⟩`.
        let mut v: Vec<Float> = (0..n_nodes)
            .map(|idx| Float::with_val(self.prec, if idx == 0 { 1 } else { 0 }))
            .collect();
        let mut nxt_v: Vec<Float> = (0..n_nodes)
            .map(|_| Float::with_val(self.prec, 0))
            .collect();

        for (sign, g, shift_d) in self.letters.iter().rev() {
            let rows = &gen_mats[g];
            for (r, row) in rows.iter().enumerate() {
                let diag_shifted = if *sign > 0 {
                    Float::with_val(self.prec, &row.diag_a)
                } else {
                    Float::with_val(self.prec, &row.diag_a) - shift_d
                };
                let mut acc = diag_shifted * &v[r];
                if let Some((j, ref b_off)) = row.partner {
                    acc += Float::with_val(self.prec, b_off) * &v[j];
                }
                nxt_v[r] = acc;
            }
            std::mem::swap(&mut v, &mut nxt_v);
        }

        v.into_iter().next().unwrap()
    }

    fn weight(&self, boxes: &[(u8, u8)]) -> Float {
        let key = BoxKeyVec::from_slice(boxes);
        if let Some(hit) = self.cache.read().unwrap().get(&key).cloned() {
            return hit;
        }
        let val = self.eval_orbit_weight(boxes);
        self.cache.write().unwrap().insert(key, val.clone());
        val
    }
}

/// Factor `word` into maximal contiguous segments with pairwise-disjoint generator intervals.
fn build_segments_mpfr(
    n_strands: usize,
    word: &[(i32, u32)],
    q: &Float,
    h: &Float,
    prec: u32,
    avg_shifts: Option<&[String]>,
) -> Result<Vec<SegmentWeightMpfr>, String> {
    if let Some(sh) = avg_shifts {
        if sh.len() != word.len() {
            return Err(format!(
                "seminormal_path_sum_mpfr: avg_shifts length {} != word length {}",
                sh.len(),
                word.len()
            ));
        }
    }
    if word.is_empty() {
        return Ok(Vec::new());
    }

    let half_h = Float::with_val(prec, h) / 2;
    let mut parsed_shifts: Vec<Float> = Vec::with_capacity(word.len());
    for (idx, &(sign, gen)) in word.iter().enumerate() {
        if gen == 0 || (gen as usize) >= n_strands {
            return Err(format!(
                "seminormal_path_sum_mpfr: generator index {gen} out of range 1..{n_strands}"
            ));
        }
        if !(-1..=1).contains(&sign) {
            return Err(format!(
                "seminormal_path_sum_mpfr: invalid crossing sign {sign} at position {idx} (expected -1, 0, or 1)"
            ));
        }
        let d = if sign > 0 {
            Float::with_val(prec, 0)
        } else if sign < 0 {
            Float::with_val(prec, h)
        } else {
            match avg_shifts.and_then(|s| s.get(idx)) {
                None => Float::with_val(prec, &half_h),
                Some(s) if s.is_empty() => Float::with_val(prec, &half_h),
                Some(s) => Float::parse(s)
                    .map(|p| Float::with_val(prec, p))
                    .map_err(|_| {
                        format!(
                            "seminormal_path_sum_mpfr: avg_shifts[{idx}] = {s:?} is not a valid decimal"
                        )
                    })?,
            }
        };
        parsed_shifts.push(d);
    }

    let mut first_pos: HashMap<usize, usize> = HashMap::new();
    let mut last_pos: HashMap<usize, usize> = HashMap::new();
    for (pos, &(_s, g)) in word.iter().enumerate() {
        let gu = g as usize;
        first_pos.entry(gu).or_insert(pos);
        last_pos.insert(gu, pos);
    }

    let mut spans: Vec<(usize, usize)> = first_pos
        .keys()
        .map(|&g| (first_pos[&g], last_pos[&g]))
        .collect();
    spans.sort_unstable();

    let mut merged: Vec<(usize, usize)> = Vec::new();
    for (s, e) in spans {
        if let Some(last) = merged.last_mut() {
            if s <= last.1 {
                last.1 = last.1.max(e);
                continue;
            }
        }
        merged.push((s, e));
    }

    let mut raw_segs: Vec<(usize, usize, Vec<usize>, Vec<(i32, usize, Float)>)> =
        Vec::with_capacity(merged.len());
    let mut seen_gens: BTreeSet<usize> = BTreeSet::new();

    for (s, e) in merged {
        let mut gens_set: BTreeSet<usize> = BTreeSet::new();
        let mut letters: Vec<(i32, usize, Float)> = Vec::with_capacity(e - s + 1);
        for pos in s..=e {
            let (sign, g) = word[pos];
            let gu = g as usize;
            gens_set.insert(gu);
            letters.push((sign, gu, parsed_shifts[pos].clone()));
        }
        for &g in &gens_set {
            if !seen_gens.insert(g) {
                return Err(format!(
                    "NotLevelLocal: generator {g} appears in multiple segments"
                ));
            }
        }
        let gens: Vec<usize> = gens_set.into_iter().collect();
        let a = gens[0];
        let b = *gens.last().unwrap();
        raw_segs.push((a, b, gens, letters));
    }

    raw_segs.sort_by_key(|&(a, _, _, _)| a);
    for pair in raw_segs.windows(2) {
        let prev_b = pair[0].1;
        let next_a = pair[1].0;
        if prev_b >= next_a {
            return Err(format!(
                "NotLevelLocal: generator intervals [{}..={}] and [{}..={}] interleave",
                pair[0].0, prev_b, next_a, pair[1].1
            ));
        }
    }

    Ok(raw_segs
        .into_iter()
        .map(|(_a, _b, gens, letters)| {
            SegmentWeightMpfr::new(gens, letters, q.clone(), h.clone(), prec)
        })
        .collect())
}

/// Exact standard-Young-tableau dimension `f^λ = n! / ∏_{(r,c) ∈ λ} hook(r,c)` via `rug::Integer`.
fn hook_dimension_exact(shape: &[usize]) -> Integer {
    let n: usize = shape.iter().sum();
    if n <= 1 {
        return Integer::from(1);
    }
    let mut numer = Integer::from(1);
    for k in 2..=n {
        numer *= k as u64;
    }
    let mut denom = Integer::from(1);
    for (r, &row_len) in shape.iter().enumerate() {
        for c in 0..row_len {
            let arm = row_len - c - 1;
            let leg = shape[r + 1..].iter().filter(|&&rl| rl > c).count();
            let hook = (arm + leg + 1) as u64;
            denom *= hook;
        }
    }
    numer / denom
}

fn addable_boxes(shape: &[u8], lam: &[u8]) -> Vec<(Vec<u8>, (u8, u8))> {
    let mut out = Vec::new();
    let rows = shape.len();
    for r in 0..=rows {
        let cur = if r < rows { shape[r] } else { 0 };
        if r >= lam.len() || cur >= lam[r] {
            continue;
        }
        if r > 0 && shape[r - 1] <= cur {
            continue;
        }
        let mut nxt = shape.to_vec();
        if r == rows {
            nxt.push(1);
        } else {
            nxt[r] = cur + 1;
        }
        out.push((nxt, (r as u8, cur)));
    }
    out
}

fn enumerate_fillings(
    shape: &[u8],
    lam: &[u8],
    m: usize,
    prefix: &mut Vec<(u8, u8)>,
    out: &mut Vec<(Vec<u8>, Vec<(u8, u8)>)>,
) {
    if m == 0 {
        out.push((shape.to_vec(), prefix.clone()));
        return;
    }
    for (nxt_shape, bx) in addable_boxes(shape, lam) {
        prefix.push(bx);
        enumerate_fillings(&nxt_shape, lam, m - 1, prefix, out);
        prefix.pop();
    }
}

fn eval_single_shape_with_segments(
    shape: &[usize],
    n_strands: usize,
    segs: &[SegmentWeightMpfr],
    prec: u32,
) -> Result<Float, String> {
    let sum_lam: usize = shape.iter().sum();
    if sum_lam != n_strands {
        return Ok(Float::with_val(prec, 0));
    }
    if n_strands == 0 {
        return Ok(Float::with_val(prec, 1));
    }
    if segs.is_empty() {
        let f_lam = hook_dimension_exact(shape);
        return Ok(Float::with_val(prec, f_lam));
    }
    if shape.iter().any(|&x| x > 250) {
        return Err("seminormal_path_sum_mpfr: partition part exceeds u8 limit 250".to_string());
    }

    let lam_u8: Vec<u8> = shape.iter().map(|&x| x as u8).collect();
    let mut states: HashMap<(Vec<u8>, (u8, u8)), Float> = HashMap::new();
    states.insert((Vec::new(), NO_BOX), Float::with_val(prec, 1));
    let mut k = 0usize;

    for sw in segs {
        let (a, b) = (sw.a, sw.b);
        // Advance untouched entries `k + 1 ..= a`; collapse `bx` until `k + 1 == a`.
        while k < a {
            let keep_box = k + 1 == a;
            let mut nxt: HashMap<(Vec<u8>, (u8, u8)), Float> =
                HashMap::with_capacity(states.len() * 2);
            for ((sh, _bx), wgt) in &states {
                if wgt.is_zero() {
                    continue;
                }
                for (new_sh, bx) in addable_boxes(sh, &lam_u8) {
                    let key = (new_sh, if keep_box { bx } else { NO_BOX });
                    nxt.entry(key)
                        .and_modify(|acc| *acc += wgt)
                        .or_insert_with(|| Float::with_val(prec, wgt));
                }
            }
            states = nxt;
            k += 1;
        }
        if k != a {
            return Err(format!(
                "NotLevelLocal: segment starting at generator {a} reached at entry {k}"
            ));
        }

        let m = b + 1 - a;
        let mut nxt: HashMap<(Vec<u8>, (u8, u8)), Float> =
            HashMap::with_capacity(states.len() * 2);
        let mut fillings_buf: Vec<(Vec<u8>, Vec<(u8, u8)>)> = Vec::new();
        let mut prefix_buf: Vec<(u8, u8)> = Vec::with_capacity(m + 1);

        for ((sh, bx), wgt) in &states {
            if wgt.is_zero() {
                continue;
            }
            fillings_buf.clear();
            prefix_buf.clear();
            prefix_buf.push(*bx);
            enumerate_fillings(sh, &lam_u8, m, &mut prefix_buf, &mut fillings_buf);
            for (fin_sh, full_boxes) in &fillings_buf {
                let seg_w = sw.weight(full_boxes);
                if seg_w.is_zero() {
                    continue;
                }
                let prod = Float::with_val(prec, wgt) * seg_w;
                let last_bx = *full_boxes.last().unwrap();
                nxt.entry((fin_sh.clone(), last_bx))
                    .and_modify(|acc| *acc += &prod)
                    .or_insert(prod);
            }
        }
        states = nxt;
        k = b + 1;
    }

    // Advance remaining untouched entries `k + 1 ..= n` with collapsed box state.
    while k < n_strands {
        let mut nxt: HashMap<(Vec<u8>, (u8, u8)), Float> = HashMap::with_capacity(states.len());
        for ((sh, _bx), wgt) in &states {
            if wgt.is_zero() {
                continue;
            }
            for (new_sh, _new_bx) in addable_boxes(sh, &lam_u8) {
                nxt.entry((new_sh, NO_BOX))
                    .and_modify(|acc| *acc += wgt)
                    .or_insert_with(|| Float::with_val(prec, wgt));
            }
        }
        states = nxt;
        k += 1;
    }

    let mut total = Float::with_val(prec, 0);
    for ((sh, _bx), wgt) in states {
        if sh == lam_u8 {
            total += wgt;
        }
    }
    Ok(total)
}

/// Evaluate `χ^λ(T_β)` for a single partition `shape ⊢ n` on a level-local word at `dps`
/// decimal digits using MPFR (`prec_bits >= 280` for `dps >= 80`, zero `f64`).
pub fn chi_lambda_path_sum_mpfr(
    shape: &[usize],
    word: &[(i32, u32)],
    q_str: &str,
    dps: u32,
    avg_shifts: Option<&[String]>,
) -> Result<String, String> {
    let prec = path_sum_work_prec_bits(dps);
    let n_strands: usize = shape.iter().sum();
    if n_strands == 0 {
        return Ok(Float::with_val(prec, 1).to_string_radix(10, Some(dps as usize)));
    }
    let q = Float::parse(q_str)
        .map(|p| Float::with_val(prec, p))
        .map_err(|_| format!("seminormal_path_sum_mpfr: invalid q_str {q_str:?}"))?;
    let h = Float::with_val(prec, &q) - Float::with_val(prec, q.clone().recip());
    let segs = build_segments_mpfr(n_strands, word, &q, &h, prec, avg_shifts)?;
    let val = eval_single_shape_with_segments(shape, n_strands, &segs, prec)?;
    Ok(val.to_string_radix(10, Some(dps as usize)))
}

/// Rayon-parallel batch evaluation of `χ^λ(T_β)` across `shapes` sharing one level-local
/// segmentation and thread-safe MPFR local-orbit weight cache.
pub fn chi_lambdas_path_sum_mpfr(
    shapes: &[Vec<usize>],
    word: &[(i32, u32)],
    q_str: &str,
    dps: u32,
    avg_shifts: Option<&[String]>,
) -> Result<Vec<String>, String> {
    if shapes.is_empty() {
        return Ok(Vec::new());
    }
    let prec = path_sum_work_prec_bits(dps);
    let n_strands: usize = shapes[0].iter().sum();
    let q = Float::parse(q_str)
        .map(|p| Float::with_val(prec, p))
        .map_err(|_| format!("seminormal_path_sum_mpfr: invalid q_str {q_str:?}"))?;
    let h = Float::with_val(prec, &q) - Float::with_val(prec, q.clone().recip());
    let segs = build_segments_mpfr(n_strands, word, &q, &h, prec, avg_shifts)?;

    shapes
        .par_iter()
        .map(|sh| {
            let v = eval_single_shape_with_segments(sh, n_strands, &segs, prec)?;
            Ok(v.to_string_radix(10, Some(dps as usize)))
        })
        .collect()
}

/// Evaluate `(λ, χ^λ(T_β))` across **all** partitions `λ ⊢ n_strands` in parallel using the
/// dim-free MPFR path-sum kernel (`qou-s7ld`), scaling cleanly to `H_15` (`⁵Li`, 176 partitions)
/// and `H_18` (`⁶Li`, 385 partitions) at `>= 85 dps`.
pub fn chi_all_partitions_path_sum_mpfr(
    n_strands: usize,
    word: &[(i32, u32)],
    q_str: &str,
    dps: u32,
    avg_shifts: Option<&[String]>,
) -> Result<Vec<(Vec<usize>, String)>, String> {
    let prec = path_sum_work_prec_bits(dps);
    let shapes = partitions_of(n_strands);
    if n_strands == 0 {
        return Ok(vec![(
            Vec::new(),
            Float::with_val(prec, 1).to_string_radix(10, Some(dps as usize)),
        )]);
    }
    let q = Float::parse(q_str)
        .map(|p| Float::with_val(prec, p))
        .map_err(|_| format!("seminormal_path_sum_mpfr: invalid q_str {q_str:?}"))?;
    let h = Float::with_val(prec, &q) - Float::with_val(prec, q.clone().recip());
    let segs = build_segments_mpfr(n_strands, word, &q, &h, prec, avg_shifts)?;

    shapes
        .into_par_iter()
        .map(|sh| {
            let v = eval_single_shape_with_segments(&sh, n_strands, &segs, prec)?;
            Ok((sh, v.to_string_radix(10, Some(dps as usize))))
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::seminormal_mpfr::chi_lambda_braid_mpfr_shift;

    const Q0_PROTON_90: &str =
        "1.10997858275138080759166909561076887987449912187357873607281424022949547791029024952972365";

    fn rel_diff_mpfr(a_str: &str, b_str: &str, prec: u32) -> Float {
        let a = Float::with_val(prec, Float::parse(a_str).unwrap());
        let b = Float::with_val(prec, Float::parse(b_str).unwrap());
        let diff = Float::with_val(prec, &a - &b).abs();
        let scale = b.abs().max(&Float::with_val(prec, 1));
        diff / scale
    }

    #[test]
    fn test_work_prec_at_85_dps_exceeds_280_bits() {
        assert!(path_sum_work_prec_bits(85) >= 280);
    }

    #[test]
    fn test_parity_with_seminormal_mpfr_all_partitions_h6_and_h9_at_85_dps() {
        let dps = 85u32;
        let check_prec = 340u32;
        let tol = Float::with_val(check_prec, Float::parse("1e-83").unwrap());

        // Deuteron-like H_6 Borromean chain word with Pos, Inv, and Avg letters (23 crossings).
        let word_h6: Vec<(i32, u32)> = vec![
            (1, 1), (-1, 2), (1, 1), (-1, 2), (1, 1), (-1, 2),
            (1, 1), (0, 1), (1, 2), (1, 1), (1, 1),
            (0, 3),
            (1, 4), (-1, 5), (1, 4), (-1, 5), (1, 4), (-1, 5),
            (1, 4), (-1, 4), (-1, 5), (0, 4), (1, 4),
        ];
        let res_h6 = chi_all_partitions_path_sum_mpfr(6, &word_h6, Q0_PROTON_90, dps, None)
            .expect("H_6 word is level-local");
        assert_eq!(res_h6.len(), 11);
        for (sh, got) in &res_h6 {
            let expected = chi_lambda_braid_mpfr_shift(sh, &word_h6, Q0_PROTON_90, dps + 6, None);
            let err = rel_diff_mpfr(got, &expected, check_prec);
            assert!(
                err < tol,
                "H_6 parity mismatch on {sh:?}: got={got}, expected={expected}, err={err}"
            );
        }

        // Triton-like H_9 Borromean chain word (35 crossings).
        let mut word_h9 = word_h6.clone();
        word_h9.push((-1, 6));
        word_h9.extend_from_slice(&[
            (1, 7), (-1, 8), (1, 7), (-1, 8), (1, 7), (-1, 8),
            (-1, 7), (-1, 7), (-1, 8), (0, 7), (1, 7),
        ]);
        let res_h9 = chi_all_partitions_path_sum_mpfr(9, &word_h9, Q0_PROTON_90, dps, None)
            .expect("H_9 word is level-local");
        assert_eq!(res_h9.len(), 30);
        for (sh, got) in &res_h9 {
            let expected = chi_lambda_braid_mpfr_shift(sh, &word_h9, Q0_PROTON_90, dps + 6, None);
            let err = rel_diff_mpfr(got, &expected, check_prec);
            assert!(
                err < tol,
                "H_9 parity mismatch on {sh:?}: got={got}, expected={expected}, err={err}"
            );
        }
    }

    #[test]
    fn test_rejects_non_level_local_word() {
        // σ_1 σ_3 σ_1 σ_2: segment [1, 3] interleaves with segment [2].
        let bad = vec![(1, 1), (1, 3), (1, 1), (1, 2)];
        let err = chi_lambda_path_sum_mpfr(&[2, 2], &bad, Q0_PROTON_90, 85, None);
        assert!(err.is_err());
    }
}
