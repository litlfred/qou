// v5: Canonical-form maintenance — no global reduction passes.
//
// Key insight: if all words in the element are already in canonical
// (reduced) form, then multiplying by (c·σ_k + d) only creates
// reducible pairs at the JUNCTION — the last char of w and the new σ_k.
//
// Instead of multiply-then-reduce-all, we:
// 1. For each word w, compute w·σ_k
// 2. Reduce ONLY at the junction (last 3 chars)
// 3. If a reduction produces a new word that's ALSO reducible at its
//    junction, propagate LEFT until stable
//
// This is O(L) per word (propagate at most L positions left) instead of
// O(n × L × passes) for the global reduce_all.
//
// For 30K words of length 30: v4 = 50s, v5 estimate = 0.5s (100× faster).

#![allow(unused_imports, dead_code)]
pub use rustc_hash::FxHashMap;
use std::time::Instant;

const GENS_PER_CHUNK: usize = 32;
const MAX_CHUNKS: usize = 4;
const MAX_WORD_LEN: usize = GENS_PER_CHUNK * MAX_CHUNKS;

#[derive(Clone, Copy, PartialEq, Eq, Hash)]
struct TreeWord {
    len: u8,
    chunks: [u128; MAX_CHUNKS],
}

impl TreeWord {
    const EMPTY: TreeWord = TreeWord { len: 0, chunks: [0; MAX_CHUNKS] };

    #[inline] fn len(self) -> usize { self.len as usize }

    #[inline]
    fn get(self, pos: usize) -> u8 {
        let (chunk, bit) = (pos / GENS_PER_CHUNK, (pos % GENS_PER_CHUNK) * 4);
        ((self.chunks[chunk] >> bit) & 0xF) as u8
    }

    #[inline]
    fn set(&mut self, pos: usize, val: u8) {
        let (chunk, bit) = (pos / GENS_PER_CHUNK, (pos % GENS_PER_CHUNK) * 4);
        self.chunks[chunk] = (self.chunks[chunk] & !(0xFu128 << bit)) | ((val as u128) << bit);
    }

    #[inline]
    fn push(self, gen: u8) -> TreeWord {
        let mut w = self; let l = self.len as usize;
        w.set(l, gen); w.len = (l + 1) as u8; w
    }

    fn drop_last(self) -> TreeWord {
        if self.len == 0 { return self; }
        let mut w = self; let l = self.len as usize;
        w.set(l - 1, 0); w.len = (l - 1) as u8; w
    }

    /// Remove generator at position pos, shifting everything after left.
    fn remove_at(self, pos: usize) -> TreeWord {
        let l = self.len as usize;
        let mut result = TreeWord { len: (l - 1) as u8, chunks: [0; MAX_CHUNKS] };
        let mut j = 0;
        for i in 0..l {
            if i == pos { continue; }
            result.set(j, self.get(i));
            j += 1;
        }
        result
    }

    /// Append σ_k to word w, then reduce at junction by propagating left.
    #[cfg(feature = "mpfr")]
    fn push_and_reduce(self, gen: u8, ha: &rug::Float) -> Vec<(TreeWord, rug::Float)> {
        let mut w = self.push(gen);
        let mut results = Vec::new();
        let prec = ha.prec();
        Self::reduce_from_right(&mut w, ha, &mut results, rug::Float::with_val(prec, 1u32));
        results
    }

