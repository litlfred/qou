//! The particles, nuclei, atoms and molecules of the paper, as data.
//!
//! Every entry names the content block that defines it (`label`), the Lean declaration that
//! block points at (`lean_ref`, copied from the block's `lean.ref`, never typed), and the Lean
//! declarations that fix its data (`lean_data`). The data is structural only: a braid word, an
//! exact charge, a strand weight, quark content, a nuclide `(Z, N)`. The catalogue is generated
//! from [`catalogue.json`](https://github.com/litlfred/qou/blob/main/crates/qou-particles/catalogue.json)
//! by `scripts/gen-particle-catalogue.py`, which checks every copied name.
//!
//! ## Measured values
//!
//! No measured number is part of a definition. [`Particle::comparison`] lists data-refs
//! (`qou.library.<entry>.<slug>`) to measured values, and [`Particle::codata_comparison`] and
//! [`Nuclide::ame2020`] read them from `qou-constants`. They carry
//! [`qou_constants::Role`]: comparison data, never an input to a derivation or a proof.
//!
//! ## Example
//!
//! ```
//! use qou_particles::{particle, Nuclide};
//! let e = particle("electron").unwrap();
//! assert_eq!(e.word.unwrap().writhe(), 3);
//! assert_eq!(e.word.unwrap().components(), 2); // the Hopf link
//! let he4 = Nuclide { z: 2, n: 2 };
//! assert_eq!(he4.a(), 4);
//! assert!(he4.is_isotope_of(&Nuclide { z: 2, n: 1 }));
//! ```

mod generated;

pub use generated::*;
use qou_constants::{ame2020_by_zn, codata_lookup, CodataEdition, CodataValue};

/// What kind of object a definition is.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Kind {
    /// A lepton (electron, muon, tau, neutrino and their antiparticles).
    Lepton,
    /// A quark.
    Quark,
    /// A gauge boson (photon, gluon, W, Z).
    GaugeBoson,
    /// The Higgs boson.
    ScalarBoson,
    /// A quark–antiquark pair on the Hopf word.
    Meson,
    /// Three quarks on the Borromean braid.
    Baryon,
    /// A hadron class.
    Hadron,
    /// A nucleus of `Z` protons and `N` neutrons.
    Nucleus,
    /// An atom class.
    Atom,
    /// A molecule.
    Molecule,
    /// An operation on particles (the antiparticle map).
    Operation,
}

/// An exact rational charge `num / den`, in units of the elementary charge.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Charge {
    /// Numerator.
    pub num: i32,
    /// Denominator, positive.
    pub den: u32,
}

/// A braid word on `strands` strands. Letter `i > 0` is `σ_{i-1}`, letter `i < 0` is
/// `σ_{|i|-1}⁻¹` (the Lean `BraidCrossing` with `gen = |i| - 1`, `positive = i > 0`).
///
/// lean-ref: qou:QOU.BraidKnot.BraidWord
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct BraidWord {
    /// Number of strands `n` of `B_n`.
    pub strands: u8,
    /// The letters.
    pub letters: &'static [i8],
}

impl BraidWord {
    /// The writhe: positive letters minus negative letters.
    pub fn writhe(&self) -> i64 {
        writhe(self.letters)
    }
    /// The permutation of the strands the word induces (`perm[i]` is where strand `i` ends).
    pub fn closure_perm(&self) -> Vec<usize> {
        closure_perm(self.strands as usize, self.letters)
    }
    /// The number of components of the closure: the cycles of [`Self::closure_perm`].
    pub fn components(&self) -> usize {
        components(self.strands as usize, self.letters)
    }
    /// The mirror word: every crossing reversed (parity; the word part of the antiparticle map).
    pub fn mirror(&self) -> Vec<i8> {
        self.letters.iter().map(|&l| -l).collect()
    }
}

/// The writhe of a word given by its letters.
pub fn writhe(letters: &[i8]) -> i64 {
    letters.iter().map(|&l| if l > 0 { 1 } else { -1 }).sum()
}

/// The strand permutation of a word on `strands` strands.
///
/// lean-ref: qou:QOU.Knot.BraidClosure.closurePerm
pub fn closure_perm(strands: usize, letters: &[i8]) -> Vec<usize> {
    let mut at: Vec<usize> = (0..strands).collect(); // at[position] = starting strand
    for &l in letters {
        let g = (l.unsigned_abs() - 1) as usize;
        assert!(g + 1 < strands, "letter {l} needs more than {strands} strands");
        at.swap(g, g + 1);
    }
    let mut perm = vec![0; strands];
    for (pos, &start) in at.iter().enumerate() {
        perm[start] = pos;
    }
    perm
}

