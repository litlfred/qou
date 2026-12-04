# Electroweak gap map: hypercharge, Weinberg angle, Higgs (front `8f-ew`)

**Date:** 2026-12-04
**Sibling:** S4 of the stability epic (`qou-5vkl`), thread "Derive electroweak hypercharge and Higgs"
**Beans:** `qou-qvpl`, `qou-txc1`, `qou-kl39`, `qou-h72x`, `qou-ghwy`, `qou-ukqh`, `qou-pgzo`, `qou-wkcd`, front node `qou-20sx`
**Main at:** `673c10b84`

Tiers follow `qou-8lxd`: *standard* means true of any SU(3) × SU(2) × U(1) theory and is not
evidence for the framework; *framework* means it uses QOU structure. Status words: **proved**
(sorry-free on main), **conditional** (proved from a named Lean hypothesis class or named
premise), **open**, **false** (refuted).

## 1. Literature first

| Source | What it gives this front |
|---|---|
| Geng & Marshak, Phys. Rev. D 39 (1989) 693; Minahan, Ramond & Warner, Phys. Rev. D 41 (1990) 715 | Anomaly cancellation with one generation's SU(3) × SU(2) content fixes hypercharge up to normalisation (standard tier). Proved in Lean on main. |
| Baez & Huerta, Bull. AMS 47 (2010) 483, Thm 1 | `S(U(3)×U(2)) ≅ (SU(3)×SU(2)×U(1))/Z₆` and the SU(5) embedding; `sin²θ_W = 3/8` as a trace ratio on `5̄ ⊕ 10` (standard tier). |
| Georgi & Glashow, Phys. Rev. Lett. 32 (1974) 438 | Origin of the 3/8 trace ratio. |
| Markov 1936; Birman 1974, Thm 2.3 | Two braids have isotopic oriented closures iff they are related by conjugation and stabilisation. Used in §3. |
| Rolfsen 1976, §5.D | The linking number is an invariant of the oriented link; the mirror negates it. |
| Bilson-Thompson, hep-ph/0503213; Bilson-Thompson, Markopoulou & Smolin 2007 | Braid (helon) models put charge on twists and read lepton number off the braid, not the closed link. Closest prior art to §3. |
| Connes & Lott 1990; Chamseddine & Connes 2012 | Higgs as a finite-geometry connection; already compared in `2026-11-28-higgs-algebraic-invariants-oqsu2-audit.md`. |

## 2. Gap map

### Hypercharge

| Item | Status | Tier | Where |
|---|---|---|---|
| Anomaly freedom + SU(3) × SU(2) content ⟹ SM hypercharge ratios or vector-like | **proved** | standard | `AnomalyFreeHyperchargeUniqueness.anomalyFree_iff` |
| One neutral lepton ⟺ `yQ = ±1/6` ⟺ trace ratio 3/8 | **proved** | standard | `neutral_lepton_iff_three_eighths` |
| Chiral twist `T(e_R) = −3` excludes the vector-like branch and forces `(1,4,−2,−3,−6)/6` | **proved** | framework (given the twist assignment) | `FramedBraidRibbonTwistHypercharge.chiral_twist_excludes_vectorlike_and_derives_gmn` |
| `Z₆` spectrum `(⅓ℤ)/2ℤ ≅ ZMod 6`, first generation generates | **proved** | framework | same file, §2 |
| Check A: anomaly freedom and the neutral lepton derived from the QOU axioms | **open**, carrier `CategoricalRibbonHyperchargeDerivationHypothesis` (zero instances) | framework | `HopfFramingAndHirzebruchDefect.lean` |
| Hypercharge sign = chirality sign; the bit's value | sign link **proved**, value **open** | framework | `prop:chirality-sign-is-hypercharge-sign`; bean `qou-h0zz` |
| `Y = B − L` on the left-handed sector: `B` half | **conditional** (candidate `μ̄₁₂₃`) | framework | `HyperchargeBatteryReduction`, `SecondCrossingInvariant` |
| `Y = B − L`: `L` half | **open**; this audit excludes one more construction (§3) | framework | `qou-kl39` |

### Gauge group and the SU(5) part (`qou-txc1`)