    /// Reduce a word starting from the right and propagating left.
    #[cfg(feature = "mpfr")]
    fn reduce_from_right(
        w: &mut TreeWord,
        ha: &rug::Float,
        results: &mut Vec<(TreeWord, rug::Float)>,
        scale: rug::Float,
    ) {
        let l = w.len();
        if l < 2 {
            results.push((*w, scale));
            return;
        }
        let prec = ha.prec();
        let mut pos = l - 2;
        loop {
            let a = w.get(pos);
            let b = w.get(pos + 1);

            if a == b {
                let w1 = w.remove_at(pos + 1);
                let w2 = w1.remove_at(pos);
                let mut w1m = w1;
                let s_ha = rug::Float::with_val(prec, &scale * ha);
                Self::reduce_from_right(&mut w1m, ha, results, s_ha);
                let mut w2m = w2;
                Self::reduce_from_right(&mut w2m, ha, results, scale);
                return;
            }

            if (a as i16 - b as i16) >= 2 {
                w.set(pos, b);
                w.set(pos + 1, a);
                if pos > 0 {
                    pos -= 1;
                    continue;
                } else {
                    results.push((*w, scale));
                    return;
                }
            }

            if pos + 2 < l {
                let c = w.get(pos + 2);
                if a == c && (a as i16 - b as i16).abs() == 1 && b < a {
                    w.set(pos, b);
                    w.set(pos + 1, a);
                    w.set(pos + 2, b);
                    if pos > 0 {
                        pos -= 1;
                        continue;
                    } else {
                        results.push((*w, scale));
                        return;
                    }
                }
            }

            if pos == 0 { break; }
            pos -= 1;
        }

        results.push((*w, scale));
    }

    fn find_reduction(self) -> Option<(usize, u8)> {
        let l = self.len();
        if l < 2 { return None; }
        for pos in 0..l-1 {
            let a = self.get(pos);
            let b = self.get(pos + 1);
            if a == b { return Some((pos, 0)); }
            if (a as i16 - b as i16) >= 2 { return Some((pos, 1)); }
            if pos + 2 < l {
                let c = self.get(pos + 2);
                if a == c && (a as i16 - b as i16).abs() == 1 && b < a {
                    return Some((pos, 2));
                }
            }
        }
        None
    }
}

impl std::fmt::Debug for TreeWord {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        let l = self.len();
        if l == 0 { return write!(f, "𝟏"); }
        for i in 0..l { if i > 0 { write!(f, ".")?; } write!(f, "σ{}", self.get(i))?; }
        Ok(())
    }
}

#[cfg(feature = "mpfr")]
mod mpfr_engine {
    use super::*;
    use rug::ops::Pow;
    use rug::Float;

    const PREC: u32 = 192;

    fn fz() -> Float { Float::with_val(PREC, 0u32) }
    fn f1() -> Float { Float::with_val(PREC, 1u32) }
    fn eps() -> Float { Float::with_val(PREC, Float::parse("1e-45").unwrap()) }
    fn fstr(x: &Float, digits: usize) -> String { x.to_string_radix(10, Some(digits)) }
    fn add_entry(map: &mut FxHashMap<TreeWord, Float>, key: TreeWord, delta: Float) {
        map.entry(key)
            .and_modify(|v| *v += &delta)
            .or_insert(delta);
    }

    struct HeckeElem {
        terms: FxHashMap<TreeWord, Float>,
    }

    impl HeckeElem {
        fn new() -> Self { Self { terms: FxHashMap::default() } }
        fn identity() -> Self { let mut h = Self::new(); h.terms.insert(TreeWord::EMPTY, f1()); h }
        fn n_terms(&self) -> usize { self.terms.len() }
        fn clean(&mut self) {
            let cut = eps();
            self.terms.retain(|_, c| c.clone().abs() > cut);
        }
        fn histogram(&self) -> Vec<usize> {
            let mx = self.terms.keys().map(|w| w.len()).max().unwrap_or(0);
            let mut h = vec![0usize; mx + 1];
            for w in self.terms.keys() { h[w.len()] += 1; }
            h
        }
        fn memory_bytes(&self) -> usize { self.terms.len() * 112 }
    }

    #[derive(Clone)]
    struct PauliAcc {
        tr_alt: Float,
        tr_sym: Float,
        net: Float,
        per_length_net: Vec<Float>,
        per_length_abs: Vec<Float>,
        per_length_count: Vec<u64>,
    }

