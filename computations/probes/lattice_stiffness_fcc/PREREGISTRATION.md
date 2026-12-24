# Preregistration: quadrupole stiffness of deformed FCC clusters, port-capped arm_4 against raw missing neighbours

**Date:** 2026-12-14. Written and pushed before any code for this probe.
**Gap:** gap 1 (derived quadrupole deformation stiffness C₂(A)), structural-gaps dossier items 1A/1C, the
"port-cap non-linearity" risk of dossier §4.4. Diagnostic only: nothing is wired and no PR changes content.
**Follows:** T18 (`computations/probes/deformation_stiffness/t18_beta_min.py`, PR #14423), the proved Bohr–Wheeler
shape factors (PR #14435), the FCC site-sum Coulomb (`coulomb_fcc_site_radii/sitesum.py`, this branch's base).
**Named choices used:** N46/N48 (FCC placement), N47 (d = (3/2)λ̄_π, Coulomb spread a = λ̄_π/2), N49 (nearest-neighbour
contacts), the three-strand port cap (conj:three-strand-port-cap, a conjecture). CAL-3 (λ̄_π) for the Coulomb scale.

## Question

arm_4's bulk binding is `a_vol·A − a_surf·A^(2/3)`, with a_vol and a_surf read off its own port-capped tet-oct bond
functional on spherical FCC clusters (the TFCG complex of `unified_bstarstar_joint_probe.build_tfcg_oct_complex`).
Its deformation term uses the continuum Bohr–Wheeler shape factors. Does that bond functional itself respond to a
quadrupole deformation of the cluster the way a surface energy should? Or does the port cap (each nucleon hands out
at most three bonds' worth of share) absorb the missing neighbours, so the surface energy has no curvature?

Compare, on the same deformed clusters:

1. **Raw missing-neighbour count** M_raw(C) = 12A − 2E(C), E the nearest-neighbour edges inside C.
2. **Port-capped arm_4 bond energy** B_arm4(C), the production functional evaluated on C (below).
3. Two cap diagnostics, to say where any difference comes from:
   * M_port(C) = Σ_v (3 − min(3, deg v)), the narrowed port-cap statement (total share min(3, d));
   * M_gm(C) = 3A − 2·Σ_e √(s_u s_v), s_v = min(1, 3/deg v), the geometric-mean edge capacity deficit.
4. **Missing tetrahedra** M_tet(C) = 8A − 4T(C), T the unit tetrahedra inside C (the tetrahedral cavity count).
5. **Site-sum Coulomb** S(C) = Σ_{i<j} V(r_ij), `sitesum` kernel, arm D2·Y½ (d = (3/2)λ̄_π, a = λ̄_π/2).

and resolve each by the symmetry axis n ∈ ⟨100⟩, ⟨110⟩, ⟨111⟩.

## Clusters (fixed now)

* **Shape.** R(θ) = R₀(1 + α₀ + α₂P₂(cos θ)), α₂ = β·√(5/4π) (so α₂P₂ = βY₂₀), α₀ = −α₂²/5 (volume conservation,
  matching PR #14435 and T18). θ is the angle to the axis n.
* **Selection.** C_A(β, u, n) = the A lattice sites x ∈ Λ_FCC = {x ∈ ℤ³ : x₁+x₂+x₃ even} with the smallest
  f(x) = |x − u| / (1 + α₀ + α₂P₂(cos θ_{x−u})), ties broken by (x₁, x₂, x₃) lexicographically. Rank selection
  holds |C| = A at every (β, u, n). (Rank selection makes α₀ act only through α₂/(1+α₀), an O(α₂³) shape change.)
* **A and Z.** A = 150, 166, 238 with Z = 62, 68, 92 (¹⁵⁰Sm, ¹⁶⁶Er, ²³⁸U); Z enters only the Coulomb factor
  Z(Z−1)/(A(A−1)) (isospin average, as in `sitesum`).
* **β grid.** 23 points, β = −0.250 … +0.300, step 0.025.
* **Offsets u.** The 4×4×4 Monkhorst–Pack grid u ∈ {0.25, 0.75, 1.25, 1.75}³ on the conventional cube [0, 2)³. The
  set is O_h-invariant modulo 2ℤ³, so axis-resolved averages are cubic-symmetric. Offsets that differ by an FCC
  vector give translated clusters and are computed once.
* **Axes.** n = (0,0,1), (1,1,0)/√2, (1,1,1)/√3. Because the offset average is O_h-invariant, every axis in a class
  gives the same value, so the orientation average is a cubature over the three classes:
  * main: Lebedev 26-point (degree 7, exact for the l = 4 and l = 6 cubic harmonics): weights
    6·(1/21) on ⟨100⟩, 12·(4/105) on ⟨110⟩, 8·(9/280) on ⟨111⟩;
  * check: Lebedev 14-point (degree 5): 6·(1/15) on ⟨100⟩, 8·(3/40) on ⟨111⟩.

## arm_4 bond functional on a deformed cluster

The production code is imported, not copied: `build_tfcg_oct_complex`, `group_td_stars`,
`precompute_incident_star_polynomials`, `eval_poly_continuous` from `unified_bstarstar_joint_probe`, and the
constants b_pair, b_like, w_face, w_tet, w_hinge, w_oct, z_markov and the edge shares exactly as
`lipkin_nogami_shared_core_qbeta_qalpha_probe.py` builds them. B_arm4(C) = eval_poly_continuous(polys, A/2) +
w_oct·oct_caps_sum, the quantity production divides by A and regresses on A^(−1/3).

* The cluster's sites are listed in order of (2x−1)² + (2y−1)² + (2z−1)² (distance to the tetrahedral hole, as
  production does), then lexicographically, so `group_td_stars` fills protons the production way. This is a
  transplant of production's fill rule to a deformed cluster, named as such.
* **Gate G0 (before any deformation result is read):** at β = 0 and production's closed shells A ∈ {68, 104, 140,
  180, 216, 240, 276, 312}, the production ordering's first A sites give per-nucleon B_arm4/A, and the same linear
  regression on A^(−1/3) reproduces production's a_vol and a_surf (14.76 and 15.93 MeV, to 4 digits). If it does not,
  the run stops and reports the mismatch.

## What is computed

For each functional F and each (A, n): F̄(β) = the mean over offsets. Then:

* **Curvature (numerical differentiation of model output, no measured data).** The preregistered projection of
  F̄(β) − F̄(0) onto (1/2)K₂β² + (1/6)K₃β³ by least squares on the 23-point grid (dossier §4.4), and, as a check,
  the central second differences at h = 0.1 and h = 0.2.
* **Dimensionless stiffness** κ_F = (1/F̄(0))·d²F̄/dα₂² = (4π/5)·K₂/F̄(0). Continuum references, from the proved
  shape factors B_s = 1 + (2/5)α₂², B_C = 1 − (1/5)α₂²: κ = 4/5 for a surface functional, −2/5 for Coulomb.
* For B_arm4 the reference size is production's own surface energy, E_s = a_surf·A^(2/3):
  κ_arm4 = −(1/E_s)·d²B̄_arm4/dα₂² (a loss of binding counts as positive stiffness).
* **Sensitivity ratio** R = κ_arm4 / κ_raw. Reported in three bands, fixed now: R ≥ 0.5 "carries surface stiffness";
  0.1 ≤ R < 0.5 "weak"; R < 0.1 or negative "insensitive (the port cap absorbs the surface)".
* **Anisotropy** Δ = (κ⟨111⟩ − κ⟨100⟩)/κ_avg, and κ⟨110⟩, per functional. Band, fixed now: |Δ| < 0.1 "isotropic at
  this A". Prolate/oblate asymmetry: K₃/K₂.
* **Lattice stiffness in MeV (diagnostic):** C₂^lat = −d²B̄_arm4/dα₂² + Z(Z−1)/(A(A−1))·d²S̄/dα₂², set beside
  (a) Bohr–Wheeler with production's numbers, (4/5)E_s − (2/5)E_C, and (b) the curvature implicit in arm_4's
  `db_def`, which is (y20/2)·c2_bw·β² = (1/2)·c2_bw·α₂², i.e. d²/dα₂² = c2_bw = (2/5)E_s − (1/5)E_C, added to binding.
  The factor 1/2 against (a), and the sign, are reported, not resolved.

## Expectations written now (so a surprise is visible)

* M_port ≡ 0 on every cluster if every site keeps ≥ 3 neighbours (dossier §4.3(a)); then it has no curvature.
* κ_raw lies within ±25 % of 4/5 for all three A (lattice surface plus O(A^(−1/3)) edge terms).
* No expectation is written for κ_arm4: that is the question.

## What does not enter

No measured nuclear value (no AME, no B(E2), no β₂ table) enters any number here; nothing is tuned; no result is
compared with data. a_vol and a_surf are production's own model numbers. No Lean, no content block, nothing wired.

## Addendum 1 (2026-12-14, before any deformation result was computed)

* B_arm4 is not invariant under every FCC translation: its proton fill is pinned to the hole (1/2, 1/2, 1/2) and
  to the p/n sublattice classes, and a translation by (1, 0, 1) swaps those classes. So all 64 offsets are
  computed for every functional; none is merged as "the same cluster translated".
* Gate G0 also checks that the selection rule at u = (1/2, 1/2, 1/2), β = 0 returns production's own site sets at
  its closed shells (G0b). G0 and G0b passed: a_vol = 14.760050, a_surf = 15.926586.
* Runtime arithmetic for B_arm4 is mpmath at 30 digits (production uses 95); the gate agrees to the quoted digits.

## Addendum 2 (2026-12-14, after the 4³ results, before the 8³ run)

The 4³ run left the bond curvatures unresolved (RESULTS.md, item 3). Rerun everything unchanged except the
offsets: the 8³ grid u ∈ {(i + 1/2)/4 : i = 0…7}³ on [0, 2)³ (`PROBE_MP=8`, still O_h-invariant mod 2ℤ³).
Decision rule, fixed now: for B_arm4 and M_raw, compare the post-hoc κ standard error (uncertainty.py) at 8³ with 4³.
If the averaged error falls by a factor ≥ 2 (≈ √8 expected for independent cubature noise), the scatter was cubature
noise; if it falls by < 1.4, it is shell structure of the clusters and a finer average will not give a smooth C₂(A).
Between the two: "mixed".
