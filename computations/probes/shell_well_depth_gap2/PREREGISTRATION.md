# Gap 2: the shell well depth from the model's own B/A, closure test and heavy RMS (frozen before any run)

Written 2026-12-14, before `shell_well_depth_probe.py` exists. Scope (a): nothing wired, nothing
Derived, no paper block changed, no measured value enters any proof.

## Not blind

The depth window 1.2 to 1.3 E_F for 7 of 7 closures at A = 208 is already published
(`docs/audits/2026-12-06-spin-orbit-yukawa-edge-and-depth.md`). This test is therefore **not
blind**. What is fixed here, before any run, is the depth rule and its inputs, so that the
candidate cannot move after its score is seen.

## What is already known (read before writing)

- The well below is the production shell term (`computations/nuclear_shell_term.py`, owner card
  2026-12-04, "Switch, as a Conditional row"): folded Yukawa, range λ̄_π/2, radius λ̄_π A^(1/3),
  corpus C = −(q₀ − 1), and depth V₀ = E_F + B_pre/A with B_pre the nucleus's own pre-shell
  production binding. So this probe does not propose a new well. It scores the production depth
  rule on the magic-number closure test, which has not been done.
- At depth E_F the folded well scores 6 of 7 at A = 208 (closure probe
  `computations/probes/spin_orbit_yukawa_edge/`); at 1.2 and 1.3 E_F it scores 7 of 7.
- D9 caution (`computations/probes/shell_coulomb_attribution/PREREGISTRATION.md`): at range λ̄_π
  the same kind of depth rule left the well too shallow. The range is fixed at λ̄_π/2 here and
  the λ̄_π case is reported only as a check.
- Back-of-envelope before the run (production witness at 9f35cba12): B_pre/A = 7.632 (⁴⁰Ca),
  7.641 (¹⁰⁰Sn), 7.585 (²⁰⁸Pb) MeV, E_F = 24.09 MeV, so V₀ ≈ 1.31 to 1.32 E_F, just above the
  published window. (An earlier note quoted B/A = 5.18 MeV and 1.215 E_F at A = 208; that is not
  the production B_pre/A, and is not used.)

## Literature

Bohr and Mottelson vol. 1 §2-4 (the flat-bottomed finite well imitates the l² term); Möller and
Nix, folded-Yukawa wells; Brack et al., Rev. Mod. Phys. 44 (1972) 320. The separation-energy
reading of the depth (Fermi level one mean separation energy below zero, V₀ = E_F + B/A) is the
standard Fermi-gas estimate (Bohr and Mottelson vol. 1 §2-1).

## Fixed method

Units ħ²/(m λ̄_π²) = 1 with m = m_p^pred (production, 938.272089 MeV) and λ̄_π the CAL-3 length.
E_F = (1/2)(9π/8)^(2/3) (ρ = 3/(4π λ̄_π³)). Well, solver, ħω(A), l ≤ 12, box R + 6 λ̄_π and the
closure criterion are exactly those of `spin_orbit_yukawa_edge_probe.py` (closure criterion of
PR 12343: the 7 largest gaps with cumulative filling ≤ 184, hits against 2, 8, 20, 28, 50, 82,
126). Grid h = 1/10; h = 1/20 also at A = 40 and 100 as the robustness check (hit counts must
agree, else the case is reported as unresolved).

Depth: V₀ = E_F + B_pre/A, B_pre = B_pred_MeV − B_shell_MeV of the production witness
`computations/mass-table-comprehensive.witness.json` at commit 9f35cba12 (the model's own
pre-shell binding; no AME value). The closure test is one well per A, so one B_pre/A per A is
needed. It is fixed by structure, not by score: the doubly magic nucleus at that A, ⁴⁰Ca,
¹⁰⁰Sn, ²⁰⁸Pb.

Arms:
- **G2a (primary).** Range λ̄_π/2, C = −(q₀ − 1), depth above, A = 40, 100, 208.
- **G2b (sensitivity, not a choice).** As G2a, with the depth from every isobar at that A in the
  production table. Reported: the range of V₀/E_F and the minimum and maximum hits. No isobar is
  picked after the run.
- **G2c (D9 check).** As G2a with range λ̄_π.
- **G2d (control).** As G2a with C = 0.
- **G2e (heavy RMS).** On today's production table (A ≥ 16, measured AME2020 nuclei only), refit
  the D1 four-term smooth basis to B_pred − B_AME with and without B_shell (D13 method). Report
  the heavy-band (A > 40) and light-band detrended RMS both ways. AME is the comparison boundary
  only. The old 10.31 MeV baseline was the radial-placement table (985bae2e9); today's baseline is
  the contact-dependent budget, so both numbers are measured fresh here.

## Predictions

- P1 (G2a, A = 208): 7 of 7 hits.
- P2 (G2a, A = 40 and 100): at most 4 and at most 5 hits (closures above the bound-state count are
  unreachable).
- P3 (G2b): at A = 208 every isobar depth gives at least 6 hits.
- P4 (G2c): range λ̄_π gives fewer hits than G2a at A = 208.
- P5 (G2d): C = 0 gives at most 4 hits at A = 208.
- P6 (G2e): the shell term lowers the heavy-band detrended RMS, by less than 0.5 MeV.

Decision rule. If P1 holds, the result is recorded as: the production depth rule, with no new
constant, lands in the 7/7 window at A = 208, not blind, Conditional on
`CrossingStrandBondRangeHypothesis` and the C premise of `RadialSpinOrbitReductionHypothesis`.
If P1 fails, the depth rule does not close gap 2 and the miss is reported as found. No depth,
range or C is changed after the run.