    impl PauliAcc {
        fn zero() -> Self {
            Self {
                tr_alt: fz(),
                tr_sym: fz(),
                net: fz(),
                per_length_net: Vec::new(),
                per_length_abs: Vec::new(),
                per_length_count: Vec::new(),
            }
        }
        fn add(&mut self, coeff: &Float, word_len: usize, q: &Float, qi: &Float) {
            let neg_qi = Float::with_val(PREC, -qi);
            let p_alt = Float::with_val(PREC, neg_qi.pow(word_len as u32));
            let p_sym = Float::with_val(PREC, q.clone().pow(word_len as u32));
            self.tr_alt += Float::with_val(PREC, coeff * &p_alt);
            self.tr_sym += Float::with_val(PREC, coeff * &p_sym);
            self.net += coeff;
            while self.per_length_net.len() <= word_len {
                self.per_length_net.push(fz());
                self.per_length_abs.push(fz());
                self.per_length_count.push(0);
            }
            self.per_length_net[word_len] += coeff;
            self.per_length_abs[word_len] += coeff.clone().abs();
            self.per_length_count[word_len] += 1;
        }
        fn from_elem(elem: &HeckeElem, q: &Float, qi: &Float) -> Self {
            let mut acc = Self::zero();
            for (w, c) in &elem.terms { acc.add(c, w.len(), q, qi); }
            acc
        }
        fn merge(&mut self, other: &PauliAcc) {
            self.tr_alt += &other.tr_alt;
            self.tr_sym += &other.tr_sym;
            self.net += &other.net;
            for (i, (n, a)) in other.per_length_net.iter().zip(other.per_length_abs.iter()).enumerate() {
                while self.per_length_net.len() <= i {
                    self.per_length_net.push(fz());
                    self.per_length_abs.push(fz());
                    self.per_length_count.push(0);
                }
                self.per_length_net[i] += n;
                self.per_length_abs[i] += a;
                self.per_length_count[i] += other.per_length_count.get(i).copied().unwrap_or(0);
            }
        }
        fn shell_factor(&self) -> Float {
            let mut w_opt = fz();
            for x in self.per_length_abs.iter().take(2) { w_opt += x; }
            let mut w_total = fz();
            for x in &self.per_length_abs { w_total += x; }
            if w_total > 0u32 { Float::with_val(PREC, &w_opt / &w_total) } else { fz() }
        }
        fn palindromic_defect(&self) -> Float {
            let n = self.per_length_abs.len();
            if n == 0 { return fz(); }
            let mut total = fz();
            for x in &self.per_length_abs { total += x; }
            let cut = Float::with_val(PREC, Float::parse("1e-40").unwrap());
            if total < cut { return fz(); }
            let mut defect = fz();
            for i in 0..n {
                let dual = n - 1 - i;
                let rhs = self.per_length_abs.get(dual).cloned().unwrap_or_else(fz);
                defect += Float::with_val(PREC, &self.per_length_abs[i] - &rhs).abs();
            }
            Float::with_val(PREC, &defect / &total)
        }
    }

    struct Engine { ha: Float, q: Float, qi: Float }

    impl Engine {
        fn new(q: Float) -> Self {
            let qi = Float::with_val(PREC, 1u32) / &q;
            let ha = Float::with_val(PREC, &q - &qi);
            Self { ha, q, qi }
        }

        fn crossing_coeffs(&self, ti: u8, tj: u8) -> (Float, Float) {
            match (ti, tj) {
                (b'p', b'p') => (f1(), fz()),
                (b'n', b'n') => (f1(), Float::with_val(PREC, -&self.ha)),
                _ => {
                    let neg_ha = Float::with_val(PREC, -&self.ha);
                    (f1(), Float::with_val(PREC, neg_ha / 2u32))
                }
            }
        }

        fn multiply_canonical(&self, elem: &mut HeckeElem, gen: u8, c: &Float, d: &Float) {
            let old: Vec<(TreeWord, Float)> = elem.terms.drain().collect();
            let cut = eps();
            let d_nz = d.clone().abs() > cut;
            let c_nz = c.clone().abs() > cut;
            for (w, coeff) in old {
                if d_nz {
                    add_entry(&mut elem.terms, w, Float::with_val(PREC, &coeff * d));
                }
                if c_nz {
                    let cc = Float::with_val(PREC, &coeff * c);
                    let outputs = w.push_and_reduce(gen, &self.ha);
                    for (w_out, scale) in outputs {
                        add_entry(&mut elem.terms, w_out, Float::with_val(PREC, &cc * &scale));
                    }
                }
            }
            elem.clean();
        }

