# One binding model for light and heavy nuclei (accuracy target 5)

Date 2026-12-29. Scope (a): a probe result, nothing wired, no content block changed.
Probe: `computations/nuclear/light_heavy_one_model_probe.py`.
Witness: `computations/nuclear/light-heavy-one-model.witness.json`.
Preregistration (pushed before the probe was written):
`computations/nuclear/PREREGISTRATION_light_heavy_one_model.md`.

## Question

The wave-2 binding producer `wave2_cm_recoil_bohr_wheeler_2548_probe.py`
(arm 2) scores the heavy band at 0.076 % but the light band (A 5–16) at 29.6 %,
where the no-recoil baseline gave 8.4 %. Target 5 asks for one model that does
not trade the light band for the heavy band.

## Literature first

- Hafstad and Teller, Phys. Rev. 54, 681 (1938): alpha-cluster bond counting;
  light-nucleus binding is carried by the count of alpha cells and inter-alpha bonds.
- Lu, Li, Elhatisari, Lee, Epelbaum, Meißner, PLB 797, 134863 (2019),
  arXiv:1812.10928: one SU(4) interaction with four parameters reproduces 3H to
  48Ca, with 16O off by 4 %. Nearest published "one model, light and heavy";
  its locality term is what carries the light end.
- Elhatisari et al., PRL 117, 132501 (2016), arXiv:1602.04539: alpha-alpha
  binding is sensitive to the locality of the interaction.
- Bender, Rutz, Reinhard, Maruhn, EPJA 7, 467 (2000): the centre-of-mass
  correction; `(3/4)ħω` is the harmonic-oscillator estimate and is known to be
  wrong in size at small A, where the projected correction differs.

The CM-correction paper is the one that bears directly on the diagnosis below.

## Diagnosis

The light-band collapse is the CM recoil term `-(3/4)ħω₀(A)`,
`ħω₀ = 43.23·A^{-1/3}` MeV: −19.0 MeV at A = 5, −12.9 MeV at A = 16, about
−5 MeV at A ≈ 200. The same term carries the heavy gain. The exact small-A
table (A ≤ 4) skips it, so the producer applies two different rules across A.

## Arms and results

Medians of |relative error| per band. Comparison boundary: AME2020; nothing
measured enters the arms.

| arm | rule | A 5–16 | A 17–56 | A 57–150 | A 151–270 | all | Q_β | Q_α |
|---|---|---|---|---|---|---|---|---|
| L0 | arm 2 reproduction | 29.55 | 2.342 | 0.121 | 0.0762 | 0.115 | 19.6 | 15.2 |
| L1 | no recoil | 8.29 | 1.011 | 0.645 | 0.390 | 0.508 | 19.6 | 15.3 |
| L2 | recoil at every A | 31.12 | 2.342 | 0.121 | 0.0762 | 0.115 | 19.6 | 428.5 |
| L3 | three-term projection over all closures, no recoil | **6.02** | 0.787 | 0.445 | 0.209 | 0.361 | 18.6 | 15.1 |
| L4 | L3 + recoil | 19.26 | 3.030 | 1.220 | 0.301 | 0.948 | 18.6 | 15.5 |
| L5 | two-term projection over all closures, no recoil | 10.68 | 6.659 | 1.222 | 1.343 | 1.488 | 20.3 | 39.5 |
| X6 | four-term projection, all closures (exploratory) | 4.77 | 0.764 | 0.107 | 0.209 | 0.181 | 19.0 | 14.3 |
| X7 | three-term projection, A ≥ 68 closures (exploratory) | 61.3 | 10.53 | 0.496 | 0.428 | 0.519 | 20.7 | 14.5 |

X6 and X7 were added after the preregistered run, as robustness checks on L3.
They are not preregistered and carry no prediction.

## Preregistered predictions

