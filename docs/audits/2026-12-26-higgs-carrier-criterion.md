# Higgs carrier criterion: 4₁, T(2,8) or L10n36 (bean qou-4tee, 2026-12-26)

Scope: research only. Owner ruling 2026-12-04 keeps 4₁ and T(2,8) open; adopting a carrier needs the
owner's own tap. No content block, named-choice row or Lean statement on main is changed here. No
measured value enters any test, nothing is fitted, and no candidate is ranked by a numerical miss.

Candidates (braid words, paper indexing σ₀, σ₁, σ₂):

| | word | strands | components |
|---|---|---|---|
| 4₁ (figure-eight knot) | σ₀σ₁⁻¹σ₀σ₁⁻¹ | 3 | 1 |
| T(2,8) (N12 Higgs carrier) | σ₀⁸ (B₂), σ₀⁸σ₁ (B₃ stabilised) | 2 / 3 | 2 |
| L10n36 (amphichiral, lk 0) | σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹ | 4 | 2 |

## Preregistered criteria

Written and committed **before** any computation of this session. The expected verdicts below are
predictions; the results section records hits and misses and does not edit this section.

Known to the author at the time of writing (from main, not recomputed yet): exponent sums 0 / 8 / 0;
components 1 / 2 / 2 (`HiggsCPReadings.components_values`); 4₁ and L10n36 words conjugate to their
mirrors (`fig8_conj_mirror_artin`, `belted_conj_mirror_artin`); L10n36 braid-orientation −χ = 4
(genus 2) and other orientation 2 ≤ −χ ≤ 4 (probe `n12_l10n36_genus`); its components are reported in
that witness as the square knot 3₁#3₁* and an unknot. So K4-exchange's L10n36 verdict below is **not
blind**: it is predicted from that already-recorded witness, which this session re-checks.

Premises used, all from main: `def:antiparticle` = CP image (mirror word + dual strand weights, owner
2026-12-07); N12 two-component rule and the 2026-12-20 restatement (three carriers of genus ≤ 3, total
genus 6 = −χ(Σ₄), W genus 1, Z genus 2); sewing weight D^{−χ} (`EulerWeightSewing.amp_eq`);
custodial bidoublet Φ = V_L ⊗ V_R = V₀ ⊕ V₁ (`ElectroweakF1F4F5CustodialBridge`); Higgs is the bar-even
A₊ part of its slot (`electroweak-higgs-torus-link-triplet.md`). Physical identification premises (not
measured values): the doublet H has hypercharge y = ½ ≠ 0, so H and its conjugate H̃ (y = −½) are
inequivalent SU(2)×U(1) representations; the physical boson h is the real neutral component of H,
CP-even, y = 0, its own antiparticle.

### K1. Object-matched CP self-conjugacy

Which object does the carrier represent? The test is applied to that object only.

- **K1-h** (the carrier word represents h): h is its own antiparticle, so the CP image of (word, weights)
  must be the same object: the word conjugate to its mirror (exponent sum 0 necessary), weights self-dual
  (y = 0). Expected: **4₁ pass, T(2,8) fail, L10n36 pass.**
- **K1-H** (the carrier represents the doublet H, hypercharge on the strand weights): CP flips y = ½ to
  −½ through the dual weights, so H ≠ H̃ holds for *every* word. The word is unconstrained.
  Expected: **all three pass (silent)**.
- **K1-Hw** (variant: hypercharge read from the word, through lk / writhe, as in the lepton U(1) = 3·lk
  reading): H ≠ H̃ then needs a chiral word (exponent sum ≠ 0). Expected: **4₁ fail, T(2,8) pass,
  L10n36 fail.**
- **K1-A₊** (h is the A₊ = bar-even projection x + ῑx of the carrier, as main states for σ₅⁸): every
  A₊ part is fixed. Expected: **all pass (vacuous)**.
- Trace-level check (criterion (f), bar parity H-even): the carrier word's Jones polynomial is bar-even,
  V(t) = V(t⁻¹), exactly when K1-h can hold at the trace level. Expected: 4₁ and L10n36 symmetric,
  T(2,8) not.

