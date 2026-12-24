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

## 5. Check A reduced to two premises (`TwistChargeAnomalyReduction.lean`)

Literature: Babu & Mohapatra, Phys. Rev. Lett. 63 (1989) 938; Foot, Joshi, Lew & Volkas, Mod.
Phys. Lett. A 5 (1990) 2721 (charge quantisation from anomaly cancellation); Bilson-Thompson,
hep-ph/0503213 (charge as total twist over three).

Under the twist reading (`Q = T/3`; leptons have three equal twists, so `T_ℓ ∈ {−3,0,3}`; quarks a
three-element colour orbit, so `T_q ∈ {±1,±2}`; doublet members differ by `ΔT = 3`; right-handed
singlets carry their partners' charges), one generation is fixed by `(Q_u, Q_ν)`.

| Theorem | Content | Tier |
|---|---|---|
| `anomalyFree_doublet_iff` | anomaly free ⟺ `Q_ν = 0` and `Q_u = 2/3`. The gravitational anomaly is exactly `Q_ν`; `SU(2)²U(1)` is `3Q_u + Q_ν − 2`; `SU(3)²U(1)` vanishes identically | standard |
| `anomalyFree_of_neutrino_iff_hydrogen` | with `Q_ν = 0`: anomaly free ⟺ `Q(uud) + Q(e) = 0` | standard |
| `allowed_doublet_twists`, `twist_anomaly_unique`, `other_pairs_anomalous` | the colour rule leaves four doublet pairs `T_u ∈ {1,2}`, `T_ν ∈ {0,3}`; exactly one, `(2, 0)`, is anomaly free. It is the corpus survivor table | framework |
| `checkA_of_neutrino_and_hydrogen`, `checkA_twist` | the two fields of `CategoricalRibbonHyperchargeDerivationHypothesis` follow from an untwisted neutrino and a neutral hydrogen | framework |

**Gap move.** Check A goes from "four anomaly conditions plus a neutral lepton" to two named
premises: (N) the neutrino carries no twist (`def:neutrino-knot` is the empty word), and (H) the
nucleon `uud` neutralises the charged lepton. Neither is derived here. No instance of the class is
written (Rule 13a).

**Sign bit.** Of the four allowed pairs, the antimatter-ordered pair `(1, 3)` fails the
gravitational anomaly when read as a left-handed doublet. So once the doublets are labelled
left-handed, anomaly freedom fixes which twist sign is matter. That is the content of
`prop:chirality-sign-is-hypercharge-sign`; the value of the chirality bit itself (`qou-h0zz`) is
still open.

## 6. Colour-content probe for the meson (`ColourContentMesonProbe.lean`)

Carl, 2026-12-04 16:01Z, card choice *"Keep open, research slots"*, then *"probe - colour content"*,
*"use knot particle operation tables"*, *"and graph/edge view"*.

Literature: Gell-Mann, Oakes & Renner, Phys. Rev. 175 (1968) 2195 (GMOR,
`m_π² f_π² = (m_u + m_d)|⟨q̄q⟩|`): the pion's mass is chiral-condensate and binding energy, not
constituent mass. Turaev (1994), Kassel (1995) for quantum dimensions and twists.

Model (S3 thread, `colour-on-strand-slots.md`): `C_colour ⊠ C_weak`; lepton strands `𝟙 ⊠ V`,
quark strands `W ⊠ V`; the colour factor is the unlink-normalised `sl₃` invariant of the quark
sub-braid. In the crossing-graph view (strand slots as vertices, crossings as edges) only
quark–quark edges carry colour.

| Particle | Crossing graph | Colour factor |
|---|---|---|
| electron `σ₀σ₁σ₀` | lepton slots only | `1` (mass `[4]/q³` unchanged) |
| meson `σ₀²` as `(W, W̄)` | one doubled quark–antiquark edge | `F = X/Y > 1` for `q ≠ 1`, `F = 1` at `q = 1` |
| proton `(σ₀σ₁⁻¹)³`, singlet channel | quark triangle, writhe `0` | exactly `1` (proton and `q₀` pin unmoved) |

`meson_colour_excess`: with `q = t³`, `X − Y = (t² − 1)(t⁸ − 1)(t¹² + t⁶ + 1)(t⁸ + t² + 1)`, a
double zero at `q = 1`. So colour content separates the meson from the electron, in the right
direction, without touching the proton. But it is a second-order correction near `q = 1`: it
cannot be the binding scale that makes a meson much heavier than an electron. (Non-proof remark:
at the proton pin `F ≈ 1.02`, against a physical pion-to-electron ratio of about 273.) This agrees
with Carl's reading that an internal chiral or binding energy is what is missing from the mass
identity. That term is not identified here.

## 7. A test that tells `4₁` from `T(2,8)` (`HiggsSelfConjugacyTest.lean`)

Carl's tap (2026-12-04) keeps both Higgs readings open. Two structural tests, read with the
linking sum and the antiparticle map of `def:antiparticle`:

| Test | `4₁` `(σ₀σ₁⁻¹)²` | `T(2,8)` `σ₀⁸σ₁` | `T(2,6)` (`Z`) |
|---|---|---|---|
| Self-conjugate (the Higgs boson, like `Z` and `γ`, is its own antiparticle): needs `lk = 0` (`selfConjugate_linkSum_zero`) | passes (`lk = 0`; `4₁` is amphichiral) | **fails** (`lk = 4`) | **fails** (`lk = 3`) |
| Boson by component count (`prop:fermion-boson-knot-link`, extended past `T(2,n)`) | **fails** (one component) | passes (two) | passes |

So the two tests disagree, and no candidate on the table passes both
(`no_torus_or_fig8_passes_both`). This is consistent with the 2026-11-29 wording "4₁ is the Higgs
field, the boson is T(2,8)" only if the boson is allowed not to be its own antiparticle under
`def:antiparticle`, and the same test then also challenges `Z = T(2,6)`. A boson word passing
both needs two components and `lk = 0`: a necessary condition for a third candidate, not a
proposal. S2's lead (S5 fixed points on Bring's surface, PR #11313) is a separate test, not run
here.

## 8. Neutrino lepton number: Dirac or Majorana (research only; Carl, "Keep open, research more")

No definition changes. Three readings, and what each costs.

| Reading | What carries `L(ν) = 1` | Dirac or Majorana | Cost |
|---|---|---|---|
| (i) Strand slot | Add a graded factor to S3's Deligne product, `C_L ⊠ C_colour ⊠ C_weak`, with `C_L = Vec_ℤ`. The neutrino is the empty word on the object `[1] ⊠ 𝟙 ⊠ V`; its antiparticle is the dual object `[−1] ⊠ 𝟙 ⊠ V*` | **Dirac**: `ν` and `ν̄` are different objects even though their words agree | `def:antiparticle` must act on the strand object (dual), not only on the word. Consistent with the 2026-11-29 ruling that charges live on the module |
| (i′) Same, with `C_L = Vec_{ℤ/2}` | the slot carries `L mod 2` | **Majorana**: `[1] = [−1]`, so `ν̄ ≅ ν` and only `(−1)^L` is conserved | as (i) |
| (ii) A datum on the neutrino word (a framing twist on its one strand) | the twist sign | Dirac | changes `def:neutrino-knot`; the twist would also feed the charge reading `Q = T/3` of §5 unless it is a separate datum, and §5 needs the neutrino untwisted |
| (iii) Current definitions as they stand | nothing: `L(ν) = 0` on any word-level reading (§3b) | Majorana-like | `def:lepton-number-categorical` must be weakened to `L mod 2` |

Observations.
- Reading (ii) collides with §5: the Check A reduction uses an **untwisted** neutrino. A twist
  datum for `L` would have to be independent of the charge twist, which is a second framing on one
  strand. So (ii) is the most expensive.
- Readings (i) and (i′) differ only in the grading group, so the Dirac/Majorana question becomes a
  choice of `ℤ` versus `ℤ/2` on the lepton slot. Physically the question is open: neutrinoless
  double beta decay would decide it (Schechter & Valle, Phys. Rev. D 25 (1982) 2951: observing it
  implies a Majorana mass term). No measured value is used here.
- Under (i) the electron/meson exclusion of §3 is answered too: the electron's strands sit on the
  graded lepton slot `[1]`, the meson's on quark slots `[0]`, so `L` separates them without reading
  the strand count.

### 7a. Third-candidate search (standing pick "Search a third candidate"; 4₁ and T(2,8) stay open)

`computations/probes/higgs_lk0_two_component_search.py` (exact `sympy`) enumerates every reduced
three-strand word of length ≤ 7 whose closure has two components and `lk = 0`, and tests the Jones
polynomial for the symmetry `A ↔ A⁻¹`, which every amphichiral link has. Controls: `4₁` symmetric
(`A⁸ − A⁴ + 1 − A⁻⁴ + A⁻⁸`), Hopf `−A⁻² − A⁻¹⁰` (standard).

Result: 13 distinct Jones classes. The only symmetric one is the **two-component unlink**
(`σ₀σ₁σ₀⁻¹`). Every non-split class, including the Whitehead link `σ₀²σ₁⁻¹σ₀σ₁⁻¹`, is chiral. So
**no non-trivial three-strand boson word with at most 7 crossings passes both tests**. A candidate
needs four or more strands or eight or more crossings, or one of the two tests has to give.
Neither `4₁` nor `T(2,8)` is dropped.

### 7b. S2's `S₅`-equivariance test on the Higgs readings (`HiggsS5EquivarianceTest.lean`)

Read literally (the fibre embeds in `Σ₄` and its monodromy extends to `g ∈ S₅`):
- `T(2,8)`: the Milnor fibre `z² + w⁸ = 1` has monodromy of order 8; every element of `S₅` has
  order dividing 60 (`perm_five_order_dvd_sixty`), so none has order 8 (`no_order_eight_in_S5`).
  **Excluded.**
- `4₁`: fibred, genus one, monodromy `!![2,1;1,1]` on `H₁` (Rolfsen §10.I), which has infinite
  order (`fig8_monodromy_infinite`). A restriction of a finite-order automorphism has finite order.
  **Excluded.**

The test excludes both readings, so it does not discriminate. With S2's result (only the electron
survives) it says the literal `S₅` reading does not apply to bosons. Both readings stay open.