| id | prediction | outcome |
|---|---|---|
| P0 | L0 reproduces arm 2 | holds |
| P1 | L1 light ≤ 10 %, heavy ≥ 0.20 % | holds |
| P2 | L2 light > 50 % | **fails** (31.1 %): the median is set by A 5–16, and 4He's collapse moves only Q_α |
| P3 | L3 light at least 1 pt below L1, heavy within ±0.05 pt | **fails**: light improves 2.3 pt but heavy improves 0.18 pt, outside the band |
| P4 | some arm: light ≤ 10, heavy ≤ 0.12, all ≤ 0.20 | **fails**: no arm |
| P5 | no arm brings Q_β below 13 % | holds |

## What this shows

1. The trade is one term. The recoil `-(3/4)ħω₀` buys heavy accuracy and costs
   light accuracy, and it is not applied at A ≤ 4. Applying it everywhere (L2)
   keeps the light band bad and wrecks 4He (Q_α 428 %).
2. Projecting the smooth channel counts with three terms over all closures,
   A ≥ 4, instead of over A ≥ 68 (L3) improves light and heavy together
   against the no-recoil rule. It is the best single rule among the
   preregistered arms, but its heavy band (0.21 %) is still worse than arm 2.
3. No preregistered arm meets the target. Target 5 stays open.
4. Red team. L3's gain may come from letting the projection see the light
   closures it is then scored on: the projection is not fitted to AME, but it
   is fitted to the exact ball counts at the same A. X7 (same order, heavy
   closures only) is much worse at light A, which says the gain is in the
   closure set, not the order. X6's lower all-band median (0.18 %) is
   exploratory, unregistered, and a fourth term in a polynomial in A^{-1/3}
   is the kind of extra freedom the anti-fit rule warns against; do not read
   it as a result until it is preregistered and has a derived reason.
5. What a derived fix would look like: a recoil term that follows from the
   bond model itself and is used at every A including A ≤ 4 (the projected
   CM correction of Bender et al. rather than `(3/4)ħω`), or an explicit alpha
   (quartet) cell term in place of the smooth projection at light A, as the
   accuracy-map thread proposes. Neither is derived here.

Scope (a): these are scope-limited negatives about these arms. No ingredient is
excluded. Nothing is wired; ACCURACY.md and the scorecard are unchanged.

## Constraints from PR 21588 (merged the same day)

`docs/audits/2026-12-29-term-completeness-by-sector.md` says a many-body term
sits at one (sector, connected cluster) once, given additivity over sectors and
over separated bodies. A smooth projection in powers of A^{-1/3} (L3, X6) is not
written in that form, so before any arm here could become a Conditional row its
terms would need to be read as cluster terms (volume, surface, curvature of the
FCC ball). The same PR says the bond is isospin-symmetric only at q = 1, which
bears on the symmetry term `kin`, not on the recoil diagnosis above.

## Step 2: the recoil derived for every A (owner choice 2026-12-29)

Preregistration `computations/nuclear/PREREGISTRATION_oscillator_recoil_every_a.md`
(pushed before the probe). Lean
`folio/quantum-observable-universe/lean/QOU/Nuclear/OscillatorRecoilShellSum.lean`:
closed-shell identities `3A(K) = 2K(K+1)(K+2)`, `2S(K) = K(K+1)²(K+2)`, sorry-free
(lean-direct exit 0 on Lean 4.35.0 against the `mathlib-v4-35-0` cache; axioms
`propext`, `Classical.choice`, `Quot.sound`); class `OscillatorRecoil` (virial plus
`4E_cm = 3ħω`) has no instance. Probe `oscillator_recoil_every_a_probe.py`, witness
`oscillator-recoil-every-a.witness.json`.

**Derivation.** The producer's `ħω = hw_bm_pref·A^{-1/3}` is the large-A limit of the
oscillator virial relation `ħω·A·⟨r²⟩ = (ħ²/m)·S(A)`, `S(A)` the summed quanta of A
nucleons in filled shells; the probe checks the limit (ratio 1.0132 at A = 208 equals
S/S_asym). Lab reading uses S, intrinsic reading S − 3/2. Both are applied at every
A ≥ 2, exact rows included; the shell term keeps its ħω.