## Addendum 2026-12-14 (written before any run at c_fcc): H, the same test at the FCC packing density

Owner card tap (21:48Z, thread "Derive the shell well depth"), verbatim option: *"Next: rescore
at the c_fcc density"*. G2 scored the well at c = 1 (radius λ̄_π A^(1/3), ρ = 3/(4π λ̄_π³)).
Gap 3 says the density should come from the FCC cluster, c_fcc = (3/(4π√2))^(1/3)·(3/2) =
0.8292 (geometry, given N48). H repeats G2 with c = c_fcc everywhere the well uses a length:

- radius c_fcc λ̄_π A^(1/3); E_F(c) = E_F(1)/c²; ħω(A) scales as 1/c² (same formula in units
  ħ²/(m c² λ̄_π²)); Yukawa range kept at λ̄_π/2 (the bond range, not a density), so in the
  scaled units μ = 2c; C = −(q₀ − 1) unchanged.
- Depth V₀ = E_F(c) + B_pre(c)/A with the model's own B_pre at that density: the Coulomb term
  moves with the radius, E_C(c) = E_C_corpus · q₀²/c (production Coulomb uses c = q₀²; every
  shape factor is radius-independent), so B_pre(c) = B_pre + E_C_corpus (1 − q₀²/c). Nothing
  else in B_pre is changed; the compensation found in PR 14257 T5 is not re-derived here, and
  the detrend's Coulomb column absorbs a uniform rescaling in the RMS arm.

Arms:
- **H2a (primary).** Closure test, doubly magic reference nuclei, A = 40, 100, 208, h = 1/10
  (and 1/20 at A = 40, 100), depth with the c_fcc Coulomb.
- **H2b.** As H2a with B_pre unchanged (production Coulomb), to separate the density effect from
  the Coulomb effect.
- **H2c (sensitivity).** H2a depth rule over every isobar at A = 208: V₀/E_F range, min/max hits.
- **H2e (heavy RMS).** The production shell term (`ShellTerm`, Kruppa smoothing, h → 0
  extrapolation) with radius, E_F and ħω at c_fcc and depth E_F(c) + B_pre(c)/A; baseline
  B_pre(c). D1 basis refitted with and without the term, A ≥ 16, AME as comparison only.
  Compared with G2e (heavy 11.80 → 10.73 MeV at c = 1).

Predictions (before any run):
- Q1 (H2a, A = 208): at most 6 of 7. Reason: at c_fcc the Coulomb cost lowers B_pre/A to about
  6.3 MeV while E_F rises by 1/c², so V₀ ≈ 1.18 E_F(c), below the c = 1 window.
- Q2 (H2b, A = 208): 7 of 7 (V₀ ≈ 1.22 E_F(c)).
- Q3 (H2e): the shell term lowers the heavy RMS, but by less than the 1.07 MeV it gives at c = 1.

Decision rule as for G2. No depth, range, C or c is changed after the run.

## Addendum 2026-12-14 (written before any run on the re-derived bulk): J, joint score with gap 3

Owner card tap (22:07Z, this thread), verbatim option: *"Wait, then score jointly with gap 3"*.
Input: thread "Re-derive the bulk binding terms", branch `claude/bulk-terms-rederive-2026-12-14`
(PR 14430, head b46d32d82), `computations/probes/bulk_terms_site_geometry/arm-<ARM>.json`. Arm O1
(site-sum Coulomb at spacing (3/2) λ̄_π, Slater exchange, octahedral Turaev–Viro weight j = 1) is
that thread's best candidate and is **not a closed bulk** (heavy nuclei still underbound); arm C0
is production arm_4 with the ball Coulomb. Both are labelled so.

arm_4's B_model already contains its own microscopic terms (sh_d, the E_td closure-table shell
energy; db_def; dpair). The depth must not read a shell energy, so the depth uses the
macroscopic part B_mac = B_model − sh_d − db_def − dpair, read per nucleus by re-running that
branch's `bulk_arms.py` unchanged except for one line that also records (sh_d, db_def, dpair)
(the re-run reproduces B_model exactly; max difference 0.0 MeV, checked before this addendum).

Arms:
- **J1 (primary).** Closure test at c_fcc (as H: radius, E_F, ħω at c_fcc; range λ̄_π/2;
  C = −(q₀ − 1)), depth E_F(c_fcc) + B_mac(O1)/A, doubly magic reference nuclei, A = 40, 100, 208;
  plus the isobar sweep at A = 208.
- **J2.** Closure test at c = 1 with depth E_F(1) + B_mac(C0)/A (production density, production
  arm), A = 40, 100, 208.
- **J3 (RMS).** D1 basis refitted (A ≥ 16, AME as comparison only), heavy (A > 40) and light
  bands, for O1: (i) B_mac alone; (ii) B_mac + the folded-Yukawa shell term at c_fcc (production
  `ShellTerm` scaled as in H, depth from B_mac); (iii) B_model, that is arm_4's own microscopic
  terms. The same three for C0 with the shell term at c = 1.

Predictions (before any run; B_mac/A at O1 is about 8.0 to 8.8 MeV, so V₀ ≈ 1.23 to 1.25 E_F(c)):
- R1 (J1, A = 208): 6 of 7. Reason: at c_fcc the well binds 112 states at every depth in
  1.07–1.22 E_F (H), and a little more depth should not bind 126.
- R2 (J2, A = 208): 7 of 7.
- R3 (J3): on O1, the folded-Yukawa term gives a lower heavy RMS than arm_4's own microscopic
  terms do.

Decision rule as for G2. Nothing is wired; no depth, range, C, c or arm is changed after the run.