### 6b. The `s ↦ −s` grading (S7, PR #11357) is the component-count parity once strands are counted

S7's `word_neg` acts on a word by `(−1)^length`, so it separates the meson `σ₀²` (2 strands, even)
from the electron `σ₀σ₁σ₀` (3 strands, odd). Length parity is the sign of the braid's permutation,
`(−1)^length = (−1)^(n − c)` with `n` strands and `c` closure components. A Markov stabilisation adds
one letter and one strand, so `(−1)^(length + n) = (−1)^c` is the Markov-invariant version, and it
is the same (`c = 2`) on both. The stabilised meson `σ₀²σ₁` has length `3`, as the electron does
(`LeptonNumberBraidLevel.electron_conj_eq_meson_stab`). So the grading separates the two only when
they are read on different strand counts. As a closure invariant it does not separate them, and an
energy term on it would carry that strand-count dependence.

### 6a. Does the colour factor separate the lepton–boson pairs? (ask from "Narrow the mass tower's unknowns")

No. `W` (`σ₀⁴`) and `μ` (`σ₀⁴σ₁⁻¹`), `Z` (`σ₀⁶`) and `τ` (`σ₀⁶σ₁⁻¹`) have no quark strands: leptons
and electroweak bosons are colour singlets, `𝟙 ⊠ V` on every strand. So the colour factor is `1`
on all four and each pair still coincides. Colour content fixes only coincidences that involve a
quark (the meson and the electron). The lepton–boson pairs need a different datum on the weak
slot, for example the boson strand reading the adjoint `V ⊗ V*` of the weak factor rather than
`V`. That is not formalised here.

