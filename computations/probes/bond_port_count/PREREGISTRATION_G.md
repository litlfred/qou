# Pairing strength G from the like-pair bond (qou-r6r0), preregistered 2026-12-05 before scoring

Diagnostic only (scope a); nothing wired. Coordinated with the binding thread (it works asymmetry/pairing
placement on the charge-symmetric base); this is a magnitude test of one derived candidate, not a placement.

## Literature first
Seniority / constant-G pairing (Racah; Kerman 1961; Bohr-Mottelson vol. 1 sec. 2-3): half-filled shell of
pair-degeneracy Omega has BCS gap Delta = G*Omega/2. The delta-force pair matrix element in oscillator
orbits is G_nl = V0 * F_nl/(4 pi) * (2j+1)/2-type overlap (Brussaard-Glaudemans, Shell-model applications
in nuclear spectroscopy, ch. 2); empirically G ~ 25/A MeV (Bohr-Mottelson), Delta ~ 12/sqrt(A) (no corpus use,
comparison boundary only). Light-band reading: Satula et al. 1998 (nucl-th/9804060) say odd-even filters mix in
mean-field spacing, so a pure pairing Delta should land BELOW the AME Delta3 there; heavy band is cleaner.
Corpus negatives read: no pairing term in production (r6r0), T=1 interface P is a Reading (PR 11746),
gap slope -0.220 outside [-0.40,-0.25] (PR 11277), D17 level spacing alone gives eps/2 0.59 MeV.

## Candidate (no free parameter)
Contact pair force of strength V0 = b_like * (4 pi/3) (lbar_pi/2)^3, with b_like = b_pair * w_like_ratio from the
production evaluator (the like-pair bond, a corpus quantity), and range lbar_pi/2 = hbar c/(2 m_pi c^2), the
corpus crossing-strand bond range. Oscillator length from the corpus radius-law A*hbar*omega = 59, 56, 53 MeV at
A = 40, 100, 208 (PR 11277), b^2 = (hbar c)^2/(m_N c^2 hbar omega).
J=0 pair matrix element of orbit (n,l,j): G_nlj = V0 (2j+1)/(8 pi... ) F_nl/(... ): implemented as
G_nlj = V0 * (2j+1)/2 * F_nl / (4 pi), F_nl = integral R_nl^4 r^2 dr.
Shell-averaged G = mean over orbits of the valence major shell; Omega = (N+1)(N+2)/2 pair states
(valence shell N = 3, 4, 5 at A = 56, 100, 208); Delta_pred = G * Omega / 2.

## Measured comparison (boundary only)
AME2020 Delta3 = (-1)^N (2B(N) - B(N+1) - B(N-1))/2, median over nuclei with A in +-10 % of 56, 100, 208 and
N odd or Z odd values separately.

## Judgement (fixed now)
PASS iff |Delta_pred/Delta_AME - 1| < 0.5 at ALL three A (heavy tolerance; scale test only) AND the log slope of
Delta_pred over A=56..208 lies in [-0.40, -0.25]. Otherwise FAIL. No re-choice of range, V0 or shell afterwards.

## Run 1 (mis-specified input) and amendment, written before run 2
Run 1 (`g_probe.out.txt` before overwrite is kept as `g_probe_run1.out.txt`) used hbar*omega = (A*hbar*omega)/A with
"A*hbar*omega = 59, 56, 53 MeV" from the PR 11277 note. That note's 59/56/53 is A*d (level SPACING times A), not an
oscillator energy; the input was misread and gave hbar*omega ~ 1 MeV (b ~ 6-13 fm). Delta_pred came out 1e-3 of AME,
slope -1.08, FAIL, but the run measures my error, not the candidate.
Amendment (fixed now, before run 2): oscillator length from the corpus radius law R = lbar_pi A^(1/3) (D7 square well
radius), matching the HO mean square radius of the A-nucleon filled-shell state (capacity 2(N+1)(N+2) per major
shell N, last shell partially filled) to the uniform-sphere value (3/5) R^2:
b^2 * (1/A) * sum_N occ_N (N + 3/2) = (3/5) R^2. Everything else (V0, range, Omega, judgement) unchanged.

## Run 2 result (`python3 -I g_probe.py`, `g_probe.out.txt`): FAIL
hbar*omega 8.10 / 6.58 / 5.08 MeV at A = 56 / 100 / 208 (radius law; within ~25 % of the textbook 41 A^(-1/3)
only as a comparison). G = 0.0090 / 0.0064 / 0.0042 MeV; Delta_pred = 0.045 / 0.048 / 0.044 MeV against AME
Delta3 medians 0.914 / 0.924 / 0.750 MeV (ratios 0.049 / 0.052 / 0.058; all fail |ratio-1| < 0.5); log slope
-0.024, outside [-0.40, -0.25]. Comparison boundary only: textbook G ~ 25/A = 0.45 / 0.25 / 0.12 MeV.
Reading (scope a): a contact force carrying the like-pair bond b_like = 1.80 MeV over the bond volume
(4 pi/3)(lbar_pi/2)^3 is ~20x too weak and has the wrong A-dependence (flat, because the oscillator-volume
dilution is offset by the shell-degeneracy growth). The roughly 20x gap is not a recognisable corpus number
and is NOT chased. G stays underived; r6r0 open. Nothing wired.
