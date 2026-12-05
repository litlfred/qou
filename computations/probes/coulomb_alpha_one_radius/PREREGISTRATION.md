# Preregistration: one radius law for Coulomb and α, and quasi-spin preformation ratios

Date: 2026-12-04. Beans `qou-usft` (Coulomb radius), `qou-q0gw` (α preformation). Epic `qou-myts`.
Committed before the probe is written or run. Comparison data (AME2020, NUBASE2020) never enter a
formula; they are only the comparison boundary.

## Context

The corpus carries two length laws for the nucleus, both built on CAL-3 `λ̄_π = ħc/m_π`:

* **Coulomb cell** `R = c·λ̄_π·A^{1/3}`, owner-confirmed `c = q₀²` today (Conditional on
  `CellFibreSteps`; production still `c = 1`).
* **α-WKB packing radius** `r₀ = (3/(4π√2))^{1/3}·(3/2)λ̄_π = 0.82900·λ̄_π = 1.17206 fm`
  (FCC cell of bond length `(3/2)λ̄_π`), used for the touching radius in Table 3.5a.

They differ by `q₀²/0.82900 = 1.486`. A model has one nucleus; one of the two must be wrong for at
least one sector, or the coefficient must run with A.

**Disclosure (not blind).** Already known before this file: the Coulomb `c` each mirror pair needs
at `c = 1` (³H 1.241 … ¹⁵N 1.072, audit 2026-12-03 §2); the empirical preformation factors
S_req = T_WKB/T_exp (²¹⁰Po 0.0553, ²¹²Po 0.447, ²¹⁴Po 0.726, actinides > 1; bean `qou-q0gw`);
and the Racah weights 25/81, 40/81 in `SeniorityAlphaPreformation.lean`.

## Part R — radius cross-check (diagnostic, nothing wired)

* **R1.** WKB touching radius with the Coulomb cell, `r₀ = q₀²·λ̄_π`. Prediction: every one of the
  six heavy emitters gets faster by more than 1.5 dex against the FCC row, so `c = q₀²` fails as a
  touching radius.
* **R2.** Mirror Coulomb with the FCC radius (`c = 0.82900`, derived shapes as production).
  Prediction: ³H/³He ΔE_C overshoots AME by more than +40 %, and ³⁹K/³⁹Ca lands within ±15 %.
* **R3.** Comparison only: the coefficient each mirror pair needs, `c_req(A)`, at `c = q₀²`
  normalisation, and the touching-radius coefficient each heavy emitter needs at S = 1. Prediction:
  `c_req,Coul(A)` is non-increasing in A within 5 % (from ≈ q₀² at A = 3 toward ≈ 0.9 at A = 39).
  Report all numbers; no law is selected from them.

## Part P — preformation from quasi-spin pair removal (derived ratios only)

Rule (Racah 1943 / Kerman 1961 quasi-spin; the zero-range J = 0 pair-at-a-point operator is
proportional to the quasi-spin lowering operator S⁻ of the shell, by the addition theorem
Σ_m |Y_jm|² = (2j+1)/4π): removing one J = 0 pair from N pairs (seniority 0) in a shell of
pair degeneracy Ω has strength

    W(N, Ω) = N (Ω − N + 1).

The α preformation is `S = κ · W_p · W_n`, with one radial-overlap constant κ that the corpus does
not derive (no radial-node rule for the q-Bessel shells). So only **ratios** are tested, and they
are free of κ. Orbits (Mayer–Jensen filling, same class of input as the accepted ²¹⁰Po rule):

| emitter | proton pairs, shell (Ω) | W_p | neutron pairs, shell (Ω) | W_n | W_p·W_n |
|---|---|---|---|---|---|
| ²¹⁰Po | 1 in 1h9/2 (5) | 5 | 1 hole pair in 3p1/2 (1) | 1 | 5 |
| ²¹²Po | 1 in 1h9/2 (5) | 5 | 1 in 2g9/2 (5) | 5 | 25 |
| ²¹⁴Po | 1 in 1h9/2 (5) | 5 | 2 in 2g9/2 (5) | 8 | 40 |

Predictions (normalisation-free):

* **P1.** S(²¹²Po)/S(²¹⁰Po) = 5 and S(²¹⁴Po)/S(²¹⁰Po) = 8. Pass if each, compared with the empirical
  ratio S_req(X)/S_req(²¹⁰Po), is within 0.30 dex.
* **P2.** The Mayer–Jensen degeneracy rule S = Π 1/(2j+1) (the rule that closes ²¹⁰Po alone) gives the
  ratio S(²¹²Po)/S(²¹⁰Po) = 0.2. Prediction: it misses the empirical ratio by more than 1 dex.
* **P3.** κ is not set. For information only, κ that ²¹⁰Po would need is reported and labelled
  "comparison, not an input".

Actinides (²²²Rn, ²²⁶Ra, ²³⁸U) have S_req > 1, so no S ≤ 1 helps (`seniority_cannot_close_barrier_excess`);
they are scored in Part R only.