### 5a. Can the two premises be derived from the corpus definitions?

- **(N) untwisted / neutral neutrino.** `def:neutrino-knot` already asserts `Q(ν) = 0`, justified
  by "zero crossing chirality". So (N) is supplied by an existing definition. But its
  justification reads the charge off the word, which `rem:lepton-word-gauge-ledger` (2026-11-29)
  rules out ("the electric charge lives on the module"). What the reduction actually needs is
  the module statement: one member of the lepton doublet has charge `0`. That is the same single
  input as `prop:neutral-lepton-fixes-charges`. It is not derived; the wording of
  `def:neutrino-knot` should eventually say it is a module datum (an owner edit, not made here).
- **(H) neutral hydrogen.** On the Georgi–Glashow route (matter convention
  `Λ^even(C ⊕ V) = 1 ⊕ 10 ⊕ 5̄`), anomaly freedom, hence hydrogen neutrality, is automatic
  (`checkA_of_su5Pattern`, via `su5Pattern_anomalyFree`). So on that route Check A needs only
  (N). The matter convention itself is a named input (`rem:su5-hypercharge-n3-gate`).
- **Sign of `Y`.** `hypercharge_sign_is_neutrino_isospin`: on the `5̄ ⊕ Λ²5` pattern the upper
  (`T₃ = +½`) lepton is neutral iff `yQ = +1/6`, the lower iff `yQ = −1/6`. So the hypercharge
  sign bit is exactly the choice of which isospin member is the neutrino, i.e. the `T₃` sign
  convention on the fibre. Passed to the sign front ("Fix every open sign from deg-lex order").