/// The number of components of the closure of a word.
pub fn components(strands: usize, letters: &[i8]) -> usize {
    let perm = closure_perm(strands, letters);
    let mut seen = vec![false; strands];
    let mut cycles = 0;
    for s in 0..strands {
        if !seen[s] {
            cycles += 1;
            let mut t = s;
            while !seen[t] {
                seen[t] = true;
                t = perm[t];
            }
        }
    }
    cycles
}

/// The Borromean braid word `σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃`, the strands of a baryon.
///
/// lean-ref: qou:QOU.BraidKnot.borromeanBraidWord3
pub const BORROMEAN: BraidWord = BraidWord { strands: 3, letters: &[1, -2, 1, -2, 1, -2] };

/// A nuclide: `Z` protons and `N` neutrons.
///
/// lean-ref: qou:QOU.StandardModel.Particles.Nucleus
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct Nuclide {
    /// Proton number.
    pub z: u32,
    /// Neutron number.
    pub n: u32,
}

impl Nuclide {
    /// The mass number `A = Z + N`.
    ///
    /// lean-ref: qou:QOU.StandardModel.Particles.Nucleus.A
    pub fn a(&self) -> u32 {
        self.z + self.n
    }
    /// The total strand weight `2T₃ = Z − N`.
    ///
    /// lean-ref: qou:QOU.StandardModel.Particles.Nucleus.weight_eq
    pub fn weight(&self) -> i64 {
        self.z as i64 - self.n as i64
    }
    /// Same `Z` (the `(Z, N)` reading; `def:isotope-knot` adds a condition on the proton block).
    pub fn is_isotope_of(&self, other: &Nuclide) -> bool {
        self.z == other.z
    }
    /// Same `A`.
    pub fn is_isobar_of(&self, other: &Nuclide) -> bool {
        self.a() == other.a()
    }
    /// Same `N`.
    pub fn is_isotone_of(&self, other: &Nuclide) -> bool {
        self.n == other.n
    }
    /// The free nucleus word: one Borromean block on strands `3k, 3k+1, 3k+2` per nucleon, no
    /// bond letters. A word on `3A` strands.
    ///
    /// lean-ref: qou:QOU.StandardModel.Particles.Nucleus.freeWord
    pub fn free_word(&self) -> Vec<i8> {
        (0..self.a())
            .flat_map(|k| {
                BORROMEAN.letters.iter().map(move |&l| {
                    let shifted = l.unsigned_abs() as u32 + 3 * k;
                    let s = i8::try_from(shifted).expect("nucleus too large for an i8 letter");
                    if l > 0 { s } else { -s }
                })
            })
            .collect()
    }
    /// The element symbol of `Z` (`"n"` for `Z = 0`).
    pub fn symbol(&self) -> &'static str {
        ELEMENT_SYMBOLS.get(self.z as usize).copied().unwrap_or("?")
    }
    /// `"<A><symbol>"`, e.g. `"4He"`; the bare neutron is `"1n"`.
    pub fn name(&self) -> String {
        format!("{}{}", self.a(), self.symbol())
    }
    /// The AME / library slug, e.g. `"he-4"`.
    pub fn slug(&self) -> String {
        format!("{}-{}", self.symbol().to_lowercase(), self.a())
    }
    /// `"${}^{4}\mathrm{He}$"`.
    pub fn latex(&self) -> String {
        format!("${{}}^{{{}}}\\mathrm{{{}}}$", self.a(), self.symbol())
    }
    /// Read a nuclide name: `"4He"`, `"He4"`, `"he-4"`, `"^4He"`, `"p"`, `"n"`, `"D"`, `"T"`,
    /// `"deuteron"`, `"triton"`, `"helion"`, `"alpha"`.
    pub fn parse(text: &str) -> Option<Nuclide> {
        let t = text.trim().trim_start_matches('^');
        let alias = match t {
            "p" | "proton" => Some((1, 0)),
            "n" | "neutron" | "1n" | "n-1" => Some((0, 1)),
            "d" | "D" | "deuteron" => Some((1, 1)),
            "t" | "T" | "triton" => Some((1, 2)),
            "h" | "helion" => Some((2, 1)),
            "alpha" | "α" | "alpha-particle" => Some((2, 2)),
            _ => None,
        };
        if let Some((z, n)) = alias {
            return Some(Nuclide { z, n });
        }
        let digits_first = t.chars().next()?.is_ascii_digit();
        let (a_s, sym): (String, String) = if digits_first {
            let a: String = t.chars().take_while(|c| c.is_ascii_digit()).collect();
            (a.clone(), t[a.len()..].to_string())
        } else {
            let sym: String = t.chars().take_while(|c| c.is_ascii_alphabetic()).collect();
            (t[sym.len()..].trim_start_matches('-').to_string(), sym)
        };
        if sym.is_empty() || sym.len() > 2 || a_s.is_empty() || !a_s.chars().all(|c| c.is_ascii_digit()) {
            return None;
        }
        let z = element_z(&sym)?;
        let a: u32 = a_s.parse().ok()?;
        (a >= z).then(|| Nuclide { z, n: a - z })
    }
    /// The AME2020 row for this nuclide: comparison data only.
    pub fn ame2020(&self) -> Option<&'static qou_constants::Nuclide> {
        ame2020_by_zn(u16::try_from(self.z).ok()?, u16::try_from(self.n).ok()?)
    }
}

