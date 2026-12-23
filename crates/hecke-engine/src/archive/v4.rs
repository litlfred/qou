// v4: Smart reduction — only re-check terms produced by reductions.
// Stable terms are checked ONCE and never rescanned.
// 10× faster than v3's reduce_all for large term counts.
//
// Each chunk holds 31 generators (4 bits each) + 4 bits length.
// Tree depth = number of chunks = ceil(word_length / 31).
// For A ≤ 8:  1 chunk  (same as v2)
// For A ≤ 16: up to 4 chunks (word length up to 120)
//
// Layout: [u128; 4] = 64 bytes per word.
// Chunk i holds generators [31*i .. 31*(i+1)-1].
// Chunk 0 bits 124..127: total length (but only 4 bits = max 15... not enough!)
//
// Fix: store length separately. Use all 128 bits of each chunk for generators.
// 128 bits / 4 bits per gen = 32 generators per chunk.
// 4 chunks × 32 = 128 generators max. Enough for A=16 (max word length 120).

#![allow(unused_imports)]
pub use rustc_hash::FxHashMap;
use std::time::Instant;

const GENS_PER_CHUNK: usize = 32;
const MAX_CHUNKS: usize = 4;
const MAX_WORD_LEN: usize = GENS_PER_CHUNK * MAX_CHUNKS; // 128

/// Tree-packed word: up to 128 generators in 4 × u128 chunks.
/// Length stored in low 8 bits of chunks[0] (generators shifted by 8).
/// Actually simpler: store (len, chunks) as separate fields.
#[derive(Clone, Copy, PartialEq, Eq, Hash)]
struct TreeWord {
    len: u8,                    // word length (0..128)
    chunks: [u128; MAX_CHUNKS], // generators packed 4 bits each
}

impl TreeWord {
    const EMPTY: TreeWord = TreeWord { len: 0, chunks: [0; MAX_CHUNKS] };

    #[inline]
    fn len(self) -> usize { self.len as usize }

    #[inline]
    fn chunk_and_offset(pos: usize) -> (usize, usize) {
        (pos / GENS_PER_CHUNK, (pos % GENS_PER_CHUNK) * 4)
    }

    #[inline]
    fn get(self, pos: usize) -> u8 {
        let (chunk, bit) = Self::chunk_and_offset(pos);
        ((self.chunks[chunk] >> bit) & 0xF) as u8
    }

    #[inline]
    fn set(&mut self, pos: usize, val: u8) {
        let (chunk, bit) = Self::chunk_and_offset(pos);
        self.chunks[chunk] = (self.chunks[chunk] & !(0xFu128 << bit)) | ((val as u128) << bit);
    }

    #[inline]
    fn push(self, gen: u8) -> TreeWord {
        let l = self.len as usize;
        debug_assert!(l < MAX_WORD_LEN);
        let mut w = self;
        w.set(l, gen);
        w.len = (l + 1) as u8;
        w
    }

    #[inline]
    fn drop_last(self) -> TreeWord {
        let l = self.len as usize;
        if l == 0 { return self; }
        let mut w = self;
        w.set(l - 1, 0); // clear the last generator
        w.len = (l - 1) as u8;
        w
    }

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

    fn hecke_reduce(self, pos: usize) -> (TreeWord, TreeWord) {
        let w1 = self.remove_at(pos + 1); // remove second of the pair
        let w2 = w1.remove_at(pos);       // remove first too
        (w1, w2)
    }

    fn swap(self, pos: usize) -> TreeWord {
        let a = self.get(pos);
        let b = self.get(pos + 1);
        let mut w = self;
        w.set(pos, b);
        w.set(pos + 1, a);
        w
    }

    fn yb_replace(self, pos: usize) -> TreeWord {
        let a = self.get(pos);
        let b = self.get(pos + 1);
        let mut w = self;
        w.set(pos, b);
        w.set(pos + 1, a);
        w.set(pos + 2, b);
        w
    }