| arm | A 2–16 | A 17–56 | A 57–150 | A 151–270 | all | B(2H) | B(4He) |
|---|---|---|---|---|---|---|---|
| R0 no recoil | 8.29 | 1.011 | 0.645 | 0.390 | 0.508 | 2.653 | 28.44 |
| R1 lab, every A | 32.69 | 2.468 | 0.128 | 0.0771 | 0.116 | −33.03 | 5.96 |
| R2 intrinsic, every A | 31.70 | 2.419 | 0.127 | 0.0773 | 0.116 | −15.19 | 11.58 |
| R3 R2 + three-term projection | 21.02 | 3.136 | 1.238 | 0.307 | 0.956 | −15.19 | 11.58 |
| arm 2 (reference) | 29.55 | 2.342 | 0.121 | 0.0762 | 0.115 | 2.653 | 28.44 |

AME2020 at the comparison boundary: B(2H) 2.2246, B(4He) 28.296 MeV.

All six preregistered predictions hold (Q0–Q5): the derived recoil is the size the
producer assumed at light A (intrinsic ratio 0.95–1.06 at A 5–16), it leaves the light
band above 25 %, it reproduces arm 2's heavy band to 0.002 pt, no arm meets target 5,
and applied consistently it unbinds the deuteron (−15.2 MeV) and cuts 4He to 11.6 MeV.

**Reading.** An oscillator recoil is the spurious centre-of-mass part of a mean-field
kinetic energy. The bond model has no mean-field kinetic energy for it to be removed
from: its strong part is contact energies, and its small-A rows, which carry no kinetic
term, come out right (2H +19 %, 4He +0.5 %). A recoil derived for every A is therefore
not a term this model can carry, and the producer's use of it at A ≥ 5 only is a
second rule, not a derivation. Arm 2's heavy gain is real as a number, but the term
that produces it, about `−32.4·A^{-1/3}` MeV, is standing in for something the
recoil-free model lacks at heavy A (heavy band 0.39 % without it). Scope (a): this
excludes the oscillator recoil as the way to join the bands in this model; it does
not exclude a centre-of-mass correction in a model that has a kinetic term.

## Step 3: the quartet (alpha) cell computed explicitly (backup option)

Preregistration `computations/nuclear/PREREGISTRATION_quartet_cell_explicit.md` (pushed
first). Probe `quartet_cell_explicit_probe.py`, witness `quartet-cell-explicit.witness.json`.
Proposal from the accuracy map §6: light nuclei sit below saturation, where the 4-strand
quartet cell dominates, so computing it explicitly should help light without moving heavy.
"Explicitly" = the exact tetrahedron-channel count `St_tot` on the A-site FCC ball in the
producer's own site ordering, in place of the smooth projection; no recoil.

| arm | exact channels | A 2–16 | A 17–56 | A 57–150 | A 151–270 | all |
|---|---|---|---|---|---|---|
| E0 smooth (= L1) | none | 8.29 | 1.011 | 0.645 | 0.390 | 0.508 |
| E1 | quartet only, A ≤ 16 | 9.89 | 1.011 | 0.645 | 0.390 | 0.508 |
| E2 | all six, A ≤ 16 | 6.48 | 1.011 | 0.645 | 0.390 | 0.508 |
| E3 | all six, A ≤ 44 | 6.48 | 1.519 | 0.645 | 0.390 | 0.514 |
| E4 | quartet only, A ≤ 44 | 9.89 | 1.113 | 0.645 | 0.390 | 0.510 |

Predictions: F1 (heavy unchanged), F2 (E2 light down ≥ 1 pt) and F4 (no arm meets target)
hold. **F3 fails**: the quartet cell alone makes the light band worse (8.29 → 9.89 %); the
1.8 pt gain of E2 comes from the other channels taken exactly together. **F5 fails**: exact
counts through A = 44 worsen the A 17–56 band (1.011 → 1.519 %).

