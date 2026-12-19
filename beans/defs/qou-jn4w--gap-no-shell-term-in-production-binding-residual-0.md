---
# qou-jn4w
$schema: bean/1.0.0
title: 'GAP: no shell term in production binding (residual ~ -0.6 MeV per unit distance to magic)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-04T06:50:22Z
updated_at: 2026-12-19T14:40:00Z
parent: qou-v2om
---

Opened from docs/audits/2026-12-04-binding-error-anatomy.md (owner card 2026-12-04, option B: open derivation work). Production B_pred now uses the corpus Coulomb (coulomb_energy_mev), so the residual is visible. Derive from the corpus; textbook coefficients are comparison only and must not be wired. Probe: computations/probes/binding_error_anatomy/. Related: qou-nvoq (A4 pairing = Delta_lambda chirality sign), qou-mgq3 (magic numbers).

## 2026-12-04 attribution (issue #11258, audit docs/audits/2026-12-04-shell-and-coulomb-attribution.md)
Preregistered probe computations/probes/shell_coulomb_attribution/. P1 passed: after a smooth detrend (RMS 388 -> 10.3 MeV), magic nuclei are underbound by 3.5 MeV (Z) and 6.3 MeV (N) against neighbours. P2 failed: derived Coulomb exchange moves Pb208 by -19.6 MeV and mean error 29.73 -> 28.60 %, but the shape is invisible after detrending (cancellation against the strong deficit, not evidence). P3 failed: pure oscillator Strutinsky correction (hbar*omega from lambda_pi, plateau ok) makes both bands worse (closes at 40/70/112). P4 failed: of 8 framing spin-orbit band points (C, D) only one improves the heavy residual; without an l^2 term 50/82/126 never close. Open: derive the spin-orbit strength C and the l^2 coefficient D in units of hbar*omega. Nothing wired. Bean stays open.

## 2026-12-04 — Next 1-2 attempted (spin-orbit C, l² D from the twist): negative

See `qou-frso` entry of the same date and `docs/audits/2026-12-04-spin-orbit-strength-from-twist.md`.
The one reading that fixes C and D together (twist on total J) gives μ = 1, which no strength can
make work; the q₀-scaled D is 4.35× the MHO value. Shell term remains underived; nothing wired.

## 2026-12-04 D5/D6 (PR #11271)
D5: corpus class point C=-(q0-1), D=-(q0-1)/4 gives no supported shell energy (126 unbound, heavy RMS worse). D6: Lean QCentrifugalSign.lean (sorry-free) proves l(l+1) <= [l][l+1]; the q-centrifugal deformation cannot supply D<0 (scope b). Open: D from a radial mechanism, C; shell term still underived.

## 2026-12-04 D7/D8 square-well (sharp surface) shell correction
Preregistered (PREREGISTRATION.md addendum D7/D8), probe square_well_probe.py, PR #11271.
- D7 square well at R = λ̄_π A^{1/3}, no l·s: closes 2,8,18,20,34,40,58,92,132,138; heavy RMS 10.31→18.70. P7 held (scope a).
- D8 + corpus C = −(q₀−1): 28, 50, 82 become minima with no D constant (the flat bottom is the l² term), but 126 stays unbound (+0.70 ħω); heavy RMS 10.31→11.05; ²⁰⁸Pb δB −2.0 MeV. P8 failed.
- Diagnostic C scan −0.06…−0.30 (square_well_c_scan.py): 126 unbound at every C, so it is not the size of C.
- Reading: both radial ends (HO with class D, sharp surface) fail 126 at corpus C; points to a finite surface thickness (Woods–Saxon-like profile), not fixed by the corpus. Nothing wired.

## 2026-12-05 D13 (PR #11756): why the D12a shell energy is ~2× too large
Preregistered (addendum D13, 97e67422b). Width γ 1.0–1.8 ħω: no γ helps the heavy RMS; ²⁰⁸Pb δB moves 26 % (P20 fails narrowly). Same δB on F1 (main) vs radial placement: F1 12.68 → 14.81, s* = −0.83, ²⁰⁸Pb already overbound by 11.1 MeV (double counting); radial 10.31 → 10.25, s* = +0.53 (about 2× large on a shell-free baseline). P21 fails on its magic-underbinding clause. Open: depth rule; whether the shell term should sit on a shell-free macroscopic part (owner question). Audit docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md §D13. Nothing wired.


