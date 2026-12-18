# Gap 2 findings: the production depth rule scores 7 of 7 at A = 208 (not blind)

Preregistration: `PREREGISTRATION.md`, pushed as 6078d72d7 before the probe existed. Probe
`shell_well_depth_probe.py`, output `result.json`, log `run.log`. Scope (a): nothing wired,
nothing Derived, no paper block changed, no measured value in any proof.

## What was tested

The well is the production shell term (folded Yukawa, range λ̄_π/2, radius λ̄_π A^(1/3),
C = −(q₀ − 1)), with the production depth rule V₀ = E_F + B_pre/A, B_pre the model's own
pre-shell binding (production witness at 9f35cba12; no AME). E_F = 24.086 MeV with m_p^pred.
B_pre/A is 7.63 (⁴⁰Ca), 7.64 (¹⁰⁰Sn), 7.58 (²⁰⁸Pb) MeV, so V₀ ≈ 1.315 E_F. An earlier note
gave 5.18 MeV and 1.215 E_F at A = 208; that is not the production B_pre/A.

Not blind: the 1.2 to 1.3 E_F window was published before this test.

## Results (closure criterion of PR 12343)

| arm | A = 40 | A = 100 | A = 208 |
|---|---|---|---|
| G2a, depth from doubly magic nucleus (V₀/E_F) | 2 of 7 (1.317) | 5 of 7 (1.317) | **7 of 7** (1.315) |
| bound states | 20 | 70 | 138 |
| G2b, every isobar's depth (V₀/E_F range) | 2 to 2 (1.210 to 1.321, 19 isobars) | 5 to 5 (1.167 to 1.333, 41) | **7 to 7** (1.207 to 1.326, 61) |
| G2c, range λ̄_π (D9 range) | 2 | 4 | 6 |
| G2d, C = 0 | 2 | 3 | 3 |

A = 208 closures, G2a: 2, 8, 20, 28, 50, 82, 126. A = 100: 2, 8, 14, 20, 28, 40, 50 (82 and 126
are above the 70 bound states). A = 40: 2, 6, 8, 14, 18 (only 20 bound states, so the 20
closure is the top of the well and the criterion cannot count it). h = 1/10 and h = 1/20 agree
at A = 40 and 100.

Heavy RMS (G2e, D13 method, D1 smooth basis refitted, 2,484 measured nuclei with A ≥ 16,
2,292 with A > 40): heavy-band detrended RMS 11.80 MeV without the shell term, 10.73 MeV with
it (−1.07 MeV); light band 4.26 → 4.53 MeV (+0.28 MeV).

## Predictions versus outcome

P1 (7 of 7 at A = 208): held. P2 (A = 40 ≤ 4, A = 100 ≤ 5): held. P3 (every isobar depth ≥ 6 at
A = 208): held, all 61 give 7. P4 (range λ̄_π worse): held, 6. P5 (C = 0 ≤ 4): held, 3.
P6 (heavy RMS lowered by less than 0.5 MeV): MISSED in the good direction, lowered by 1.07 MeV.

## What this does and does not show

1. With no new constant, the production depth rule lands in the 7/7 window at A = 208. This is
   Conditional on `CrossingStrandBondRangeHypothesis` (range λ̄_π/2) and the C premise of
   `RadialSpinOrbitReductionHypothesis`.
2. The test is weak as a test of the depth. Every isobar's depth from 1.21 to 1.33 E_F gives
   7 of 7, so any depth rule that adds a binding of 5 to 8 MeV per nucleon to E_F passes. The
   discriminating facts are elsewhere: depth E_F alone gives 6 (published), C = 0 gives 3, and
   range λ̄_π gives 6. The l² flattening comes from the well's shape at range λ̄_π/2 together
   with the corpus C, which is what route 1 of gap 2 claims.
3. At A = 40 and 100 the well binds too few states to show the higher closures, so those two
   rows test only the lower closures (2, 8 and, at A = 100, 20, 28, 50).
4. The well tested here is already production's shell term (owner card 2026-12-04). The RMS
   figure is a fresh measurement on today's contact-budget table, not a proposed change.
5. Gap 3 caveat stands: E_F uses ρ = 3/(4π λ̄_π³), that is c = 1. A depth at c = 1 scored here
   is not the same test as one at c_fcc.
6. The C/D = 2 negative result of the single-ribbon reading is untouched: this route gets l²
   from the well's shape, not from q.

## Addendum H: the same test at the FCC packing density c_fcc = 0.8292

Preregistered as addendum H (424cedff4) before any run; probe `shell_well_depth_cfcc_probe.py`,
output `result-cfcc.json`, log `run-cfcc.log`. Radius, E_F (now 35.03 MeV) and ħω taken at c_fcc;
Yukawa range kept at λ̄_π/2; depth E_F(c) + B_pre(c)/A with the Coulomb term moved to c_fcc.

| arm | A = 40 | A = 100 | A = 208 |
|---|---|---|---|
| H2a, c_fcc Coulomb in B_pre (V₀/E_F) | 2 (1.199) | 5 (1.182) | **6** (1.179) |
| H2b, production Coulomb in B_pre (V₀/E_F) | 2 (1.218) | 5 (1.218) | **6** (1.216) |
| bound states | 20 | 58 | 112 |
| H2c, every isobar at A = 208 (V₀/E_F 1.065 to 1.202, 61 isobars) | | | 6 to 6 |

