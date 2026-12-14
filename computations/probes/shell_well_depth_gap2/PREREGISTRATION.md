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
