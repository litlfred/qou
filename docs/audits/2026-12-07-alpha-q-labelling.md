# Proton labellings for the α-decay step: results

**Date:** 2026-12-07 · **Scope:** (a) probe only; nothing wired, nothing fitted · **Owner card:** 17:44:16Z, "Both, one preregistration" · **Preregistration:** [`computations/probes/alpha_q_labelling/PREREGISTRATION.md`](../../computations/probes/alpha_q_labelling/PREREGISTRATION.md) (commit 0367e4d74, before any number; Amendment 1 before any arm number) · **Probe:** `probe.py`, `result.json`, `part-*-of-4.json` · **Lean:** [`QOU/Nuclear/AlphaStepLabelling.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaStepLabelling.lean) · **Follows:** [`2026-12-07-alpha-q-structure.md`](2026-12-07-alpha-q-structure.md).

## Literature
Wigner 1937 (SU(4) supermultiplets, the 2p2n quartet as the unit of the symmetry energy); Bragg–Williams 1934 and Kanamori 1966 (ordered and mean-field FCC alloys; L1₀ is the two-sublattice order used by production). No number from them enters.

## Results (2542 nuclides; α: 1051 emitters with measured ⁴He; β⁻: 1009 transitions)

| arm | α median | α signed | α rough | α smooth | β⁻ median | binding mean / median |
|---|---:|---:|---:|---:|---:|---:|
| P production (gate: reproduces `B_pred_MeV` to 9.8e-7 MeV) | 128.4 % | −0.91 | 4.42 | 3.28 | 121.4 % | 5.84 / 5.41 % |
| A quartet core + neutron skin | 183.6 % | −0.55 | 7.19 | 2.85 | 145.2 % | 6.20 / 5.60 % |
| B exact shell average | 202.5 % | +9.28 | 1.32 | 9.18 | 238.5 % | 26.38 / 26.83 % |
| **B2 six-orientation average (comparison arm)** | **99.0 %** | −0.52 | **2.68** | 3.43 | 126.7 % | **5.83 / 5.36 %** |

MeV for signed, rough and smooth (medians of |·| except signed).

**Bars (arms A and B): both fail.** A fails α (183.6 > 90), rough (7.19 > 2.5) and β (145.2 > 126.4); it passes binding. B passes rough (1.32) and fails α, binding and β.

**Predictions:** P-A1 (A rough < 3) failed; P-A2 (A binding within 1 point) held; P-B1 (B rough < 2) held; P-B2 (B signed > +5) held; P-B2arm (B2 cuts the rough part by 20–50 %) held, at 39 %.

**Amendment 1 check** (every 10th nuclide, shell term recomputed on the arm's own pre-shell binding minus the row's): B2 median 0.005 MeV, largest 0.19; A median 3e-7, largest 0.26; B median 0.84, largest 2.05. The amendment does not change any verdict.

## What this says
1. **Disorder is not the cure.** Averaging the labelling inside shells (B) or over all sites (PR #12901's S_A) removes the roughness but raises the mixed-cell count, which costs 9 to 14 MeV of level per α step and 20 points of binding.
2. **Quartets in a core with a neutron skin are worse.** Putting the whole neutron excess outside a 2p2n core makes the skin boundary move with each α step, so the roughness grows (7.2 MeV).
3. **Part of the roughness is an arbitrary orientation.** The production two-sublattice order picks one of six equivalent orientations, and its radial order breaks ties by coordinates. Averaging the six orientations, which keeps the order and only removes the choice, cuts α from 128 % to 99 % and the rough part by 39 %, with binding unchanged (5.84 → 5.83 % mean) and β⁻ 5.3 points worse. It is a comparison arm, so it is not scored against the bar. It points to the next probe: average over the full symmetry orbit of the placement (the point group of the tetrahedral hole acting on the tie-break order as well as the orientation), preregistered.

## Lean (lean-direct against the restored Mathlib oleans; no sorry)
* `alphaStep_isovector`, `alphaStep_add_isovector` ([propext, Quot.sound]): any term in N − Z alone drops out of every α step. So the α error cannot be blamed on the asymmetry or cusp terms; it sits in isoscalar and labelling structure.
* `cls_ne_of_NN`, `tetrahedron_two_protons`, `face_of_quartet_mixed` ([propext, Classical.choice, Quot.sound]): nearest FCC neighbours lie on different parity sublattices, so under the production two-sublattice labelling every unit tetrahedron is a 2p2n quartet and all its faces are mixed. The production labelling is already a quartet labelling wherever it is complete. Arm A's failure is therefore about where the neutron excess goes, not about quartets.

## Follow-up: the full symmetry orbit (owner card 18:38:28Z)
**Preregistration:** [`computations/probes/alpha_q_symmetry/PREREGISTRATION.md`](../../computations/probes/alpha_q_symmetry/PREREGISTRATION.md) (before any number) · **Probe:** `computations/probes/alpha_q_symmetry/probe.py`, `result.json`.

Arm S averages the strong part over the 24 tie-break orderings (T_d of the tetrahedral hole acting on the tie-break key) times the 6 sublattice orientations, 144 placements per nuclide. Gates: P reproduces `B_pred_MeV` to 9.8e-7 MeV; B2 reproduces the labelling probe's B2 exactly.

**Result: S equals B2 on every nuclide** (every reported median agrees to all printed digits): α 99.0 %, rough 2.68 MeV, binding mean 5.83 %, β⁻ 126.7 %. Each tie-break ordering gives the image of the production placement under its group element (the shells and the contact counts are invariant), so averaging over the group only permutes the orientations. The tie-break is not a separate choice: the orientation is the only arbitrary choice in the production labelling, and B2 is already the symmetric (T_d-invariant) state.

**Bar: fails** on α (99.0 > 90), rough (2.68 > 2.5) and β⁻ (126.7 > 126.4, by 0.3 points); passes binding. **Predictions P-S1, P-S2, P-S3: all held.**

So the symmetric labelling takes α from 128 % to 99 % at no binding cost. That is the most a choice-free relabelling achieves. The remaining 2.7 MeV of roughness and the 3.4 MeV smooth part are not labelling choices. The smooth part is the isoscalar slope the binding thread owns; with a correct Coulomb it is about 9 MeV per step.