    #[inline]
    fn junction_reduction(self) -> Option<(usize, u8)> {
        let l = self.len();
        if l < 2 { return None; }
        let pos = l - 2;
        let a = self.get(pos);
        let b = self.get(pos + 1);
        if a == b { return Some((pos, 0)); }
        if (a as i16 - b as i16) >= 2 { return Some((pos, 1)); }
        if l >= 3 {
            let c = self.get(l - 3);
            if c == b && (c as i16 - a as i16).abs() == 1 && a < c {
                return Some((l - 3, 2));
            }
        }
        None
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
        for i in 0..l {
            if i > 0 { write!(f, ".")?; }
            write!(f, "σ{}", self.get(i))?;
        }
        Ok(())
    }
}

// ════════════════════════════════════════════════════════════════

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

        fn memory_bytes(&self) -> usize {
            self.terms.len() * 112
        }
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

    struct Engine {
        ha: Float,
        q: Float,
        qi: Float,
    }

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

        #[allow(dead_code)]
        fn add_term(elem: &mut HeckeElem, word: TreeWord, coeff: Float) {
            if coeff.clone().abs() < eps() { return; }
            add_entry(&mut elem.terms, word, coeff);
        }

        /// Smart reduction: only re-check terms produced by reductions.
        fn reduce_smart(&self, elem: &mut HeckeElem) {
            let mut pending: FxHashMap<TreeWord, Float> = std::mem::take(&mut elem.terms);
            let mut stable: FxHashMap<TreeWord, Float> = FxHashMap::default();
            let mut pass = 0u32;
            let cut = eps();

            loop {
                let mut next: FxHashMap<TreeWord, Float> = FxHashMap::default();
                let mut any_reduced = false;

                for (word, coeff) in pending.iter() {
                    if coeff.clone().abs() < cut { continue; }
                    if let Some((pos, rule)) = word.find_reduction() {
                        any_reduced = true;
                        match rule {
                            0 => {
                                let (w1, w2) = word.hecke_reduce(pos);
                                add_entry(&mut next, w1, Float::with_val(PREC, coeff * &self.ha));
                                add_entry(&mut next, w2, coeff.clone());
                            }
                            1 => { add_entry(&mut next, word.swap(pos), coeff.clone()); }
                            2 => { add_entry(&mut next, word.yb_replace(pos), coeff.clone()); }
                            _ => {}
                        }
                    } else {
                        add_entry(&mut stable, *word, coeff.clone());
                    }
                }

                if !any_reduced { break; }
                pass += 1;

                let mut merged: FxHashMap<TreeWord, Float> = FxHashMap::default();
                for (w, c) in next {
                    if c.clone().abs() < cut { continue; }
                    if let Some(existing) = stable.remove(&w) {
                        add_entry(&mut merged, w, Float::with_val(PREC, &c + &existing));
                    } else {
                        add_entry(&mut merged, w, c);
                    }
                }
                pending = merged;

                if pass % 100 == 0 && (stable.len() + pending.len()) > 10000 {
                    eprint!("\r      pass {}: {} stable + {} pending    ",
                        pass, stable.len(), pending.len());
                }
            }

            for (w, c) in pending {
                if c.clone().abs() > cut {
                    add_entry(&mut stable, w, c);
                }
            }
            stable.retain(|_, c| c.clone().abs() > cut);
            elem.terms = stable;

            if pass > 100 { eprintln!("      → {} passes", pass); }
        }

        fn multiply_reduce_bounded(
            &self,
            elem: &mut HeckeElem,
            gen: u8,
            c: &Float,
            d: &Float,
            accum: &mut PauliAcc,
            max_terms: usize,
        ) {
            let old: Vec<(TreeWord, Float)> = elem.terms.drain().collect();
            let cut = eps();
            let d_nz = d.clone().abs() > cut;
            let c_nz = c.clone().abs() > cut;
            for (w, coeff) in old {
                if d_nz {
                    add_entry(&mut elem.terms, w, Float::with_val(PREC, &coeff * d));
                }
                if c_nz {
                    let wg = w.push(gen);
                    add_entry(&mut elem.terms, wg, Float::with_val(PREC, &coeff * c));
                }
            }
            self.reduce_smart(elem);

            if elem.n_terms() > max_terms {
                let removed = self.apply_quotient_with_pauli(&mut elem.terms);
                accum.merge(&removed);
            }
        }

        fn apply_quotient_with_pauli(&self, terms: &mut FxHashMap<TreeWord, Float>) -> PauliAcc {
            let mut removed = PauliAcc::zero();
            let cut = eps();
            loop {
                let mut words: Vec<TreeWord> = terms.keys()
                    .filter(|w| w.len() >= 2 && terms[*w].clone().abs() > cut)
                    .cloned().collect();
                words.sort_unstable_by(|a, b| b.len().cmp(&a.len()));
                let mut found = false;
                for word in &words {
                    let prefix = word.drop_last();
                    if terms.get(&prefix).map_or(false, |c| c.clone().abs() > cut) {
                        let coeff = terms.remove(word).unwrap_or_else(fz);
                        removed.add(&coeff, word.len(), &self.q, &self.qi);
                        found = true; break;
                    }
                }
                if !found { break; }
            }
            loop {
                let adj: Vec<TreeWord> = terms.keys()
                    .filter(|w| w.len() == 2 && terms[*w].clone().abs() > cut && w.get(1) == w.get(0) + 1)
                    .cloned().collect();
                let mut found = false;
                for word in &adj {
                    let sigma_j = TreeWord::EMPTY.push(word.get(1));
                    if terms.get(&sigma_j).map_or(false, |c| c.clone().abs() > cut) {
                        let coeff = terms.remove(word).unwrap_or_else(fz);
                        removed.add(&coeff, 2, &self.q, &self.qi);
                        found = true; break;
                    }
                }
                if !found { break; }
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
                .map(|(pat, (count, weight))| (pat, count, weight))
                .collect();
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
            let zero_cut = Float::with_val(PREC, Float::parse("1e-40").unwrap());

            for k in 1..a {
                let max_terms = if a > quotient_after { 50_000 } else { usize::MAX };
                for i in 0..k {
                    let t_cross = Instant::now();
                    let n_before = elem.n_terms();
                    let (c, d) = self.crossing_coeffs(types[i], types[k]);
                    self.multiply_reduce_bounded(&mut elem, i as u8, &c, &d, &mut accum, max_terms);
                    let cross_ms = t_cross.elapsed().as_millis();
                    if cross_ms > 200 || elem.n_terms() > 10000 {
                        eprintln!("    crossing ({},{}) {}-{}: {} → {} terms, {}ms{}",
                            i, k, types[i] as char, types[k] as char,
                            n_before, elem.n_terms(), cross_ms,
                            if n_before > max_terms / 2 { " [stripped mid-crossing]" } else { "" });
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
        let q0_str = qou_constants::q0::decimal(&q0, 20);
        let engine = Engine::new(q0);
        let zero_cut = Float::with_val(PREC, Float::parse("1e-40").unwrap());

        if args.len() < 2 {
            eprintln!("Usage: v4 pauli Z N | pauli A_max");
            std::process::exit(1);
        }

        match args[1].as_str() {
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
                    let parity = match (z % 2, n % 2) {
                        (0, 0) => "even-even",
                        (1, 1) => "odd-odd",
                        _ => "mixed",
                    };

                    println!("════════════════════════════════════════════════════════");
                    println!("  Pauli witness for {}{}  (Z={}, N={}, A={})", a, sym, z, n, a);
                    println!("  Parity: {}{}{}",
                        parity,
                        if doubly_magic { " ★★ DOUBLY MAGIC" }
                        else if z_magic { " (Z magic)" }
                        else if n_magic { " (N magic)" }
                        else { "" },
                        if n + 1 >= z { "" } else { " ⚠ PROTON-HEAVY (N < Z−1)" });
                    println!("  v4: smart reduction (192-bit MPFR at q₀ = {})", q0_str);
                    println!("════════════════════════════════════════════════════════");
                    println!();

                    let t0 = Instant::now();
                    let use_q = if a <= 8 { 999 } else { 8 };
                    let (elem, accum) = engine.build_nucleus_pauli(z, n, use_q);

                    let kept = PauliAcc::from_elem(&elem, &engine.q, &engine.qi);
                    let tr_alt = Float::with_val(PREC, &kept.tr_alt + &accum.tr_alt);
                    let net = Float::with_val(PREC, &kept.net + &accum.net);
                    let f = if net.clone().abs() > zero_cut {
                        Float::with_val(PREC, &tr_alt / &net).abs()
                    } else { fz() };

                    let hist = elem.histogram();
                    let pal = is_palindromic(&hist);
                    let ms = t0.elapsed().as_millis();
                    let mb = elem.memory_bytes();

                    let mut total_acc = accum.clone();
                    total_acc.merge(&kept);
                    let sf = total_acc.shell_factor();
                    let pd = total_acc.palindromic_defect();

                    println!();
                    println!("════════════════════════════════════════════════════════");
                    println!("  RESULT: {}{}  (Z={}, N={}, A={})", a, sym, z, n, a);
                    println!("  NF terms:    {}", elem.n_terms());
                    println!("  Memory:      {}.{} MB", mb / 1_048_576, (mb % 1_048_576) * 10 / 1_048_576);
                    println!("  Time:        {}.{} s", ms / 1000, (ms % 1000) / 100);
                    println!("  Palindromic: {}", if pal { "YES" } else { "NO" });
                    println!("  tr_alt = {}", fstr(&tr_alt, 14));
                    println!("  net    = {}", fstr(&net, 14));
                    println!("  F_Pauli^({}) = {}", a, fstr(&f, 16));
                    println!("  Shell factor F_shell = {}", fstr(&sf, 10));
                    println!("  Palindromic defect δ = {}", fstr(&pd, 10));
                    println!("════════════════════════════════════════════════════════");

                    let lean_name = format!("{}{}_{}", sym.to_lowercase(), a, if z == n { "balanced" }
                        else if z < n { "neutron_rich" } else { "proton_rich" });
                    println!();
                    println!("-- LEAN WITNESS (computed by hecke-engine v4 at q₀ = {}, 192-bit MPFR)", q0_str);
                    println!("-- Ref: [manuscript] appendix-mass-binding-algorithms (F_Pauli / Markov-trace witnesses)");
                    println!("theorem F_Pauli_{} : F_Pauli_witness {} {} = {} := by native_decide",
                        lean_name, z, n, fstr(&f, 16));
                    println!("theorem palindromic_defect_{} : pal_defect_witness {} {} = {} := by native_decide",
                        lean_name, z, n, fstr(&pd, 16));
                } else {
                    let a_max: usize = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(8);
                    println!("F_PAULI TABLE (A ≤ {}, v4 smart reduction, 192-bit MPFR)", a_max);
                    for zz in 1..=a_max {
                        let n_min = if zz<=1 {1} else {zz.saturating_sub(1)};
                        for nn in n_min..=(zz+2) {
                            let a = zz+nn;
                            if a < 2 || a > a_max || nn+1 < zz { continue; }
                            let t0 = Instant::now();
                            let use_q = if a <= 8 { 999 } else { 8 };
                            let (elem, accum) = engine.build_nucleus_pauli(zz, nn, use_q);
                            let kept = PauliAcc::from_elem(&elem, &engine.q, &engine.qi);
                            let tr_alt = Float::with_val(PREC, &kept.tr_alt + &accum.tr_alt);
                            let net = Float::with_val(PREC, &kept.net + &accum.net);
                            let f = if net.clone().abs() > zero_cut {
                                Float::with_val(PREC, &tr_alt / &net).abs()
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
        eprintln!("archive/v4 requires the `mpfr` feature (rug + qou-constants/mpfr).");
        std::process::exit(1);
    }
}