/// `Z` of an element symbol (`"He"` -> 2), exact case first, then case-insensitive.
pub fn element_z(symbol: &str) -> Option<u32> {
    let pos = ELEMENT_SYMBOLS.iter().skip(1).position(|s| *s == symbol).or_else(|| {
        ELEMENT_SYMBOLS.iter().skip(1).position(|s| s.eq_ignore_ascii_case(symbol))
    })?;
    Some(pos as u32 + 1)
}

/// The light nuclei `2H, 3H, 3He, 4He`.
pub fn light_nuclei() -> Vec<Nuclide> {
    LIGHT_NUCLEI.iter().map(|s| Nuclide::parse(s).expect("catalogue name")).collect()
}

/// One particle of the paper.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Particle {
    /// Catalogue id, e.g. `"electron"`.
    pub id: &'static str,
    /// The content block that defines it, e.g. `"def:electron-knot"`.
    pub label: &'static str,
    /// Its symbol.
    pub symbol: &'static str,
    /// What kind of object it is.
    pub kind: Kind,
    /// The block's Lean ref (`<package>:<declaration>`).
    pub lean_ref: &'static str,
    /// The Lean declarations that fix the data below.
    pub lean_data: &'static [&'static str],
    /// Its braid word, when Lean fixes one.
    pub word: Option<BraidWord>,
    /// The algebra element, when it is not a single word (photon, gluon).
    pub element: Option<&'static str>,
    /// Its charge, when Lean fixes it.
    pub charge: Option<Charge>,
    /// Strand weight `2T₃`.
    pub isospin_weight: Option<i8>,
    /// Generation `0, 1, 2`.
    pub generation: Option<u8>,
    /// Catalogue id of its antiparticle, when catalogued.
    pub antiparticle: Option<&'static str>,
    /// Constituent ids; `"anti:<id>"` is the antiparticle of `<id>`.
    pub content: &'static [&'static str],
    /// `(Z, N)` for a nucleus.
    pub nuclide: Option<Nuclide>,
    /// Data-refs (`qou.library.<entry>.<slug>`) of measured values: comparison only.
    pub comparison: &'static [&'static str],
}

impl Particle {
    /// The CODATA 2022 comparison values among [`Self::comparison`]. Comparison data only.
    pub fn codata_comparison(&self) -> Vec<&'static CodataValue> {
        self.comparison
            .iter()
            .filter_map(|r| r.strip_prefix("qou.library.codata-2022."))
            .filter_map(|slug| codata_lookup(CodataEdition::Y2022, slug))
            .collect()
    }
}

/// A definition of a class of objects (atoms, molecules, …).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Family {
    /// The content block.
    pub label: &'static str,
    /// What kind of object it defines.
    pub kind: Kind,
    /// The block's Lean ref.
    pub lean_ref: &'static str,
}

/// Look up a particle by catalogue id.
pub fn particle(id: &str) -> Option<&'static Particle> {
    PARTICLES.iter().find(|p| p.id == id)
}