| Item | Status | Where |
|---|---|---|
| (a) `S(U(3)×U(2)) ≅ (SU(3)×SU(2)×U(1))/Z₆` | **proved** (standard) | `Su3Su2U1Z6GroupAndCommutant.lean` |
| (b) commutant of `sl₃ ⊕ sl₂` in `sl₅`, trace ratio `1/(1+60α²)`, `= 3/8 ⟺ α² = 1/36` | **proved** (standard) | same |
| (c) the substrate supplies the 3-dimensional `W` | carrier **retired** 2026-11-27 (Carl's card); `W` adopted as an axiom datum the same day (owner-rulings row 79). Now tracked as `qou-j3w6` (S1 front). | — |

So `qou-txc1` has no remaining content of its own: (a) and (b) are on main and (c) moved to
`qou-j3w6`. Closed with that evidence (§4).

### Weinberg angle

| Item | Status | Where |
|---|---|---|
| `sin²θ_W = 3/8` as a hypercharge trace ratio on any anomaly-free chiral solution with a neutral lepton | **proved** (standard) | `weakTraceRatio_eq`, `neutral_lepton_iff_three_eighths` |
| Low-energy value from the framework | **conjectural** (`conj:weinberg-angle-categorical`); 64 % miss for the pure-pattern ratio; the 0.127 % figure is the best of 74 swept candidates and is not an accuracy result (guardrail G6) | `qou-h72x` |
| `close_321_weinberg_gap.py` is float64 end to end | **open** (re-measured today: `np.complex128` eigvals at lines 304, 330, 854) | `qou-ghwy` |
| Hoefsmit Higgs-vev automorphism | **open** | `qou-zd6l` |

### Higgs sector

| Item | Status | Where |
|---|---|---|
| Higgs knot: `4₁` (field / mass mechanism) or `T(2,8)` (boson) | **open, both kept** (Carl's tap, 2026-12-04). S2 (PR #11313): its generation test, if applied to all carriers, excludes `T(2,8)`; conditional, not a ruling | `conj:electroweak-higgs-torus-link-triplet`, `cal2-higgs-knot-coupling` |
| `v` from the Bring–Schwinger bridge | **conditional** on two premises (tree product `T_EW`, Habiro 1-loop normalisation) | `ElectroweakConditionalDischarge.lean`; `qou-myxi`, `qou-rpt1`, `qou-z3x8` |
| `m_H` (L2a Plancherel chain) | **conditional**; not a scored row | `qou-pgzo` |
| Categorical Higgs mechanism (Goldstone eating, post-breaking traces) | **open**, conjecture class with no instance | `qou-ukqh` |
| Note: `CategoricalHiggsMechanism` asks for three bosons of `lk = 1`, while the torus-link triplet gives `W, Z, H = T(2,4), T(2,6), T(2,8)` with `lk = 2, 3, 4` | **inconsistency to resolve** before either is instanced | `qou-ukqh` |

### Weak chirality (`qou-wkcd`)

Left line defined by owner ruling (2026-11-15) as the eigenline where `σ` has `|eigenvalue| > 1`;
its properties are derived (`LeftLineDefinition.lean`). `q₀ > 1` is declared, not derived. Open:
long-braid mechanism (D-W2), second singlet space (D-W3).

## 3. New result: lepton number is not a function of the closed link

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonNumberBraidLevel.lean`.

The 2026-08-10 candidate `L = sign(writhe)` failed because the writhe is not Markov invariant.
The obvious repair is the linking number. It is a link invariant, the lepton ledger already reads
the generation from it, and the mirror negates it. The file shows it cannot be the whole answer.

1. **Electron and Hopf meson have the same closure.**
   `σ₀ · (σ₀σ₁σ₀) · σ₀⁻¹ = σ₀²σ₁` in any group. So the ruled electron word is conjugate to the
   Markov stabilisation of the ruled meson `σ₀² ∈ B₂` (named choice N26). The same holds for the
   positron and `σ₀⁻²`. By Markov's theorem every function of the oriented closure takes one
   value on both (`markov_electron_eq_meson`).
2. **Scope-(b) exclusion.** No Markov-invariant `L` has `L(e) = 1` and `L(M₊) = 0`
   (`no_markov_lepton_number`). This excludes `L` as a closure invariant. It does not exclude
   lepton number.
3. **What the linking sum does give.** `linkSum (mirror w) = −linkSum w` for every three-strand
   word (`linkSum_mirror`). On the ruled words: `e, μ, τ` (both `τ` words) give `2, 4, 6`; their
   mirrors give `−2, −4, −6`; proton and gluon unit give `0`. So on three-strand two-component
   words `lk = L · generation` holds, but the stabilised meson `σ₀²σ₁` also gives `2`.
4. **Consequence for the mass identity.** `def:mass-identity` is a Markov invariant (τ ruling,
   2026-11-29). With the meson word `σ₀²`, the meson and the electron then get one mass. Either
   the meson word, or the claim that the meson mass is read by the same identity, has to give.
   Confirmed in Lean by S2 (PR #11313, `MesonElectronMassCoincidence.lean`: `m(σ₀²) = m(σ₀σ₁σ₀) = [4]/q³`).
   This bears on the open meson question (Carl, 2026-12-01: "Keep open"). It is recorded here and
   not acted on.

**Where `L` must live.** `L` has to read data that the closure forgets: the strand count (the
tower level `n` of `A_n`) or a fixed normal form. Which one is a choice for the owner.

Verification: `lean`-direct v4.24.0 against the restored cache, exit 0, no warnings. `#print axioms`: §1 theorems use `[propext]` only; §2 uses the standard three. No `sorry`, `native_decide` or `axiom`. Negative control: changing the meson's `linkSum` to `0` makes `decide` fail.

## 3b. Research paths for `L` (standing pick "Research both, no ruling yet", 2026-12-04)

Neither path is adopted. Either would change a core definition and needs Carl's own card.

**Path A — strand count (tower level `A_n`).** Probe `leptonA` (Lean §3):
`sign(linkSum)` on three-strand two-component words, `0` otherwise. It reproduces every ledger
row (`e, μ, τ` give `+1`, mirrors `−1`, proton, gluon unit and the two-strand meson `0`), and it
is, necessarily, not stabilisation invariant. Cost: states become graded by tower level, so a
Markov move changes a state. That fits "brane = jet-tower level" but it means the closure is no
longer the state.

**Path B — a fixed normal form.** In Garside form the electron is exactly the half twist
`Δ₃ = σ₀σ₁σ₀`, with infimum `1`. The stabilised meson `σ₀²σ₁ = σ₀Δ₃σ₀⁻¹` has infimum `0`. So the
raw infimum separates them. But the conjugation-invariant version (the summit infimum) is `1` on
both, because they are conjugate. Path B therefore needs a reading that is not conjugation
invariant either, the same cost as path A in a different place. Not formalised (needs `B₃` with its
relation and Garside theory, which are not in Mathlib).

**Both paths fail on the neutrino (Lean §4).** `def:neutrino-knot` makes `ν` the empty word on
one strand, and `def:antiparticle` reverses crossings, so `ν̄ = ν` as words. Any function of the
word that is odd under the antiparticle map gives `L(ν) = 0` (`no_wordlevel_neutrino_lepton_number`).
So the neutrino's lepton number cannot be on the word under any path. Two readings, neither ruled:
(i) `L` lives on the module or strand slot, as the lepton ledger already says of the gauge
charges; (ii) the current definitions make the neutrino self-conjugate (Majorana-like), in which
case only `L mod 2` survives on the word. Which reading holds is an owner question; it touches
`def:neutrino-knot` and `def:antiparticle`.

## 4. Bean re-measure (2026-12-04)

| Bean | Action | Evidence |
|---|---|---|
| `qou-txc1` | **completed** | (a), (b) on main in `Su3Su2U1Z6GroupAndCommutant.lean`; (c) retired 2026-11-27 and moved to `qou-j3w6` |
| `qou-qvpl` | already completed | `AnomalyFreeHyperchargeUniqueness.lean`, `FramedBraidRibbonTwistHypercharge.lean` on main |
| `qou-kl39` | stays open, note added | §3 |
| `qou-ghwy` | stays open | float64 eigvals still present |
| `qou-ukqh` | stays open, note added | lk inconsistency, §2 |
| `qou-h72x` | stays open | the 3/8 part is proved; the low-energy value is not |
| others (`qou-myxi`, `qou-rpt1`, `qou-z3x8`, `qou-zd6l`, `qou-pgzo`, `qou-ud3o`, `qou-pj82`, `qou-y0mq`, `qou-20sx`, `qou-buxs`) | unchanged | no landed work found on main since their last update |