### K2. N12 two-component rule

EW particles close to two components. Expected: **4₁ fail, T(2,8) pass, L10n36 pass.**

### K3. Euler / sewing budget and the parity lemma

W = T(2,4) (−χ = 2), Z = T(2,6) (−χ = 4), total genus 6 forces genus 3 for H; with sewing weight
D^{−χ} this is H/W = D⁴, i.e. −χ(H) = 6. Parity lemma: −χ = 2g + n − 2, so a two-component carrier has
even exponent. Expected: **T(2,8) pass (−χ = 6); L10n36 fail (−χ = 4 in braid orientation, ≤ 4 in the
other); 4₁ fail (−χ = 1, odd).** Expected dependency: on two-component links K3 implies K2's parity
clause, so K3 is the stronger test.

### K4. Custodial invariance (the V_L ↔ V_R swap)

h is the custodial singlet V₀ ⊂ Φ = V_L ⊗ V_R; its carrier must be invariant under the swap. Two
realisations of the swap on carriers:
- **K4-mirror** (swap = mirror, i.e. parity on the word): expected **4₁ pass, T(2,8) fail, L10n36 pass**
  (same as K1-h).
- **K4-exchange** (Φ has two tensor factors, carried on the two components; the swap is an
  orientation-preserving symmetry of the link exchanging its components): expected **4₁ fail (one
  component), T(2,8) pass (conjugation by σ₀ in B₂ swaps the strands and fixes σ₀⁸), L10n36 fail
  (components not isotopic: square knot vs unknot).**
- Expected corpus status: **no block on main identifies the custodial swap with either realisation**
  (to be checked by grep).

### Expected overall verdict (preregistered)

- No criterion that rests only on current rulings is decisive by itself; K1 is decisive only once the
  object is fixed.
- Under **K1-h** the survivors of K1 ∩ K2 ∩ K3 are **empty**: K1-h keeps {4₁, L10n36}, K2 removes 4₁,
  K3 removes L10n36. So "the carrier word represents h" contradicts the N12 genus budget.
- Under **K1-H / K1-A₊ with K4-exchange**, **T(2,8) is the unique survivor** of K1–K4.
- The minimal deciding premise is therefore expected to be: *does the carrier word represent the real
  scalar h, or the doublet / bidoublet whose singlet channel is h?*

### Probe expectations (`computations/probes/higgs_carrier_criterion/`)

P1 exponent sums 0, 8 (9 for σ₀⁸σ₁), 0; components 1, 2, 2. P2 Jones polynomials from the braid words by
a Kauffman-bracket state sum, with control 4₁: V = t² − t + 1 − t⁻¹ + t⁻²; bar-symmetric for 4₁ and
L10n36, not for T(2,8). P3 −χ upper bounds from the braid Seifert surface (n − c + … : 4₁ 1, T(2,8) 6) and
lower bounds from the Alexander/Conway degree (tight for 4₁ and T(2,8)); L10n36 taken from the
`n12_l10n36_genus` witness. P4 component knot types: T(2,8) two unknots and the strand swap fixes the
word; L10n36 one component with nontrivial knot type (Alexander polynomial ≠ 1), the other the unknot.
P5 grep of the corpus for an identification of the custodial swap with the mirror or with a component
exchange: expected none.

## Results

Preregistration commit `ec725118e33`. Probe `computations/probes/higgs_carrier_criterion/`
(`higgs_carrier_criterion_probe.py`, output `higgs_carrier_criterion_probe.out.txt`, witness
`higgs-carrier-criterion.witness.json`): **21 / 21 assertions as preregistered**. Lean
`QOU/StandardModel/HiggsCarrierCriterion.lean` (single-file `lean` v4.24.0, exit 0, no `sorry`, axioms ⊆
propext / Classical.choice / Quot.sound; imported in `QOU.lean`).

### Verdict table