/// The particles defined in one content block.
pub fn by_label(label: &str) -> impl Iterator<Item = &'static Particle> + '_ {
    PARTICLES.iter().filter(move |p| p.label == label)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn w(id: &str) -> BraidWord {
        particle(id).unwrap().word.unwrap()
    }

    // Each test mirrors a Lean theorem of QOU.StandardModel.Particles.
    #[test]
    fn writhes_match_lean() {
        assert_eq!(w("electron").writhe(), 3); // writhe_electronWord
        assert_eq!(w("positron").writhe(), -3); // writhe_electronTimeReversedWord
        assert_eq!(w("muon").writhe(), 3); // writhe_muonWord
        assert_eq!(w("tau").writhe(), 5); // writhe_tauWord
        assert_eq!(w("w-boson").writhe(), 4);
        assert_eq!(w("z-boson").writhe(), 6);
        assert_eq!(w("higgs-boson").writhe(), 8);
        assert_eq!(w("pion-minus").writhe(), -2); // writhe_pionTimeReversedWord
        assert_eq!(w("neutrino").writhe(), 1); // writhe_neutrino
    }

    #[test]
    fn components_match_lean() {
        for id in ["electron", "muon", "tau"] {
            assert_eq!(w(id).components(), 2, "{id}"); // components_chargedLepton
        }
        assert_eq!(w("neutrino").components(), 1); // components_neutrino
        assert_eq!(BORROMEAN.components(), 3); // components_borromean
        assert_eq!(BORROMEAN.writhe(), 0);
    }

    #[test]
    fn mirror_and_antiparticles() {
        assert_eq!(w("electron").mirror(), w("positron").letters.to_vec());
        assert_eq!(w("pion-plus").mirror(), w("pion-minus").letters.to_vec());
        for p in PARTICLES.iter() {
            if let Some(a) = p.antiparticle {
                let q = particle(a).expect(a);
                assert_eq!(q.antiparticle, Some(p.id), "{} ↔ {}", p.id, a);
            }
        }
    }

    #[test]
    fn nuclei_match_lean() {
        let d = particle("deuteron").unwrap().nuclide.unwrap();
        let fw = d.free_word(); // deuteron_freeWord
        assert_eq!(fw.len(), 12);
        assert_eq!(writhe(&fw), 0);
        assert_eq!(components(3 * d.a() as usize, &fw), 6);
        let t = particle("triton").unwrap().nuclide.unwrap();
        let h = particle("helion").unwrap().nuclide.unwrap();
        assert!(t.is_isobar_of(&h)); // triton_helion_mirror
        assert_eq!((t.weight(), h.weight()), (-1, 1));
        assert_eq!(particle("alpha-particle").unwrap().nuclide.unwrap().weight(), 0);
        assert_eq!(particle("proton").unwrap().isospin_weight, Some(1));
        assert_eq!(particle("neutron").unwrap().isospin_weight, Some(-1));
    }

    #[test]
    fn charges_match_lean() {
        let c = |id: &str| particle(id).unwrap().charge.unwrap();
        assert_eq!(c("electron"), Charge { num: -1, den: 1 });
        assert_eq!(c("positron"), Charge { num: 1, den: 1 });
        assert_eq!(c("up-quark"), Charge { num: 2, den: 3 });
        assert_eq!(c("down-quark"), Charge { num: -1, den: 3 });
    }

    #[test]
    fn comparison_is_labelled() {
        let e = particle("electron").unwrap();
        let v = e.codata_comparison();
        assert_eq!(v.len(), 1);
        assert_eq!(v[0].role, qou_constants::Role::ComparisonOnly);
        assert!(Nuclide { z: 2, n: 2 }.ame2020().is_some());
    }

    #[test]
    fn nuclide_names() {
        let he4 = Nuclide { z: 2, n: 2 };
        for t in ["4He", "He4", "he-4", "He-4", "^4He", "alpha"] {
            assert_eq!(Nuclide::parse(t), Some(he4), "{t}");
        }
        assert_eq!(he4.name(), "4He");
        assert_eq!(he4.slug(), "he-4");
        assert_eq!(he4.latex(), "${}^{4}\\mathrm{He}$");
        assert_eq!(Nuclide::parse("U238"), Some(Nuclide { z: 92, n: 146 }));
        assert_eq!(Nuclide::parse("n"), Some(Nuclide { z: 0, n: 1 }));
        assert_eq!(Nuclide::parse("N"), None);
        assert_eq!(light_nuclei().iter().map(|x| x.name()).collect::<Vec<_>>(), ["2H", "3H", "3He", "4He"]);
        for z in 1..ELEMENT_SYMBOLS.len() as u32 {
            assert_eq!(element_z(ELEMENT_SYMBOLS[z as usize]), Some(z));
        }
    }

    #[test]
    fn ids_unique() {
        let mut ids: Vec<_> = PARTICLES.iter().map(|p| p.id).collect();
        ids.sort();
        ids.dedup();
        assert_eq!(ids.len(), PARTICLES.len());
    }
}
