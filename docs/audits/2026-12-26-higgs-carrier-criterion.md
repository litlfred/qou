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

(Filled in after the preregistration commit.)
