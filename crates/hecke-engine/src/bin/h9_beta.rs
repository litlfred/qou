//! H₉(q) Gröbner reduction of ³H β-decay at quark level.
//!
//! 9 strands: 3 quarks × 3 nucleons
//!   Proton  (nucleon 0): strands 0,1,2 = u,u,d → types [p,p,n]
//!   Neutron₁(nucleon 1): strands 3,4,5 = u,d,d → types [p,n,n]  ← converting
//!   Neutron₂(nucleon 2): strands 6,7,8 = u,d,d → types [p,n,n]
//!
//! Nuclear braid for ³H:
//!   β(³H) = B₃(0,1,2) · σ₂ · B₃(3,4,5) · σ₅ · B₃(6,7,8)
//!
//! where B₃ uses TYPE-DEPENDENT crossings:
//!   σ⁻¹ = σ − (q−q⁻¹) in the Iwahori--Hecke algebra,
//!   pp(uu) → σ, nn(dd) → σ⁻¹, pn(ud) → ½(σ+σ⁻¹).
//!
//! β-decay: convert neutron₁ → proton₂, so daughter ³He has:
//!   Proton  (nucleon 0): strands 0,1,2 = [p,p,n]
//!   Proton₂ (nucleon 1): strands 3,4,5 = [p,p,n]  ← was neutron
//!   Neutron₂(nucleon 2): strands 6,7,8 = [p,n,n]
//!
//! Energy scale: E₀ calibration from free neutron decay.
//!   Single nucleon (3 strands): NF(neutron) and NF(proton) via typed B₃.
//!   E₀ = Q_neutron / |Δnet_free|, then Q = |Δnet| × E₀ for all predictions.
//!   This is degree 1 in E₀ — one CODATA point suffices.
//!
//! The computation:
//!   0. Calibrate: E₀ from free neutron NF (3 strands, typed B₃)
//!   1. Build NF(β(³H)) and NF(β(³He)) in H₉(q) (9 strands, typed B₃ + Hopf)
//!   2. Compare: Q = |NF(parent) − NF(daughter)| × E₀
//!   3. Also: insert T₃,₅ = (σ₃σ₄)⁵ weak vertex and reduce

#![allow(dead_code)]
#[cfg(feature = "mpfr")]
mod imp {
    use hecke_engine::kg::dec;
    use num_rational::BigRational;
    use qou_constants::codata;
    use rug::ops::Pow;
    use rug::Float;
    use rustc_hash::FxHashMap;
    use std::cmp::Ordering;
    use std::collections::BinaryHeap;
    use std::time::Instant;

    const PREC: u32 = 192;
    type Word = Vec<u8>;

    fn fi(v: i64) -> Float {
        Float::with_val(PREC, v)
    }

    fn fparse(s: &str) -> Float {
        Float::with_val(PREC, Float::parse(s).expect("valid decimal string"))
    }

    fn fpow10(exp: i32) -> Float {
        Float::with_val(PREC, fi(10).pow(exp))
    }

    fn fpowi(base: &Float, k: i32) -> Float {
        Float::with_val(PREC, base.pow(k))
    }

    fn fstr(v: &Float, digits: usize) -> String {
        v.to_string_radix(10, Some(digits))
    }

    fn rational_to_mpfr(r: &BigRational) -> Float {
        let num = fparse(&r.numer().to_string());
        let den = fparse(&r.denom().to_string());
        Float::with_val(PREC, num / den)
    }