**Reading.** In this model the quartet cell does not dominate light nuclei; the light
band prefers the whole exact cluster sum (as L3 did through the projection), and the
quartet channel on its own over-binds. Scope (a): this is the tetrahedron channel with the
producer's weight `w_tet` and isospin factor `uc²`; an alpha cell with its own derived
energy (Hafstad–Teller style, 2p2n labels placed explicitly) is not tested here, and the
placement at non-closure A is the producer's ordering only. The heavy band (0.39 % without
recoil) still has no term.

## Step 4: the shape of the heavy error with no recoil (owner choice "Find the missing heavy term")

Diagnostic only: `computations/nuclear/heavy_residual_shape_diagnostic.py`, witness
`heavy-residual-shape-diagnostic.witness.json`. Signed residual `B_model − B_AME` of the
recoil-free arm L1 (positive = over-bound), mean per band in MeV:

| A | 5–8 | 9–12 | 13–16 | 17–24 | 25–39 | 40–56 | 57–99 | 100–149 | 150–199 | 200–239 | 240–299 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| mean | −6.65 | −6.15 | −2.50 | −1.08 | +1.37 | +4.73 | +5.89 | +6.07 | +5.63 | +5.35 | +3.47 |

At A ≥ 150, by neutron excess I = (N−Z)/A: +6.16 (I < 0.12), +6.33, +4.34, +4.85 (I ≥ 0.22).

**What the heavy error is.** Above A ≈ 50 the recoil-free model over-binds by a nearly
constant 5.4–6.1 MeV, flat in A up to 240 and weakly dependent on neutron excess. That is
the size and sign the recoil supplied at heavy A (−(3/4)ħω ≈ −6.7 at A = 100, −5.3 at
A = 200), which is why arm 2 scored well there. Light nuclei have the opposite sign
(−6.6 MeV, under-bound), which no single constant can fix; the light side is the one the
exact cluster counts (E2, L3) already repair.

**Literature.** A constant total-energy term is the A^0 order of the leptodermous
expansion (volume A, surface A^{2/3}, curvature A^{1/3}, constant A^0). In the droplet
model of Myers and Swiatecki the A^0 term is the Gaussian-curvature term; by Gauss–Bonnet
the integral of the Gaussian curvature over a closed surface is 2π times its Euler
characteristic, so for any ball-shaped nucleus it is the same number at every A. Mass
models such as the FRDM (Möller, Nix, Myers, Swiatecki, ADNDT 59, 185, 1995) carry such a
constant term as a fitted parameter. The producer's projection A(c0 − c1 A^{-1/3}) stops
at the surface order, so it has no A^0 term by construction.