        fn multiply_canonical_bounded(
            &self,
            elem: &mut HeckeElem,
            gen: u8,
            c: &Float,
            d: &Float,
            accum: &mut PauliAcc,
            max_terms: usize,
        ) {
            self.multiply_canonical(elem, gen, c, d);
            if elem.n_terms() > max_terms {
                let removed = self.apply_quotient_with_pauli(&mut elem.terms);
                accum.merge(&removed);
            }
        }

        fn apply_quotient_with_pauli(&self, terms: &mut FxHashMap<TreeWord, Float>) -> PauliAcc {
            let mut removed = PauliAcc::zero();
            let cut = eps();
            let max_len = terms.keys().map(|w| w.len()).max().unwrap_or(0);
            for target_len in (2..=max_len).rev() {
                let to_remove: Vec<TreeWord> = terms.keys()
                    .filter(|w| w.len() == target_len && terms[*w].clone().abs() > cut)
                    .filter(|w| {
                        let prefix = w.drop_last();
                        terms.get(&prefix).map_or(false, |c| c.clone().abs() > cut)
                    })
                    .cloned()
                    .collect();
                for word in to_remove {
                    let coeff = terms.remove(&word).unwrap_or_else(fz);
                    removed.add(&coeff, word.len(), &self.q, &self.qi);
                }
            }
            let adj_remove: Vec<TreeWord> = terms.keys()
                .filter(|w| w.len() == 2 && terms[*w].clone().abs() > cut && w.get(1) == w.get(0) + 1)
                .filter(|w| {
                    let sigma_j = TreeWord::EMPTY.push(w.get(1));
                    terms.get(&sigma_j).map_or(false, |c| c.clone().abs() > cut)
                })
                .cloned()
                .collect();
            for word in adj_remove {
                let coeff = terms.remove(&word).unwrap_or_else(fz);
                removed.add(&coeff, 2, &self.q, &self.qi);
            }
            terms.retain(|_, c| c.clone().abs() > cut);
            removed
        }

        fn analyze_patterns(terms: &FxHashMap<TreeWord, Float>, top_n: usize) -> Vec<(Vec<u8>, usize, Float)> {
            let mut suffix_counts: FxHashMap<Vec<u8>, (usize, Float)> = FxHashMap::default();
            for (word, coeff) in terms {
                let l = word.len();
                for pat_len in 2..=std::cmp::min(4, l) {
                    let mut suffix = Vec::with_capacity(pat_len);
                    for j in (l - pat_len)..l { suffix.push(word.get(j)); }
                    let entry = suffix_counts.entry(suffix).or_insert_with(|| (0, fz()));
                    entry.0 += 1;
                    entry.1 += coeff.clone().abs();
                }
            }
            let mut patterns: Vec<(Vec<u8>, usize, Float)> = suffix_counts.into_iter()
                .map(|(pat, (count, weight))| (pat, count, weight)).collect();
            patterns.sort_by(|a, b| b.1.cmp(&a.1));
            patterns.into_iter().take(top_n).collect()
        }