Net: Check A is now conditional on one module datum (a neutral lepton) plus a named matter
convention, and its sign bit equals the `T₃` orientation of the fibre.

### 7c. Widened search: four strands, up to 7 crossings

`computations/probes/higgs_lk0_nstrand_search.py 4 7` (exact `sympy`; output
`higgs_lk0_nstrand_search.N4L7.txt`). Among four-strand words of length ≤ 7 using every generator,
with two-component closure and `lk = 0`, six Jones classes occur and two are symmetric:

| Word | Jones (`A`) | Alexander | Reading |
|---|---|---|---|
| `σ₀σ₁σ₀⁻¹σ₂` | `−A² − A⁻²` | `0` | two-component unlink |
| `σ₀σ₁σ₂⁻¹σ₁σ₀⁻¹σ₂⁻¹` | `−A¹⁰ − A⁻¹⁰ = (−A² − A⁻²)·V(4₁)` | `0` | matches the split link **`4₁ ⊔ ○`** |

(The identification of the second as `4₁ ⊔ ○` is by Jones factorisation and vanishing Alexander
polynomial, not a proved isotopy.) `4₁ ⊔ ○` has two components, `lk = 0`, and is amphichiral, so it
passes both tests of §7. It contains `4₁` itself: the Higgs field knot together with one unknotted
component. As a reading it would reconcile the two rulings ("`4₁` is the field, the boson is a
two-component link") without `T(2,8)`'s self-conjugacy failure. It is a split link, so it conflicts
with named choice N26 (fewest crossings, components = constituents) unless the unknot is read as a
constituent. **Research lead only; `4₁` and `T(2,8)` both stay open.**

### 7d. Can the two parts of `4₁ ⊔ ○` still be bound? (Carl, 2026-12-04 11:20 ET)

Carl asked whether a split link can still be "entangled" through attractive forces or quantum
pressure, read along the full q-tower. Two answers, depending on what is read.

**Topology: no, at every level of the tower.** Every isotopy invariant of a split union factorises.
The Jones polynomial gives `V(4₁ ⊔ ○) = (−A² − A⁻²)·V(4₁)` (§7c), and the same holds for every
coloured Jones level and for the whole Kontsevich integral, `Z(L₁ ⊔ L₂) = Z(L₁) ⊔ Z(L₂)`, so every
finite-type (jet-level) invariant of the pair is that of the parts (Bar-Natan 1995, §1;
Ohtsuki 2002, Ch. 6). All Milnor `μ̄` invariants vanish on a split link. No term at any jet level
couples the two components. In the tower itself the free strand is what the level inclusion
`H_n ⊂ H_{n+1}` adds: an element of `H_3` read in `H_4` closes to its own closure `⊔ ○`, and the trace
picks up the factor `[2]`. So `4₁ ⊔ ○` is `4₁` seen one level up, with no new invariant.

**Energy on the word: yes, through the unsigned channel.** The corpus binding energy
(`prop:brunnian-binding-channel`, `def:crossing-energy`) is read on the word, not on the isotopy
class. Its mutual part is `½(n₊ − n₋)(q + q⁻¹) + ½(n₊ + n₋)(q − q⁻¹)`. For the four-strand word
`σ₀σ₁σ₂⁻¹σ₁σ₀⁻¹σ₂⁻¹` the closure components are strands `{0,2,3}` (the `4₁` part) and `{1}` (the
unknot), and exactly two crossings are mutual, one of each sign
(`computations/probes/higgs_split_link_mutual_crossings.py`): `n₊ = n₋ = 1`, `lk = 0`. The signed
channel vanishes and the unsigned channel gives `q − q⁻¹ > 0` for `q > 1`. That is one minimal
Brunnian bond, the same pairwise pattern as inside the `³He`/`⁴He` carrier `L6a4`.

The bond is forced, not chosen. In any four-strand word that uses every generator, the
one-strand component must cross some other strand (a strand that never crosses stays at one
position and the two generators touching that position never occur). Two closed components cross
an even number of times, and `lk = 0` gives `n₊ = n₋`. So `n₊ = n₋ ≥ 1`: at least one coordination
unit, and the word found has exactly one.

**Reading.** The free strand is unbound as topology and bound as energy, by the sign-blind
(Coulomb, `sinh`) channel. This is the corpus's own mechanism for "attraction without linking".
Under the N-table thread's proposed rule (one strand per constituent, shortest word using every
generator) the unknot strand is a constituent with exactly one bond. The price is that the binding
energy is a word quantity: the split diagram of `4₁ ⊔ ○` with the strand kept apart has none. The
binding term is not an isotopy invariant, which `prop:brunnian-binding-channel` already accepts for
nuclei. **Research lead; `4₁` and `T(2,8)` stay open.**