**The model's own closure energies cannot fix it.** Fitting the exact closure energies
(A = 68 … 340, uniform isospin) with 2, 3 and 4 leptodermous terms leaves closure
residuals of 58, 54 and 50 MeV, and the four-term constant comes out at −1015 MeV: the
lattice-shell scatter of the closures is ten times larger than the 6 MeV being sought, so
a fit cannot separate it. A derived A^0 term would have to come from topology (the Euler
characteristic of the ball's cell complex), not from fitting the closures.

## Step 4b: is the constant term topological? (owner card "Derive it from the Euler characteristic")

**Question.** Gauss–Bonnet makes a curvature integral over a closed surface equal to 2π times
its Euler characteristic, so in the droplet model the A^0 term is the same for every
ball-shaped nucleus. Does the bond model inherit that, so that the constant could be derived
rather than fitted?

**Method, no measured value used.** `computations/nuclear/euler_constant_term_probe.py`
(witness `euler-constant-term.witness.json`) counts the producer's six channel sums
exactly, with its own evaluator, on five convex FCC shapes dilated by t: octahedra about a
hole and about a site, a cube, a cuboctahedron, and a tetrahedron. Per parity class of t it
fits the exact cubic and checks it on held-out t (residual below 1e-40 from t = 3–5). It then
reads off the constant term of the energy in powers of A^{1/3} with
`C = f0 − e3 r/a3 − 2 f2 p/(3 a3)`. That formula is proved, with exact remainders, in
`QOU/Nuclear/LeptodermousConstantTerm.lean` (`cubic_inversion`, `cubic_constant_term`,
`constant_coeff_eq`; ring-first over any commutative ring with every denominator cleared; lean-direct exit 0; axioms propext, Quot.sound). The
verdict rule, written into the script before it was committed, was: the term is
topological only if it agrees across shapes to 1e-6 MeV.

**Ordering disclosure.** The shape table was first computed in scratch, before this rule was
written down. No AME value was read at any stage, and the rule could not be scored against
data. The verdict does not depend on the threshold.

| shape | constant term C_E (MeV) |
|---|---|
| octahedron about a hole | +7.218 |
| octahedron about a site | +3.880 |
| cube, even / odd t | −9.883 / +5.879 |
| cuboctahedron, even / odd t | −12.122 / −14.366 |
| tetrahedron | −6.828 |

The volume coefficient (16.1345 MeV per nucleon) is identical for all of them, as it must be.
The raw Euler characteristic V − E + F − T − O is exactly 1 for every shape at every t.

**Verdict (scope b, with the invariant cited).** The topology holds, but the energy does not
inherit it. The constant term spans 21.6 MeV across shapes and even between the parities of
one shape. A cell sum's constant term is topological only when its weights are an Euler
combination (equal magnitude, alternating sign over cell dimension). The bond weights
(b_like, b_pn, w_face, w_tet, w_oct, hinges) are not one, so the remainder depends on how
many corners, edges and facets of each local type the shape has. In this model the A^0 term
is a property of the nuclear shape, not of its topology. It therefore cannot be derived from
the Euler characteristic.

**Selection hazard, recorded rather than used.** The tetrahedron gives −6.83 MeV, close to the
+6 MeV over-binding the heavy band shows. Adopting it would mean picking the shape whose
constant matches the data, which is a fit by selection, so it was not scored. The production
radial fill is none of these shapes. Its own constant is not reachable either, because its
closures are not a dilation family (step 4 found a 50–58 MeV scatter).

**What would make it derivable.** Either a rule that fixes the nuclear shape (the placement
question already open in bean qou-o16c), from which C_E follows exactly by the proved
formula, or a weight structure that makes the cell sum an Euler combination. Neither is in
the corpus.

## Step 5: smoothing the radial fill (backup option, preregistered)

Preregistration `computations/nuclear/PREREGISTRATION_smoothed_constant_term.md` (commit
07d9c02a52, pushed before the run). Probe `smoothed_constant_term_probe.py`, witness
`smoothed-constant-term.witness.json`. The six channel sums were evaluated exactly at every
filling A = 68 … 340 of the production radial fill and fitted per nucleon on
`1, −A^{-1/3}, A^{-2/3}, A^{-1}`. The least squares is over the model's own sums, never over
AME. Metric note: the band figures are medians of |error|, the same metric as steps 1–3. The
preregistration says "mean" for P2, P3 and P5, but its reference values (8.29, 0.508) are
those medians, so the thresholds were applied to medians.

| arm | A 2–16 | 17–56 | 57–150 | 151–270 | all (median) | bound |
|---|---|---|---|---|---|---|
| L1 reference (no recoil) | 8.29 | 1.01 | 0.645 | 0.390 | 0.508 | 2542 |
| S1 smoothed, four-term | 164.5 | 6.84 | 0.854 | 0.343 | 0.607 | 2492 |
| S2 smoothed, three-term (control) | 5.75 | 2.22 | 0.757 | 0.460 | 0.586 | 2542 |
| S3 closures only, four-term (control) | 518 | 33.1 | 0.862 | 0.373 | 0.660 | 2542 |

Total constant term (uniform isospin): S1 −769 MeV; with the window moved to [44, 340],
−892 MeV; to [68, 300], +949 MeV; closures only, +1944 MeV.

**Predictions:** P1 to P5 all failed. **Reading (scope a):** smoothing over every filling
does not make the constant identifiable. Over A^{1/3} from 4.1 to 7.0, the A^0 and A^{1/3}
basis functions are nearly collinear. The fit trades hundreds of MeV between them, and a 6 MeV
constant cannot be resolved. The light band also breaks, because a large constant extrapolated
down to A = 5 dominates there. The one by-product is that the three-term smoothed fit (S2,
curvature with no constant) gives the best light band of any arm so far (5.75 %), at a heavy
cost (0.46 %). This trade is the same one the step-1 three-term arms showed.

**What remains.** The constant is a shape property (step 4b) that no smoothing of the
production fill can pin down. The only route left with no free choice is to derive the shape:
a placement rule (bean qou-o16c), from which the proved formula of
`QOU/Nuclear/LeptodermousConstantTerm.lean` gives the constant exactly.

## Step 6: the model's own equilibrium shape (Wulff), preregistered

Preregistration `computations/nuclear/PREREGISTRATION_wulff_shape_constant.md` (commit
0f34c7f8e7, pushed before scoring). Probe `wulff_shape_constant_probe.py`, witness
`wulff-shape-constant.witness.json`.

**Shape derivation, no data.** At large A the model's ground-state shape is the one with the
least surface energy at fixed volume: the Wulff construction (Wulff 1901; Herring 1951). I
scanned truncated octahedra `|x|+|y|+|z| ≤ 12t, max ≤ λt` and (110) cuts with the producer's
exact sums and weights. The least surface energy is at λ = 8, the regular truncated octahedron.
That is the textbook nearest-neighbour FCC Wulff shape. Its exact per-nucleon expansion is
16.1345 − 18.9220 A^{-1/3} + 1.5982 A^{-2/3} + 3.4133 A^{-1} MeV. The cubics are exact, with
hold-out residual 3e-56. The constant is **+3.41 MeV**, and every shape near the optimum gives
+3.0 to +4.4. That is the opposite sign to the heavy over-binding (+6 MeV).

| arm | A 2–16 | 17–56 | 57–150 | 151–270 | all |
|---|---|---|---|---|---|
| L1 reference (no recoil) | 8.29 | 1.01 | 0.645 | 0.390 | 0.508 |
| W1 = L1 + Wulff constant | 4.77 | 1.88 | 1.02 | 0.616 | 0.806 |
| W2 = full Wulff expansion | 5.96 | 5.03 | 3.96 | 3.68 | 3.82 |

Q1 to Q4 all held as predicted. **Reading (scope a, sign argument).** The derived shape
supplies a constant of the wrong sign. It also has less surface energy than the radial fill's
closures (−18.92 against about −20.2 A^{2/3}), so the full Wulff expansion over-binds every
band by more. Within this bond model, no shape-derived constant removes the heavy
over-binding. Neither did the alternatives tested here: the Euler characteristic (step 4b),
smoothing (step 5) or the equilibrium shape (step 6). The +6 MeV heavy excess is therefore not
a missing leptodermous term of the cell sums. It is something the cell sums do not contain.
Its size and sign match the zero-point or recoil class (−(3/4)ħω, step 2), which the bond model
has no mean-field kinetic energy to supply. One side effect: a positive constant helps the
light band (W1 4.77 %), the same direction the exact light cells already push.

**Target 5 status.** Still open. Six routes have been tested, each preregistered or reported
as a diagnostic, and none supplies the heavy term without a fit. The cleanest
remaining question is a derived kinetic (zero-point) energy for the bond network itself. That
would be a new model ingredient, not a projection term.