        fn build_nucleus_pauli(&self, z: usize, n: usize, quotient_after: usize)
            -> (HeckeElem, PauliAcc)
        {
            let a = z + n;
            let mut types = vec![b'p'; z];
            types.extend(vec![b'n'; n]);
            let mut elem = HeckeElem::identity();
            let mut accum = PauliAcc::zero();
            let t_start = Instant::now();
            let max_terms = if a > quotient_after { 50_000 } else { usize::MAX };
            let zero_cut = Float::with_val(PREC, Float::parse("1e-40").unwrap());

            for k in 1..a {
                for i in 0..k {
                    let t_cross = Instant::now();
                    let n_before = elem.n_terms();
                    let (c, d) = self.crossing_coeffs(types[i], types[k]);
                    self.multiply_canonical_bounded(&mut elem, i as u8, &c, &d, &mut accum, max_terms);
                    let cross_ms = t_cross.elapsed().as_millis();
                    if cross_ms > 200 || elem.n_terms() > 10000 {
                        let stripped = if elem.n_terms() < n_before * 2 / 3 { " [stripped]" } else { "" };
                        eprintln!("    crossing ({},{}) {}-{}: {} → {} terms, {}ms{}",
                            i, k, types[i] as char, types[k] as char,
                            n_before, elem.n_terms(), cross_ms, stripped);
                    }
                }

                let n_before = elem.n_terms();
                if a > quotient_after && k < a - 1 {
                    if n_before > 1000 {
                        let patterns = Self::analyze_patterns(&elem.terms, 5);
                        eprintln!("    top suffixes: {}",
                            patterns.iter().map(|(pat, cnt, wt)| {
                                let ps: String = pat.iter().map(|g| format!("σ{}", g)).collect::<Vec<_>>().join("·");
                                format!("{}(×{}, w={})", ps, cnt, fstr(wt, 4))
                            }).collect::<Vec<_>>().join("  "));
                    }
                    let mut terms = std::mem::take(&mut elem.terms);
                    let removed = self.apply_quotient_with_pauli(&mut terms);
                    accum.merge(&removed);
                    elem.terms = terms;
                }

                let mem_mb = elem.memory_bytes() / 1_048_576;
                let elapsed_ms = t_start.elapsed().as_millis();
                let mut running = accum.clone();
                for (w, c) in &elem.terms { running.add(c, w.len(), &self.q, &self.qi); }
                let f_running = if running.net.clone().abs() > zero_cut {
                    Float::with_val(PREC, &running.tr_alt / &running.net).abs()
                } else { fz() };

                if n_before != elem.n_terms() {
                    eprintln!("  strand {}/{}: {} → {} terms, {}MB, {}.{}s total  F≈{}",
                        k, a-1, n_before, elem.n_terms(), mem_mb,
                        elapsed_ms / 1000, (elapsed_ms % 1000) / 100, fstr(&f_running, 6));
                } else {
                    eprintln!("  strand {}/{}: {} terms, {}MB, {}.{}s total  F≈{}",
                        k, a-1, elem.n_terms(), mem_mb,
                        elapsed_ms / 1000, (elapsed_ms % 1000) / 100, fstr(&f_running, 6));
                }
            }

            let unreduced: usize = elem.terms.keys().filter(|w| w.find_reduction().is_some()).count();
            if unreduced > 0 {
                eprintln!("  WARNING: {} unreduced terms remain!", unreduced);
            }

            (elem, accum)
        }
    }

    fn is_palindromic(h: &[usize]) -> bool { let n=h.len(); (0..n/2).all(|i| h[i]==h[n-1-i]) }

    fn nucleus_name(z: usize, n: usize) -> String {
        let a=z+n;
        let s=match z {1=>"H",2=>"He",3=>"Li",4=>"Be",5=>"B",6=>"C",7=>"N",8=>"O",9=>"F",10=>"Ne",_=>"?"};
        format!("{}{}({},{})", a, s, z, n)
    }