2026-12-05 (PR #11773, stacks on #11756). D14: depth rule sensitive (V0=E_F gives Pb dB +26.4, RMS 17.98, worse); excess uniform near-closed s* 0.52 vs mid-shell 0.59, so not deformation (P22, P23 fail). D15 (owner option A, FRDM base): refit D1 smooth basis to Bp+dB-Ba; radial heavy RMS 10.31 -> 9.73, Pb208 residual -20.6 -> -6.6, joint s* 0.99 (P24 holds). F1 still double counts (s* -1.44). Next: shell term on a derived shell-free macroscopic part (binding-scale thread's contact-dependent budget). Conditional on CrossingStrandBondRangeHypothesis + C premise. Nothing wired.


2026-12-05 (PR #11773, stacks on #11756). D14: depth rule sensitive (V0=E_F gives Pb dB +26.4, RMS 17.98, worse); excess uniform near-closed s* 0.52 vs mid-shell 0.59, so not deformation (P22, P23 fail). D15 (owner option A, FRDM base): refit D1 smooth basis to Bp+dB-Ba; radial heavy RMS 10.31 -> 9.73, Pb208 residual -20.6 -> -6.6, joint s* 0.99 (P24 holds). F1 still double counts (s* -1.44). Next: run on the binding-scale thread's contact-dependent budget in radial placement (PR #11764, asked for radial version). Conditional on CrossingStrandBondRangeHypothesis + C premise. Nothing wired.


2026-12-05 D16 (PR #11791, replaces #11773). Shell term on the contact-dependent budget (PR #11764, d05fbc7c6): radial (shell-free) budget, refit heavy RMS 12.46 -> 11.58, Pb208 -25.8 -> -11.8, joint s* 1.37 (P25 fails on its [0.75,1.3] window, right direction); layered budget s* -2.15 (P26 holds: layered placement double counts). Raw budget comparison not informative (smooth -134 MeV shortfall). Nothing wired.


2026-12-05 D17 (PR #11809; #11791 merged with D14-D16). Light-band odd-even staggering (pairing thread #11746, 0.84 MeV excess): spherical D12a half-gap eps/2 = 0.59 MeV in A 17-56 vs AME Delta3 even-odd signature 1.24 (N 0.90, Z 1.57): P27 fails low (48 %), 52 % zero gaps (degenerate j; deformation would split). Band fall-off matches (model 2.5x, AME 2.3x; P28 holds). Reading: level spacing supplies ~0.6 MeV with nothing fitted; supports no larger pair bonus. Next candidate: deformed (quadrupole) well for the zero gaps.

2026-12-05 D18 + D19 (issue #11817, PR to follow). D18 deformed well (Lean first: QOU/Nuclear/DeformedShellQuadrupole.lean, sorry-free, class DeformedShellSelectionHypothesis): zero-gap fraction 0.52 -> 0.00, light eps/2 0.59 -> 0.92 MeV (AME 1.24; 52 % of light nuclei at the grid edge, shell-only selection over-deforms); doubly magic stay spherical; rare-earth median beta* 0.35; P29-P31 hold, P32 fails (D15a heavy RMS 9.73 -> 10.08, no derived stiffness). D19 (user: "gaps at N = 50 and 82 need a surface term"): S2n drop G(N) with the strand-pair range lambda_pi/2 (k = 2) is 3.02 / 4.83 MeV at N = 50 / 82 against AME 4.49 / 4.47 (production without shell: -0.76 / -0.28); k = 1 gives none, k = 3 overshoots; so the finite surface in the shell term supplies the gap, no separate surface energy. Fails at N = 20, 28, 126 (126: 8.49 vs 3.63). Conditional on CrossingStrandBondRangeHypothesis, C premise, DeformedShellSelectionHypothesis; nothing wired. Open: derived stiffness, N = 126 overshoot.

## 2026-12-07 — D20, D21: spin-orbit 1/2 against the shell gaps (PR #12646, issue #12642)
D20: halving C kills the N=50/82 S2n gaps (3.02/4.83 → 1.31/2.46 vs AME 4.49/4.47); only N=126 improves (8.49 → 7.31). With 5He favouring C/2, no universal 1/2 (N43). D21: Thomas form (1/r)V' of the corpus well normalised to C in the oscillator limit gives 0.78 C (light 0p) and 1.07–1.17 C (heavy intruders); N=126 worse (9.04). N=126 overshoot remains unexplained; C=0 gives 3.74 there. Audit D20/D21 in docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md. Nothing wired. Also adopted #12423 (framing grading, MirrorOddSpinOrbit restated over CommRing).

- 2026-12-07 (D22, PR 12646): Strutinsky attribution. S_AME(50/82/126) = 2.97/3.58/3.05 MeV; shell term carries 3.79/5.10/4.23 (ratio 1.28/1.43/1.39). S_PROD(126) = 3.97 is a spurious baseline gap. P50–P52 hold; P53 fails at the margin. N43 1/2 recorded as non-universal: issue 12668, PR 12674.

## 2026-12-07 — staffing census (thread "Staff every remaining open gap")
Owner thread 'Close the pairing, shell and spin-orbit gaps' is resolved; PR #12646 found no universal spin-orbit half (N43 stays a premise class). The shell closures and spin-orbit gap (ACCURACY frontier #3) has no live owner; a dedicated thread is requested.

## 2026-12-07 — sign test (issue #12947, PR #12953): the shell term beats zero; scale is the open item
Preregistered (`computations/probes/shell_sign_test/PREREGISTRATION.md`, a844b8821). Detrended on the D1 smooth basis, A >= 16: RMS on magic +-2 (916 nuclides) zero 12.93, production 12.17 (-5.9 %), Kruppa C = -(q0-1) 12.10 (-6.4 %), C/2 13.56 (+4.9 %), C = 0 15.83 (+22 %); off-magic improves too (11.87 -> 10.86). So do NOT demote the shell term to a free datum (gap-status §6.5 decision rule, second branch). Diagnostic s* = 1.40 (term wants to be larger, as D16). Open: scale, N = 126 overshoot; re-run on the site-sum Coulomb baseline after PR #12890. Audit docs/audits/2026-12-07-shell-sign-test.md. Nothing wired.

## 2026-12-07 — scale follow-ups (PR #12953)
Addendum R: s* = 1.41 survives pairing/Wigner/curvature in the detrend. Exploratory: s* 0.17 on magic +-2, 2.03 off-magic, so no single scale; the 1.4 is mid-shell. Addendum D (zero-stiffness deformed arm) stopped for cost (~7 h); D18 M3 already shows s* 0.99 -> 1.57 with deformation. Missing derived object: deformation stiffness. Re-run on site-sum Coulomb after PR #12890.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-v2om` by the owner-approved 2026-11-22 rule (orphans get a topical epic): binding shell GAP; same epic. Old parent: none.