| Criterion | 4₁ | T(2,8) | L10n36 | Basis |
|---|---|---|---|---|
| K1-h (carrier word = h, CP-fixed) | pass | **fail** | pass | `scalar_cp_fixed_expSum`, `t28_not_scalar` (exp. sums 0 / 8, 9 / 0, `expSum_candidates`); conjugacy to the mirror for 4₁, L10n36 on main (`fig8_conj_mirror_artin`, `belted_conj_mirror_artin`) |
| K1-h, trace level (bar parity) | pass (V = t² − t + 1 − t⁻¹ + t⁻²) | **fail** (V not bar-symmetric) | pass (V bar-symmetric) | probe P2, Kauffman bracket from the words |
| K1-H (carrier = doublet H, y on weights) | pass | pass | pass | `doublet_never_cp_fixed`: H ≠ H̃ for every word; **silent** |
| K1-Hw (hypercharge read from the word) | fail | pass | fail | exponent sum ≠ 0 only for T(2,8) |
| K1-A₊ (h = bar-even projection) | pass | pass | pass | `HiggsCPReadings.aplus_fixed`; **vacuous** |
| K2 two components | **fail** | pass | pass | probe P1; `fig8_one_orbit`, `data_comps_computed` |
| K3 −χ = 6 (genus budget, H/W = D⁴, parity) | **fail** (−χ = 1, odd) | pass (−χ = 6: braid surface ≤ 6, Alexander span 7 ⇒ ≥ 6) | **fail** (−χ = 4; ≤ 4 in the other orientation) | probe P3; `negChi_fig8`, `genus_budget_forces_three`, `sewing_ratio_forces_negChi`, `negChi_six_iff`, `l10n36_fails_budget` |
| K4-mirror (custodial swap = mirror) | pass | **fail** | pass | same as K1-h |
| K4-exchange (custodial swap = component exchange) | **fail** (one component) | pass (σ₀·σ₀⁸·σ₀⁻¹ = σ₀⁸ and σ₀ swaps the strands; both components unknots) | **fail** (components have Seifert genus 2 and 0: square knot and unknot) | probe P4; `t28_exchange` |
| Corpus fixes the custodial realisation? | — | — | — | **No** (probe P5 grep: no hits; also checked by hand) |

Joint statements (Lean, §4 of the file, on the cited `−χ` and component-type data):
- `no_candidate_h_two_comp_budget`: **no candidate passes K1-h ∧ K2 ∧ K3.**
- `survivors`: K1-h ∧ K2 = {L10n36}; K2 ∧ K3 = {T(2,8)}.
- `t28_unique_K2_K3_K4x`: K2 ∧ K3 ∧ K4-exchange = {T(2,8)}.

### Hits and misses against the preregistration

Every preregistered verdict hit, including the overall verdict (K1-h ∩ K2 ∩ K3 empty; T(2,8) the
unique survivor under K1-H / K1-A₊ with K4-exchange; corpus silent on the custodial realisation).
K4-exchange for L10n36 was not blind (disclosed above); it is now re-derived from knot Floer homology
of each component in this probe.

Deviations, recorded and not edited into the preregistration:
1. Probe code, first run: the Alexander routine multiplied the Burau minor by (1 − t)/(1 − tⁿ), which
   is the formula for the *reduced* Burau matrix; the minor of the unreduced matrix is already Δ. The
   lower bounds happened to come out right because only the numerator span was read. Fixed before the
   recorded run.
2. Probe code: SnapPy's `alexander_polynomial` needs Sage; replaced by `knot_floer_homology` Seifert
   genus per component (crossingless component ⇒ unknot). Same preregistered question (are the
   components isotopic?), different invariant.
3. Not preregistered, extra output: the single-variable Alexander polynomial of L10n36 is 0 (as the
   multivariable one, Knot Atlas), so it gives no lower bound; the `−χ` value stays the cited witness.

### Is any criterion decisive?

No criterion that rests only on current rulings decides alone, and the three that are fully
determined by rulings already on main (K2, K3, and K1 *once its object is fixed*) are **mutually
inconsistent under one reading and decisive under the other**:

- If **the carrier word represents the real scalar h** (K1-h), the rulings on main are inconsistent:
  K1-h keeps {4₁, L10n36}, the N12 two-component rule removes 4₁, and the genus/sewing budget removes
  L10n36. Some ruling would have to give: the budget (then L10n36), or the two-component rule (then
  4₁, which main already calls "the Higgs mass mechanism, not the 125 GeV boson",
  `electroweak-higgs-torus-link-triplet.md`).
- If **the carrier represents the doublet H (or the bidoublet Φ = V_L ⊗ V_R) and h is a channel of it**
  (the A₊ part, or the singlet V₀), K1 is silent or vacuous, and **T(2,8) is the unique survivor** of
  K2 and K3; K4-exchange agrees.

So the choice is **not independent of the rulings once one premise is fixed**. The minimal deciding
premise is:

> *Does the carrier word represent the real scalar h (so it must be its own CP image), or the doublet
> H / bidoublet Φ, whose singlet or bar-even channel is h?*

Physically the second is the standard reading (the Higgs field is a complex doublet; h is its real
neutral component, and only h is CP-self-conjugate). It is also the reading main already uses (H is
the A₊ part of σ₅⁸). Under it, the strict self-conjugacy argument against T(2,8) of the 2026-12-18
follow-on (R1, R2, R8) is applied to the wrong object.

### Literature

- Higgs doublet, its conjugate H̃ = iσ₂H*, h as the real neutral component: Weinberg, *The Quantum
  Theory of Fields* II, §21.3; Peskin–Schroeder ch. 20.
- Custodial symmetry, Φ = (H̃, H) as an SU(2)_L × SU(2)_R bidoublet, singlet h: Sikivie, Susskind,
  Voloshin, Zakharov, Nucl. Phys. B173 (1980) 189.
- Seifert surfaces of closed braids and torus links: Burde–Zieschang, *Knots*, ch. 7; Rolfsen ch. 5;
  Alexander-degree bound: Crowell (1963), Murasugi (1996) ch. 7. Jones and the mirror: Jones, Ann. Math.
  126 (1987); Kauffman, Topology 26 (1987) (bracket state sum).
- Knot Floer homology detects genus: Ozsváth–Szabó, Geom. Topol. 8 (2004) 311.
- Link symmetries and component exchange: Kawauchi, *A Survey of Knot Theory* (1996); Henry–Weeks,
  J. Knot Theory Ramif. 1 (1992); LinkInfo (Cha–Livingston, linkinfo.sitehost.iu.edu) for L10n36
  data (not re-fetched this session; components recomputed).
- Prior corpus work: `docs/audits/2026-12-12-n12-carrier-reduces-to-two-components.md`;
  `docs/audits/2026-12-15-n12-higgs-slot-swap-test.md`; the 2026-12-18 follow-on note
  (project file `n12-electroweak-attack-2026-12-18/followon-higgs-qou-4tee.md`) and
  `HiggsCPReadings.lean`, `HiggsCPSymmetryTypes.lean`; probe `n12_l10n36_genus`.

### Confidence and limits

- Exponent sums, components, Jones polynomials, T(2,8) −χ: **high** (Lean `decide` / exact).
- L10n36 −χ ≤ 4 in both orientations and its component genera: **high** (HFK, Friedl–Kim lower bounds;
  cited inputs, not formalised).
- K3 assumes N12's W = T(2,4), Z = T(2,6) and the genus-6 budget; if those move, K3 moves.
- The K4 realisations are readings, not corpus statements: nothing on main says how the custodial swap
  acts on a carrier.

### Options for an owner card (no content change applied)

1. *The carrier represents the doublet/bidoublet; h is its singlet (A₊) channel* → T(2,8) stays the
   Higgs carrier; 4₁ stays the mass mechanism; the "Higgs is its own antiparticle" test is applied to
   the A₊ channel, not the word.
2. *The carrier word represents h* → main is inconsistent; choose which ruling gives way: the genus
   budget (L10n36 at −χ = 4, Z's weight) or the two-component rule (4₁).
3. *Keep open* and record the deciding premise above in the N12 row.