    pub fn run() {
        let args: Vec<String> = std::env::args().collect();
        let q0 = qou_constants::q0::proton(PREC);
        let engine = Engine::new(q0);
        let zero_cut = Float::with_val(PREC, Float::parse("1e-40").unwrap());

        if args.len() < 2 {
            eprintln!("Usage: v5 pauli Z N | pauli A_max | bench A");
            std::process::exit(1);
        }

        match args[1].as_str() {
            "bench" => {
                let a: usize = args[2].parse().unwrap();
                let z = a / 2; let n = a - z;
                eprintln!("Benchmark: N({},{}) A={}", z, n, a);
                let t0 = Instant::now();
                let (elem, _) = engine.build_nucleus_pauli(z, n, if a <= 8 { 999 } else { 8 });
                eprintln!("  {} terms, {}ms", elem.n_terms(), t0.elapsed().as_millis());
            }

            "pauli" => {
                let z: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(0);
                let n: usize = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(0);

                if z > 0 && n > 0 {
                    let a = z + n;
                    let sym = match z {1=>"H",2=>"He",3=>"Li",4=>"Be",5=>"B",6=>"C",7=>"N",8=>"O",9=>"F",10=>"Ne",_=>"?"};
                    let magic = [2,8,20,28,50,82,126];
                    let z_magic = magic.contains(&z);
                    let n_magic = magic.contains(&n);
                    let doubly_magic = z_magic && n_magic;
                    let parity = match (z % 2, n % 2) { (0,0)=>"even-even", (1,1)=>"odd-odd", _=>"mixed" };

                    println!("════════════════════════════════════════════════════════");
                    println!("  Pauli witness for {}{}  (Z={}, N={}, A={})", a, sym, z, n, a);
                    println!("  Parity: {}{}", parity,
                        if doubly_magic { " ★★ DOUBLY MAGIC" }
                        else if z_magic { " (Z magic)" }
                        else if n_magic { " (N magic)" }
                        else { "" });
                    println!("  v5: canonical-form maintenance (192-bit MPFR)");
                    println!("════════════════════════════════════════════════════════");
                    println!();

                    let t0 = Instant::now();
                    let use_q = if a <= 8 { 999 } else { 8 };
                    let (elem, accum) = engine.build_nucleus_pauli(z, n, use_q);

                    let kept = PauliAcc::from_elem(&elem, &engine.q, &engine.qi);
                    let mut total_acc = accum.clone();
                    total_acc.merge(&kept);
                    let tr_alt = total_acc.tr_alt.clone();
                    let net = total_acc.net.clone();
                    let f = if net.clone().abs() > zero_cut {
                        Float::with_val(PREC, &tr_alt / &net).abs()
                    } else { fz() };
                    let _pal = is_palindromic(&elem.histogram());
                    let ms = t0.elapsed().as_millis();
                    let mb = elem.memory_bytes();

                    println!();
                    println!("════════════════════════════════════════════════════════");
                    println!("  RESULT: {}{}  (Z={}, N={}, A={})", a, sym, z, n, a);
                    println!("  Terms: {}, {}.{}MB, {}.{}s",
                        elem.n_terms(),
                        mb / 1_048_576, (mb % 1_048_576) * 10 / 1_048_576,
                        ms / 1000, (ms % 1000) / 100);
                    println!("  tr_alt = {}", fstr(&tr_alt, 14));
                    println!("  net    = {}", fstr(&net, 14));
                    println!("  F_Pauli^({}) = {}", a, fstr(&f, 16));
                    println!("  Shell factor = {}", fstr(&total_acc.shell_factor(), 10));
                    println!("  Palindromic defect = {}", fstr(&total_acc.palindromic_defect(), 10));
                    println!("════════════════════════════════════════════════════════");
                } else {
                    let a_max: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(8);
                    println!("F_PAULI TABLE (A ≤ {}, v5 canonical, 192-bit MPFR)", a_max);
                    for zz in 1..=a_max {
                        let n_min = if zz<=1 {1} else {zz.saturating_sub(1)};
                        for nn in n_min..=(zz+2) {
                            let a = zz+nn;
                            if a < 2 || a > a_max || nn+1 < zz { continue; }
                            let t0 = Instant::now();
                            let use_q = if a <= 8 { 999 } else { 8 };
                            let (elem, accum) = engine.build_nucleus_pauli(zz, nn, use_q);
                            let kept = PauliAcc::from_elem(&elem, &engine.q, &engine.qi);
                            let mut total = accum.clone(); total.merge(&kept);
                            let f = if total.net.clone().abs() > zero_cut {
                                Float::with_val(PREC, &total.tr_alt / &total.net).abs()
                            } else { fz() };
                            let pal = is_palindromic(&elem.histogram());
                            println!("{:>12} {:>3} {:>14} {:>3} {:>8}ms",
                                nucleus_name(zz,nn), a, fstr(&f, 10),
                                if pal {"Y"} else {" "}, t0.elapsed().as_millis());
                        }
                    }
                }
            }

            _ => { eprintln!("Unknown: {}", args[1]); std::process::exit(1); }
        }
    }
}

fn main() {
    #[cfg(feature = "mpfr")]
    mpfr_engine::run();
    #[cfg(not(feature = "mpfr"))]
    {
        eprintln!("archive/v5 requires the `mpfr` feature (rug + qou-constants/mpfr).");
        std::process::exit(1);
    }
}
