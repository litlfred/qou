# Preregistration: BCS level gaps (N51) and the N = 126 preformation factor (N54) from arm_4's own spectrum

Written 2026-12-15 before any run. Issue #14591; beans qou-nk51, qou-nk54. Owner card T1, option A
"Derive gaps and N=126 factor" (2026-12-15 12:01Z). Probe only: nothing in production changes; a
production change needs its own owner card. No fitting, no measured value selects anything.

## What production does

`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, 6-emitter WKB check
(²¹⁰Po, ²¹²Po, ²¹⁴Po, ²²²Rn, ²²⁶Ra, ²³⁸U):

- two-level BCS above ²⁰⁸Pb with gaps (27/26)·E_TD (protons, 2f7/2 Ω=4 → 1h9/2 Ω=5) and
  (33/26)·E_TD (neutrons, 2g9/2 Ω=5 → 1i11/2 Ω=6). These come from the chamber point
  C₁ = (ω, C, D) = (400, 26, 10), not from the arm's own Nilsson point (1, C_K(q₀), 11/500).
- s_bcs = max(4P_p)·max(4P_n), except s_bcs = 1/20 when N = 126 (the two-level set has no neutron
  pair amplitude there: zero valence neutrons).

## Closed form (checked symbolically, sympy, exact)

With the producer's centroid ε(N,l,j) = Nω − D(l(l+1) − N(N+3)/2) − lC (j = l+½) or + (l+1)C
(j = l−½), ω cancels inside a shell and

- ε(1h9/2) − ε(2f7/2) = 9(C − 2D),   ε(1i11/2) − ε(2g9/2) = 11(C − 2D).

At C₁ with C = E_TD/2, D = (10/26)C this gives 27/26 and 33/26 E_TD (consistency check G0).

## Arms (all evaluated; none selected by score)

- **P0** production (C₁ gaps, s = 1/20 at N = 126).
- **G** (N51): same two subshells, gaps 9(C_K − 2D_N)·ħω₀(A) and 11(C_K − 2D_N)·ħω₀(A), with
  ħω₀(A) = hw_bm_pref·A^(−1/3) at the parent A — the arm's own spectrum and scale. N = 126 keeps 1/20.
- **S** (N54): no special case. Level sets straddle the closures using the arm's own subshell order
  and energies at ħω₀(A): neutrons {3p1/2 (Ω=1, hole), 2g9/2, 1i11/2} with n_valence = N − 126 + 2;
  protons {1h11/2 (Ω=6, hole), 2f7/2, 1h9/2} with n_valence = Z − 82 + 12. Same Δ = kram_gap,
  same solver, s = max(4P_p)·max(4P_n) for every emitter. Production C₁ gaps between the particle
  levels are kept in S so that S isolates N54.
- **GS**: G and S together (all levels from the arm's own spectrum).
- **G3** (secondary, reported only): the neutron particle set in the arm's own order above 126,
  {2g9/2, 1j15/2 (Ω=8), 1i11/2}; the arm places 1j15/2 between the production doublet.

## Outputs and reading

Per arm: the six dex values, median and mean |dex|, and s_bcs per emitter. For ²¹⁰Po: the derived
s_bcs under S and GS, beside 1/20.

- N54 counts as **derived** if S gives a finite, non-zero s_bcs at N = 126 from the arm's own levels
  with no special case. Its value is reported beside 1/20; it is not tuned toward it.
- N51 counts as **derived** if G's gaps are the closed form at the arm's own point (identity
  checked); the WKB change is reported, not used to choose.
- Either result goes to the owner on a card before any production change.

Exactness: the gap identities are checked in sympy over Q(C, D). Numbers are evaluated at the
producer's own working precision (95 dps); no float64 on the value path.