A = 208, H2a closures: 2, 8, 14, 20, 28, 50, 82. The well binds 112 states, so 126 is out of
reach at any of these depths. h = 1/10 and 1/20 agree at A = 40 and 100.

Heavy RMS (H2e, production `ShellTerm` at c_fcc, D1 basis refitted): heavy band 11.80 → 11.02 MeV
(−0.77, against −1.07 at c = 1); light band 4.27 → 7.61 MeV (+3.34, against +0.28 at c = 1).
²⁰⁸Pb shell gain 12.42 MeV (10.50 at c = 1).

Predictions: Q1 (H2a at most 6 at A = 208): held. Q2 (H2b 7 of 7): MISSED, 6; the lost closure
is not a Coulomb effect but the smaller well. Q3 (smaller heavy RMS gain than at c = 1): held.

Reading. In units of the well's own radius, moving c from 1 to c_fcc changes only the edge: the
bond range λ̄_π/2 is fixed, so relative to the radius the edge is 1/c ≈ 1.21 times more diffuse
(μ = 2c), and the well binds 112 rather than 138 states. The 7/7 of G2 therefore depends on
c = 1 as much as on the depth rule: at the density gap 3 prefers, the derived depth rule gives
6 of 7 and a much worse light band. Gap 2 and gap 3 are not separable on this route; a joint
change (the compensating terms of gap 3 route 4, and a sibling thread's finding that the model's
B/A is 0.9 to 1.1 MeV short in the bulk on the site sum) is needed before either is scored alone.
No depth, range, C or c was changed after the run.

## Addendum J: joint score with the re-derived bulk (gap 3)

Preregistered as addendum J (d8b2cbb81) before any run; probe `shell_well_depth_joint_probe.py`,
inputs `bulk-inputs-O1-C0.json` (from `bulk_arms_terms.py`, the bulk-terms branch's `bulk_arms.py`
at b46d32d82 plus one line recording arm_4's sh_d, db_def, dpair; B_model reproduced exactly),
output `result-joint.json`, log `run-joint.log`. Depth from the macroscopic part
B_mac = B_model − sh_d − db_def − dpair. Arm O1 is that thread's best candidate and **not a
closed bulk**; C0 is production arm_4.

Closure test (hits of 7):

| arm | A = 40 | A = 100 | A = 208 |
|---|---|---|---|
| J1: O1 at c_fcc (V₀/E_F) | 2 (1.252) | 5 (1.238) | **6** (1.227), 112 states |
| J1: every isobar at A = 208 (61) | | | 6 to 6 |
| J2: C0 at c = 1 (V₀/E_F) | 2 (1.352) | 5 (1.340) | **7** (1.329), 138 states |

Detrended RMS (D1 basis refitted, A ≥ 16, MeV, heavy A > 40 / light):

| baseline | B_mac alone | B_mac + folded-Yukawa | B_model (arm_4's own sh_d, db_def, dpair) |
|---|---|---|---|
| O1 (well at c_fcc) | 3.07 / 3.84 | 4.36 / 8.25 | **2.00 / 3.30** |
| C0 (well at c = 1) | 2.79 / 3.63 | 3.37 / 5.46 | **2.00 / 3.20** |

Predictions: R1 (O1, 6 of 7): held. R2 (C0, 7 of 7): held. R3 (on O1 the folded-Yukawa term beats
arm_4's own terms): MISSED. It is worse than arm_4's own terms, and worse than no shell term at all,
on both bulks; the light band suffers most.

Reading.
1. The closure result does not depend on the bulk: at c_fcc the well binds 112 states and gives 6 of
   7 whatever the depth (1.07 to 1.25 E_F across H and J); at c = 1 it gives 7 of 7 whatever the
   depth (1.17 to 1.35 E_F across G and J). The density, through the well's radius against the fixed
   bond range, decides the 126 closure; the depth rule does not.
2. As an energy, the folded-Yukawa term does not improve the more accurate arm_4 bulk at either
   density; arm_4's own E_td closure-table shell term with deformation and pairing does (heavy
   2.79 → 2.00 MeV on C0). The earlier RMS gains (G2e, H2e) were on the mass-table-comprehensive
   baseline, whose detrended heavy RMS is about 11.8 MeV, so they measure a much coarser baseline.
3. So on this route the spherical folded-Yukawa well reproduces the magic numbers as integers (at
   c = 1) but is not the better shell energy. Which shell model the deformed and bulk work should
   build on stays the owner choice named in the gap analysis (gap 1, route 4).

## Cross-check from another probe (not run here)

The O_h splitting probe (branch `claude/oh-splitting-probe-2026-12-14`,
`computations/probes/oh_splitting_shell_closures/FINDINGS.md`) imported the G2a well unchanged as
its comparator. It reports that at A = 208 the closures 28 and 50 are spin–orbit partners of one
orbital (1f7/2|1f5/2, 1g9/2|1g7/2), 82 = 3s1/2|1h9/2 and 126 = 3p1/2|1i11/2, with gaps 0.385,
0.495, 0.584 and 0.460 ħω; and that the cubic spread of the FCC cluster multiplets leaves 126
standing at c = 1 but likely fragments it at c_fcc. That is the same density sensitivity as
addenda H and J, reached by a different route.