    // ════════════════════════════════════════════════════════════════
    // Hecke element with priority-queue reduction
    // ════════════════════════════════════════════════════════════════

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
            h.reduced.insert(vec![], fi(1));
            h
        }
        fn n_terms(&self) -> usize {
            self.reduced.len()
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

    struct HeckeEngine {
        ha: Float,
        neg_ha: Float,
        neg_half_ha: Float,
        _s: Float,
        z: Float,
        q: Float,
        qi: Float,
        eps: Float,
    }

    impl HeckeEngine {
        fn new(q: Float) -> Self {
            let qi = Float::with_val(PREC, fi(1) / &q);
            let ha = Float::with_val(PREC, &q - &qi);
            let neg_ha = Float::with_val(PREC, -&ha);
            let neg_half_ha: Float = Float::with_val(PREC, -&ha) / 2;
            let _s = Float::with_val(PREC, q.clone().sqrt() - qi.clone().sqrt());
            let q2 = Float::with_val(PREC, &q * &q);
            let q3 = Float::with_val(PREC, &q2 * &q);
            let q2_p1 = Float::with_val(PREC, &q2 + 1);
            // z: trace convention D (SU(2)/Temperley-Lieb), z = q^3/(q^2+1).
            let z = Float::with_val(PREC, &q3 / &q2_p1);
            Self {
                ha,
                neg_ha,
                neg_half_ha,
                _s,
                z,
                q,
                qi,
                eps: fpow10(-40),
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

        fn add_term(&self, elem: &mut HeckeElement, word: Word, coeff: Float) {
            if coeff.clone().abs() < self.eps {
                return;
            }
            let len = word.len();
            let needs_check = if len >= 2 {
                let a = word[len - 2];
                let b = word[len - 1];
                a == b
                    || (a as i16 - b as i16) >= 2
                    || (len >= 3 && {
                        let c = word[len - 3];
                        c == b && (c as i16 - a as i16).abs() == 1 && a < c
                    })
            } else {
                false
            };
            if needs_check || Self::find_reduction(&word).is_some() {
                elem.unreduced.push(PriWord(word, coeff));
            } else {
                elem.reduced
                    .entry(word)
                    .and_modify(|e| *e += &coeff)
                    .or_insert(coeff);
            }
        }

        fn drain_unreduced(&self, elem: &mut HeckeElement) {
            while !elem.unreduced.is_empty() {
                let mut batch: FxHashMap<Word, Float> = FxHashMap::default();
                while let Some(PriWord(w, c)) = elem.unreduced.pop() {
                    batch
                        .entry(w)
                        .and_modify(|e| *e += &c)
                        .or_insert(c);
                }
                for (word, coeff) in batch {
                    if coeff.clone().abs() < self.eps {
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
                        elem.reduced
                            .entry(word)
                            .and_modify(|e| *e += &coeff)
                            .or_insert(coeff);
                    }
                }
            }
            elem.reduced.retain(|_, c| c.clone().abs() > self.eps);
        }

        fn multiply_and_reduce(&self, elem: &mut HeckeElement, gen: u8, c: &Float, d: &Float) {
            let old: Vec<(Word, Float)> = elem.reduced.drain().collect();
            let d_nz = d.clone().abs() > self.eps;
            let c_nz = c.clone().abs() > self.eps;
            for (w, coeff) in old {
                if d_nz {
                    let cd = Float::with_val(PREC, &coeff * d);
                    elem.reduced
                        .entry(w.clone())
                        .and_modify(|e| *e += &cd)
                        .or_insert(cd);
                }
                if c_nz {
                    let mut wg = w;
                    wg.push(gen);
                    let cc = Float::with_val(PREC, &coeff * c);
                    self.add_term(elem, wg, cc);
                }
            }
            self.drain_unreduced(elem);
        }

        fn crossing_coeffs(&self, ti: u8, tj: u8) -> (Float, Float) {
            match (ti, tj) {
                (b'p', b'p') => (fi(1), fi(0)),
                (b'n', b'n') => (fi(1), self.neg_ha.clone()),
                _ => (fi(1), self.neg_half_ha.clone()),
            }
        }

        fn multiply_by_gen(&self, elem: &mut HeckeElement, gen: u8) {
            self.multiply_and_reduce(elem, gen, &fi(1), &fi(0));
        }

        fn multiply_by_gen_inv(&self, elem: &mut HeckeElement, gen: u8) {
            self.multiply_and_reduce(elem, gen, &fi(1), &self.neg_ha);
        }

        fn multiply_typed(
            &self,
            elem: &mut HeckeElement,
            gen: u8,
            type_left: u8,
            type_right: u8,
        ) {
            let (c, d) = self.crossing_coeffs(type_left, type_right);
            self.multiply_and_reduce(elem, gen, &c, &d);
        }

        fn borromean_braid_typed(&self, elem: &mut HeckeElement, a: u8, quark_types: &[u8; 3]) {
            let b = a + 1;
            let (c_a, d_a) = self.crossing_coeffs(quark_types[0], quark_types[1]);
            let (c_b, d_b) = self.crossing_coeffs(quark_types[1], quark_types[2]);
            for _ in 0..3 {
                self.multiply_and_reduce(elem, a, &c_a, &d_a);
                self.multiply_and_reduce(elem, b, &c_b, &d_b);
            }
        }

        fn build_nuclear_braid_typed(&self, nucleon_types: &[u8; 3]) -> HeckeElement {
            let mut elem = HeckeElement::identity();

            let quark_types: Vec<u8> = nucleon_types
                .iter()
                .flat_map(|&nt| {
                    if nt == b'p' {
                        vec![b'p', b'p', b'n']
                    } else {
                        vec![b'p', b'n', b'n']
                    }
                })
                .collect();

            let qt0 = [quark_types[0], quark_types[1], quark_types[2]];
            self.borromean_braid_typed(&mut elem, 0, &qt0);
            eprintln!(
                "  After B₃(0,1) [{},{}]: {} terms",
                qt0[0] as char,
                qt0[1] as char,
                elem.n_terms()
            );

            self.multiply_typed(&mut elem, 2, quark_types[2], quark_types[3]);
            eprintln!(
                "  After Hopf σ₂ ({}-{}): {} terms",
                quark_types[2] as char,
                quark_types[3] as char,
                elem.n_terms()
            );

            let qt1 = [quark_types[3], quark_types[4], quark_types[5]];
            self.borromean_braid_typed(&mut elem, 3, &qt1);
            eprintln!(
                "  After B₃(3,4) [{},{}]: {} terms",
                qt1[0] as char,
                qt1[1] as char,
                elem.n_terms()
            );

            self.multiply_typed(&mut elem, 5, quark_types[5], quark_types[6]);
            eprintln!(
                "  After Hopf σ₅ ({}-{}): {} terms",
                quark_types[5] as char,
                quark_types[6] as char,
                elem.n_terms()
            );

            let qt2 = [quark_types[6], quark_types[7], quark_types[8]];
            self.borromean_braid_typed(&mut elem, 6, &qt2);
            eprintln!(
                "  After B₃(6,7) [{},{}]: {} terms",
                qt2[0] as char,
                qt2[1] as char,
                elem.n_terms()
            );

            elem
        }

        fn insert_torus_knot(&self, elem: &mut HeckeElement, a: u8, n: usize) {
            let b = a + 1;
            for _ in 0..n {
                self.multiply_by_gen(elem, a);
                self.multiply_by_gen(elem, b);
            }
        }

        #[allow(dead_code)]
        fn borromean_braid_untyped(&self, elem: &mut HeckeElement, a: u8) {
            let b = a + 1;
            for _ in 0..3 {
                self.multiply_by_gen(elem, a);
                self.multiply_by_gen_inv(elem, b);
            }
        }

        fn pauli_traces(&self, elem: &HeckeElement) -> (Float, Float, Float) {
            let mut tr_alt = fi(0);
            let mut tr_sym = fi(0);
            let mut net = fi(0);
            let neg_qi = Float::with_val(PREC, -&self.qi);
            for (w, c) in &elem.reduced {
                let l = w.len() as i32;
                tr_alt += Float::with_val(PREC, c * fpowi(&neg_qi, l));
                tr_sym += Float::with_val(PREC, c * fpowi(&self.q, l));
                net += c;
            }
            (tr_alt, tr_sym, net)
        }

        fn generator_volumes_typed(&self, types: &[u8]) -> Vec<Float> {
            let a = types.len();
            (0..a - 1)
                .map(|i| {
                    let mut m00 = fi(1);
                    let mut m01 = fi(0);
                    let mut m10 = fi(0);
                    let mut m11 = fi(1);
                    for j in (i + 1)..a {
                        let (c, d) = self.crossing_coeffs(types[i], types[j]);
                        let t00 = Float::with_val(PREC, &c * &self.ha) + &d;
                        let t01 = c.clone();
                        let t10 = c;
                        let t11 = d;
                        let n00 = Float::with_val(PREC, &m00 * &t00) + Float::with_val(PREC, &m01 * &t10);
                        let n01 = Float::with_val(PREC, &m00 * &t01) + Float::with_val(PREC, &m01 * &t11);
                        let n10 = Float::with_val(PREC, &m10 * &t00) + Float::with_val(PREC, &m11 * &t10);
                        let n11 = Float::with_val(PREC, &m10 * &t01) + Float::with_val(PREC, &m11 * &t11);
                        m00 = n00;
                        m01 = n01;
                        m10 = n10;
                        m11 = n11;
                    }
                    Float::with_val(PREC, &self.z * &m00) + &m10
                })
                .collect()
        }
    }

    fn word_label(w: &[u8]) -> String {
        if w.is_empty() {
            return "𝟙 (identity/ν)".to_string();
        }
        let gens: Vec<String> = w.iter().map(|&g| format!("σ{}", g)).collect();
        gens.join("·")
    }

    fn print_nf_sorted(label: &str, terms: &FxHashMap<Word, Float>) {
        println!("{} ({} terms):", label, terms.len());
        let mut sorted: Vec<(&Word, &Float)> = terms.iter().collect();
        sorted.sort_by(|a, b| a.0.len().cmp(&b.0.len()).then_with(|| a.0.cmp(b.0)));
        for &(w, c) in &sorted {
            let sign = if *c > 0 { "+" } else { "−" };
            println!("  {} {} · {}", sign, fstr(&c.clone().abs(), 12), word_label(w));
        }
    }

    pub fn run() {
        let q = qou_constants::q0::proton(PREC);
        let engine = HeckeEngine::new(q.clone());

        let q_neutron_mev = rational_to_mpfr(
            &(dec(codata::M_N_MEV.value) - dec(codata::M_P_MEV.value) - dec(codata::M_E_MEV.value)),
        );
        let q_tritium_exp_mev = fparse("0.01861");
        let nz_floor = fpow10(-30);
        let diff_floor = fpow10(-12);

        println!("╔══════════════════════════════════════════════════════════════╗");
        println!("║  H₉(q) BORROMEAN β-DECAY OF ³H AT QUARK LEVEL (192-bit MPFR) ║");
        println!("╚══════════════════════════════════════════════════════════════╝");
        println!();
        println!("  q₀ = {}", fstr(&q, 16));
        println!("  HA = q − q⁻¹ = {}", fstr(&engine.ha, 16));
        println!("  z  = q³/(q² + 1) = {}", fstr(&engine.z, 16));
        println!("  9 strands = 3 nucleons × 3 quarks");
        println!();

        println!("═══ FREE NEUTRON CALIBRATION ═══");
        println!("  Single nucleon: 3 strands, B₃ = (T_σ₀ · T_σ₁)³");
        println!("  Q(n → p e⁻ ν̄) = {} MeV  (CODATA 2022)", fstr(&q_neutron_mev, 10));
        println!();

        let mut nf_free_n = HeckeElement::identity();
        engine.borromean_braid_typed(&mut nf_free_n, 0, &[b'p', b'n', b'n']);
        let (_, _, net_free_n) = engine.pauli_traces(&nf_free_n);

        let mut nf_free_p = HeckeElement::identity();
        engine.borromean_braid_typed(&mut nf_free_p, 0, &[b'p', b'p', b'n']);
        let (_, _, net_free_p) = engine.pauli_traces(&nf_free_p);

        let delta_net_free = Float::with_val(PREC, &net_free_n - &net_free_p);
        let e0 = Float::with_val(PREC, &q_neutron_mev / delta_net_free.clone().abs());

        println!("  NF(neutron): {} terms, net = {}", nf_free_n.n_terms(), fstr(&net_free_n, 14));
        println!("  NF(proton):  {} terms, net = {}", nf_free_p.n_terms(), fstr(&net_free_p, 14));
        println!("  Δnet(free)  = {}", fstr(&delta_net_free, 14));
        println!("  E₀ = Q_neutron / |Δnet| = {} MeV", fstr(&e0, 12));
        println!();

        println!("═══ PARENT ³H: [p,n,n] = proton + neutron + neutron ═══");
        let t0 = Instant::now();
        let nf_parent = engine.build_nuclear_braid_typed(&[b'p', b'n', b'n']);
        let ms_par = t0.elapsed().as_millis();

        let (tr_alt_p, tr_sym_p, net_p) = engine.pauli_traces(&nf_parent);
        let hist_p = nf_parent.histogram();

        println!();
        println!("  NF(³H parent): {} terms, {}ms", nf_parent.n_terms(), ms_par);
        println!("  Histogram: {:?}", hist_p);
        println!("  net = {}", fstr(&net_p, 14));
        println!("  tr_alt = {}", fstr(&tr_alt_p, 14));
        println!("  tr_sym = {}", fstr(&tr_sym_p, 14));
        println!();
        print_nf_sorted("  NF(³H parent)", &nf_parent.reduced);

        println!();
        println!("═══ DAUGHTER ³He: [p,p,n] = proton + proton + neutron ═══");
        let t0 = Instant::now();
        let nf_daughter = engine.build_nuclear_braid_typed(&[b'p', b'p', b'n']);
        let ms_dau = t0.elapsed().as_millis();

        let (tr_alt_d, tr_sym_d, net_d) = engine.pauli_traces(&nf_daughter);
        let hist_d = nf_daughter.histogram();

        println!();
        println!("  NF(³He daughter): {} terms, {}ms", nf_daughter.n_terms(), ms_dau);
        println!("  Histogram: {:?}", hist_d);
        println!("  net = {}", fstr(&net_d, 14));
        println!("  tr_alt = {}", fstr(&tr_alt_d, 14));
        println!("  tr_sym = {}", fstr(&tr_sym_d, 14));
        println!();
        print_nf_sorted("  NF(³He daughter)", &nf_daughter.reduced);

        println!();
        println!("═══ Q-VALUE ANALYSIS ═══");
        println!();

        let delta_net = Float::with_val(PREC, &net_p - &net_d);
        let delta_tr_alt = Float::with_val(PREC, &tr_alt_p - &tr_alt_d);
        let ln_q = q.clone().ln();

        println!("  Δnet       = net(par) − net(dau) = {}", fstr(&delta_net, 14));
        println!("  Δtr_alt    = tr_alt(par) − tr_alt(dau) = {}", fstr(&delta_tr_alt, 14));
        println!("  |Δnet|     = {}", fstr(&delta_net.clone().abs(), 14));
        println!("  |Δtr_alt|  = {}", fstr(&delta_tr_alt.clone().abs(), 14));
        println!();

        let q_e0 = Float::with_val(PREC, delta_net.clone().abs() * &e0);
        let q_alt_e0 = Float::with_val(PREC, delta_tr_alt.clone().abs() * &e0);
        let dq = Float::with_val(PREC, &q_e0 - &q_tritium_exp_mev);
        let err_pct: Float = Float::with_val(PREC, &dq / &q_tritium_exp_mev) * 100;
        println!("  E₀ (from free neutron)        = {} MeV", fstr(&e0, 12));
        println!("  Q(E₀)     = |Δnet| × E₀      = {} MeV", fstr(&q_e0, 12));
        println!("  Q(tr_alt) = |Δtr_alt| × E₀   = {} MeV", fstr(&q_alt_e0, 12));
        println!("  Q_exp(³H) = 0.01861 MeV");
        println!("  err(E₀)   = {}%", fstr(&err_pct, 6));
        println!();

        println!("═══ TRANSFER-MATRIX COMPARISON (flat L1, no confinement) ═══");
        println!();

        let types_par_flat: Vec<u8> = vec![b'p', b'p', b'n', b'p', b'n', b'n', b'p', b'n', b'n'];
        let types_dau_flat: Vec<u8> = vec![b'p', b'p', b'n', b'p', b'p', b'n', b'p', b'n', b'n'];
        let vp = engine.generator_volumes_typed(&types_par_flat);
        let vd = engine.generator_volumes_typed(&types_dau_flat);

        println!("  Generator volumes (parent → daughter → ratio):");
        let mut log_q_sum = fi(0);
        for i in 0..8 {
            let ratio_opt = if vp[i].clone().abs() > nz_floor && vd[i].clone().abs() > nz_floor {
                Some(Float::with_val(PREC, &vd[i] / &vp[i]))
            } else {
                None
            };
            let lr = match &ratio_opt {
                Some(r) if *r > 0 => Float::with_val(PREC, r.clone().ln() / &ln_q),
                _ => fi(0),
            };
            log_q_sum += &lr;
            println!(
                "    V̂_{}: par={} dau={} ratio={} log_q={}",
                i,
                fstr(&vp[i], 10),
                fstr(&vd[i], 10),
                ratio_opt.as_ref().map(|r| fstr(r, 10)).unwrap_or_else(|| "NaN".to_string()),
                fstr(&lr, 8)
            );
        }
        let q_flat_l1 = Float::with_val(PREC, log_q_sum.clone().abs() * &e0);
        println!();
        println!("  Σ log_q = {}", fstr(&log_q_sum, 10));
        println!("  Q(flat L1, E₀) = |Σ log_q| × E₀ = {} MeV", fstr(&q_flat_l1, 10));

        println!();
        println!("═══ WORD-BY-WORD COMPARISON (parent vs daughter) ═══");
        println!();

        let all_words: std::collections::BTreeSet<Word> = nf_parent
            .reduced
            .keys()
            .chain(nf_daughter.reduced.keys())
            .cloned()
            .collect();

        let zero = fi(0);
        let mut n_changed = 0;
        let mut delta_sum = fi(0);
        for w in &all_words {
            let cp = nf_parent.reduced.get(w).unwrap_or(&zero);
            let cd = nf_daughter.reduced.get(w).unwrap_or(&zero);
            let delta = Float::with_val(PREC, cp - cd);
            if delta.clone().abs() > diff_floor {
                n_changed += 1;
                delta_sum += &delta;
                let sign = if delta > 0 { "+" } else { "−" };
                println!(
                    "  {} {} · {}  (par={}, dau={})",
                    sign,
                    fstr(&delta.clone().abs(), 12),
                    word_label(w),
                    fstr(cp, 12),
                    fstr(cd, 12)
                );
            }
        }
        println!();
        println!("  {} words differ, Σ(delta) = {}", n_changed, fstr(&delta_sum, 14));

        println!();
        println!("═══ T₃,₅ WEAK VERTEX INSERTION ═══");
        println!("  T₃,₅ = (σ₃σ₄)⁵ at converting nucleon (strands 3,4,5)");
        println!();

        let t0 = Instant::now();
        let mut nf_parent_t35 = engine.build_nuclear_braid_typed(&[b'p', b'n', b'n']);
        engine.insert_torus_knot(&mut nf_parent_t35, 3, 5);
        let ms_t35 = t0.elapsed().as_millis();

        let (tr_alt_pt, _, net_pt) = engine.pauli_traces(&nf_parent_t35);

        println!("  NF(³H × T₃,₅): {} terms, {}ms", nf_parent_t35.n_terms(), ms_t35);
        println!("  net = {}", fstr(&net_pt, 14));
        println!("  tr_alt = {}", fstr(&tr_alt_pt, 14));
        println!();

        let form_factor_net = if net_d.clone().abs() > nz_floor {
            Some(Float::with_val(PREC, &net_pt / &net_d))
        } else {
            None
        };
        let form_factor_alt = if tr_alt_d.clone().abs() > nz_floor {
            Some(Float::with_val(PREC, &tr_alt_pt / &tr_alt_d))
        } else {
            None
        };
        println!(
            "  Form factor (net): net(par×T₃,₅) / net(dau) = {}",
            form_factor_net.as_ref().map(|v| fstr(v, 14)).unwrap_or_else(|| "NaN".to_string())
        );
        println!(
            "  Form factor (alt): tr_alt(par×T₃,₅) / tr_alt(dau) = {}",
            form_factor_alt.as_ref().map(|v| fstr(v, 14)).unwrap_or_else(|| "NaN".to_string())
        );
        println!();

        let delta_t35 = Float::with_val(PREC, &net_pt - &net_d);
        let q_t35 = Float::with_val(PREC, delta_t35.clone().abs() * &e0);
        println!("  Δnet(T₃,₅) = net(par×T₃,₅) − net(dau) = {}", fstr(&delta_t35, 14));
        println!("  Q(T₃,₅) = |Δnet(T₃,₅)| × E₀ = {} MeV", fstr(&q_t35, 12));

        println!();
        println!("╔══════════════════════════════════════════════════════════════╗");
        println!("║  SUMMARY                                                    ║");
        println!("╚══════════════════════════════════════════════════════════════╝");
        println!();
        println!("  Q_exp(³H → ³He) = 0.01861 MeV");
        println!("  E₀ (free neutron) = {} MeV", fstr(&e0, 10));
        println!("  Q(Borromean, E₀) = {} MeV  (err {}%)", fstr(&q_e0, 10), fstr(&err_pct, 6));
        println!("  Q(flat L1, E₀)   = {} MeV  (for comparison)", fstr(&q_flat_l1, 10));
        println!("  Q(T₃,₅, E₀)     = {} MeV", fstr(&q_t35, 10));

        let out = serde_json::json!({
            "computation": "h9_beta_borromean",
            "precision_bits": PREC,
            "q0": fstr(&q, 20),
            "HA": fstr(&engine.ha, 20),
            "parent": {
                "nucleons": "p,n,n",
                "nf_terms": nf_parent.n_terms(),
                "net": fstr(&net_p, 20),
                "tr_alt": fstr(&tr_alt_p, 20),
            },
            "daughter": {
                "nucleons": "p,p,n",
                "nf_terms": nf_daughter.n_terms(),
                "net": fstr(&net_d, 20),
                "tr_alt": fstr(&tr_alt_d, 20),
            },
            "delta_net": fstr(&delta_net, 20),
            "E0_MeV": fstr(&e0, 20),
            "Q_borromean_E0_MeV": fstr(&q_e0, 20),
            "Q_flat_L1_E0_MeV": fstr(&q_flat_l1, 20),
            "Q_T35_E0_MeV": fstr(&q_t35, 20),
            "Q_exp_MeV": "0.01861",
            "free_neutron": {
                "net_neutron": fstr(&net_free_n, 20),
                "net_proton": fstr(&net_free_p, 20),
                "delta_net": fstr(&delta_net_free, 20),
                "Q_observed_MeV": fstr(&q_neutron_mev, 20),
            },
        });
        println!("\n{}", serde_json::to_string_pretty(&out).unwrap());
    }
}

#[cfg(feature = "mpfr")]
fn main() {
    imp::run();
}

#[cfg(not(feature = "mpfr"))]
fn main() {
    eprintln!("h9_beta requires the `mpfr` feature");
    std::process::exit(2);
}