**N-table thread's answer (2026-12-04).** Under the drafted pure-braid rule, `4₁ ⊔ ○` does not fit:
the `4₁` component runs over three strands, so it is not a pure-braid constituent (only unknotted
strands can be), and the rule asks for a non-split closure. Reading the `○` as neutrino-type is
therefore a reading, not a consequence. `T(2,8)` does fit: the pure 2-braid `σ⁸`, two constituents
with `lk = 4`. So the rule, if adopted, favours `T(2,8)` over `4₁ ⊔ ○`, and `T(2,8)` still fails
self-conjugacy (§7).

-- Ref: [barnatan1995] D. Bar-Natan, On the Vassiliev knot invariants, Topology 34 (1995) 423–472.
-- Ref: [ohtsuki2002] T. Ohtsuki, Quantum Invariants, World Scientific (2002), Ch. 6.

### 7e. Pursued: longer words, and the forced bond in Lean (Carl, "pursue", 2026-12-04 11:25 ET)

**Search.** `computations/probes/higgs_lk0_tl_search.py` computes the Kauffman bracket in the
Temperley–Lieb algebra with exact integer Laurent polynomials (about 100× faster than the state
sum; it reproduces §7c on `N = 4`, length ≤ 7). Runs: three strands up to length 11, four strands up
to 9, five strands up to 8 (outputs `higgs_lk0_tl_search.N3L11.txt`, `.N4L9.txt`, `.N5L8.txt`).
Every symmetric two-component `lk = 0` class found is listed here; each has Alexander polynomial
`0` (reduced Burau), as a split link must:

| Word | Jones / `d` | Reading | Mutual crossings |
|---|---|---|---|
| `σ₀σ₁σ₀⁻¹σ₂` (and 3-, 5-strand forms) | `1` | unlink | — |
| `σ₀σ₁⁻¹σ₂σ₀σ₂⁻¹σ₁⁻¹` (and a 5-strand form) | `V(4₁)` | `4₁ ⊔ ○` | `n₊ = n₋ = 1` |
| `σ₀³σ₁σ₂⁻³σ₁⁻¹` | `V(3₁)·V(3₁*)` | square knot `3₁ # 3₁*` `⊔ ○` | `n₊ = n₋ = 1` |
| `σ₀²σ₁⁻²σ₂σ₀σ₂⁻¹σ₁⁻¹` | `V(6₃)` | `6₃ ⊔ ○` | `n₊ = n₋ = 1` |

(`d = −A² − A⁻²`. The free component is a single strand in each word, hence unknotted, so the
other component's Jones is the quotient. Identifications are by Jones polynomial and are not
proved isotopies.) **No non-split candidate appears in this range.** The pattern is fixed: an
amphichiral knot plus one free strand, held by exactly one Brunnian bond. `4₁` is the smallest such
knot, so `4₁ ⊔ ○` stays the minimal candidate. The square knot is the knot of a trefoil and its
mirror, i.e. a particle–antiparticle pair joined by connected sum.

**Lean** (`HiggsSplitLinkBond.lean`). `never_crossed_absent`: a strand that takes part in no
crossing never moves, and no letter touches its position. So in a word that uses every generator,
every strand is crossed. `fig8Split_components`, `fig8Split_mutual`: in the `4₁ ⊔ ○` word, strand `1`
closes alone and meets the rest in exactly one positive and one negative crossing.
`mutual_energy`, `mutual_energy_pos`: the mutual energy is `q − q⁻¹ > 0` for `q > 1`.

**What stays open.** Under the N-table thread's drafted pure-braid rule the `○` is not a bound
constituent, and the `4₁` part is not a pure-braid constituent at all (§7d). Whether a bond that is
not an isotopy invariant may bind a particle is a modelling choice. The corpus already makes that
choice for nuclei (`prop:brunnian-binding-channel`).

