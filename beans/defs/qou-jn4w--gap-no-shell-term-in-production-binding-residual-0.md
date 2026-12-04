---
# qou-jn4w
title: 'GAP: no shell term in production binding (residual ~ -0.6 MeV per unit distance to magic)'
status: in-progress
type: task
created_at: 2026-12-04T06:50:22Z
updated_at: 2026-12-04T10:10:00Z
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