**Y sign (sign front, PR #11357, `OneOrderingSignBits.lean`).** The `T₃` order acts like the
Clifford order: `Y` is flipped by `(34)`, flipped by `c`, and fixed by both together. So the
hypercharge sign is tied to the complex bit `C`, not to the time bit `χ`. At real `q₀` these are
two independent bits, and on the unit circle they merge. The one sign input left for Check A
(§5a) is `C`, which is on Carl's card in the sign thread.

### 7f. Wider search (Carl, "Go", 2026-12-05)

Same probe, longer words: three strands to length 14 and four strands to length 11 (complete,
`higgs_lk0_tl_search.N3L14.txt`, `.N4L11.txt`). Five strands to 10 and six strands to 9 were still
running at this write and had found nothing new by length 9 and 8. On three strands, the unlink is
still the only symmetric class. Four strands add four classes at length 10. Each has Jones
divisible by `d`, Alexander polynomial `0`, and one single-strand component. So each is a split
union of an amphichiral knot with Jones span 8 and an unknot:

| Word (length 10) | Knot part (Jones in `t`) | Mutual `n₊ = n₋` |
|---|---|---|
| `σ₀³σ₁⁻³σ₂σ₀σ₂⁻¹σ₁⁻¹` | `V(4₁)²` (as for `4₁ # 4₁`) | 1 |
| `σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹` | `−t⁴ + 2t³ − 3t² + 4t − 3 + …` | 2 |
| `σ₀²σ₁⁻¹σ₀σ₁⁻¹σ₂σ₀σ₂⁻¹σ₁⁻²` | `t⁴ − 3t³ + 5t² − 6t + 7 − …` | 1 |
| `(σ₀σ₁⁻¹)³σ₂σ₀σ₂⁻¹σ₁⁻¹` | `t⁴ − 4t³ + 6t² − 7t + 9 − …` (as for `8₁₈`) | 1 |

(Symmetric terms omitted. Knot names are by Jones polynomial only.) **Still no non-split
amphichiral `lk = 0` two-component class up to 14 crossings on three strands and 11 on four.** So
a bound, self-conjugate, two-component Higgs word must be long or wide, if it exists. In this range
the pattern of §7e holds: an amphichiral knot plus a free strand with a word-level bond.

### 7g. Five and six strands (Carl, "keep going", 2026-12-11)

`computations/probes/higgs_lk0_tl_search_resumable.py` runs the §7e probe in parallel, one task per
3-letter prefix, with a checkpoint file per task so a killed run resumes. It only builds
rotation-minimal words (every letter `≥` the first), and it reproduces the four-strand classes at
length 8. Only lengths with `(−1)^length = (−1)^n` can close to two components on `n` strands,
because the permutation sign is `(−1)^(n − c)`. So five strands need odd lengths and six strands even.

Complete runs: five strands at lengths 9 and 11, six strands at length 8 (outputs
`higgs_lk0_tl_search.n5l9.txt`, `.n5l11.txt`, `.n6l8.txt`). At five strands, length 11, there are
443 two-component `lk = 0` Jones classes, and 312 of them are certainly non-split. All 9 symmetric
classes are divisible by `d`. Seven repeat §7e/§7f (the unlink, `4₁`, the square knot, `6₃` and the
length-10 knots, each `⊔ ○`). One is new: `−A¹⁴ − A⁻¹⁴`, which has a single-strand component,
Alexander polynomial `0`, mutual crossings `n₊ = n₋ = 1`, and a knot part with Jones
`t³ − t² + t − 1 + t⁻¹ − t⁻² + t⁻³` (not identified). **Still no non-split amphichiral `lk = 0`
two-component class.** Six strands at length 10 is running (checkpointed).

### 7h. Chirality and split certificates: one class is chiral, one is not split (2026-12-18)

A symmetric Jones polynomial is only a necessary condition for amphichirality, and `d | V` with
Alexander `0` does not prove a link is split. `computations/probes/higgs_split_chirality_certificate.py`
tests both directly on every symmetric class of §7c–§7g:

1. **Knot part.** Delete the strand that closes on its own. A braid with one strand deleted is a
   braid, so this gives the other component `K` exactly, and the deleted component is an unknot.
2. **Chirality (Murasugi).** For a knot, `V_K(−1) = Δ_K(−1)` in Conway normalisation, which is
   `≡ 1 mod 4` with sign `(−1)^{σ/2}`. So `V_K(−1) < 0` forces signature `σ(K) ≠ 0`, and then `K`
   is chiral. Since the other component is an unknot, an isotopy of `K ∪ O` to its mirror would
   send `K` to `K*`, so the link is chiral too.
3. **Split test.** If the closure were `K ⊔ O`, its Jones polynomial would be `d·V(K)`. A mismatch
   proves the closure is not split.

Results:

* The length-11 five-strand class `−A¹⁴ − A⁻¹⁴` has knot part with `V(−1) = −7`, so it is
  **chiral**. Its Jones `t³ − t² + t − 1 + t⁻¹ − t⁻² + t⁻³` and Alexander `t² − 2t + 1 − 2t⁻¹ + t⁻²`
  match `9₄₂`, the standard example of a chiral knot whose Jones polynomial cannot see its
  chirality (identification by these two polynomials only). It drops out.
* The four-strand length-10 class `σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹` (and its five-strand copy) is **not split**:
  `V(L) ≠ d·V(K)`. Its knot part has `V(K) = V(3₁ # 3₁*)` (the square knot, det `9`,
  `V(−1) = 9`), the other component is an unknot meeting it in `n₊ = n₋ = 2` crossings, so `lk = 0`.
  The reading in §7f, "knot part with Jones `−t⁴ + 2t³ − …` ⊔ ○", was wrong: that polynomial is
  `V(L)/d`, which is not a knot's Jones here.
* Every other symmetric class is consistent with `K ⊔ O`, and its knot part passes the signature
  test (det `1, 5, 9, 13, 25, 37, 45`).

**So there is one non-split, two-component, `lk = 0`, Jones-symmetric candidate up to 11
crossings:** a square-knot-type component with an unknotted loop clasped through it (identified as L10n36 below). A loop around the band of the
connected sum, separating `3₁` from `3₁*`, has exactly this crossing pattern. That
"belted square knot" would be amphichiral, because the mirror of the square knot swaps its two
summands and keeps the belt. This identification is a reading, not a proved isotopy, and
amphichirality is not proved. As a Higgs reading it is a trefoil and its mirror (a particle–antiparticle
pair), joined, with a neutral loop bound between them topologically rather than only in the word.
**Correction (2026-12-18, `claude/n12-higgs-symmetry-2026-12-18`).** SnapPy identifies the closure
as **L10n36**, with a hyperbolic complement of volume 7.32772 = 2 × vol(Whitehead). It is
amphichiral and invertible: its symmetry group is `ℤ/2 ⊕ ℤ/2`, made of reversal, mirror and both,
with exact isometry certificates. In Lean (`HiggsCPSymmetryTypes.lean`) the word is conjugate to its
own mirror in `B₄`. It is **not** a belt around the connected-sum band, because its `1/n` fillings
are hyperbolic, which rests on numerical volumes. So the "trefoil plus anti-trefoil" picture above is
withdrawn. Under the CP antiparticle (mirror word plus dual weights) the word side of L10n36 is
self-conjugate. T(2,2k), by contrast, is not self-conjugate for any `k ≥ 1`.

**Research lead; `4₁` and `T(2,8)` stay open (Carl's tap, 2026-12-04).**

**Six strands, length 10 (complete, `higgs_lk0_tl_search.n6l10.txt`).** 50 two-component `lk = 0`
Jones classes, 26 certainly non-split, 6 symmetric. All 6 symmetric classes pass both
certificates as `K ⊔ O`. Five knot parts repeat (det `1, 5, 9, 13, 25`); one is new, with det `29`
(consistent with the amphichiral `8₁₂`, not identified further). No new non-split candidate. So
the belted square knot stays the only non-split one found.

## 8a. Lepton-slot grading against the jet tower (#9945)

The jet-tower level weight (`LevelWeightEnergy.lean`: `U(ℏ_q^k m) = U(m) − k/(q − 1)`) acts by
Markov stabilisation, which adds one strand. For lepton number to be preserved the added strand
must carry slot grade `0`, and that holds for `ℤ` and for `ℤ/2` alike. The level weight reads no
lepton grade. So the jet tower does **not** decide Dirac (`ℤ`) versus Majorana (`ℤ/2`). A
discriminating test would need a level-changing term that moves the lepton slot itself, such as a
Majorana-type `ΔL = 2` vertex. None is in the corpus.
