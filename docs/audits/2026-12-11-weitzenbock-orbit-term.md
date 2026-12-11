# Orbit term from the degree-zero q-Dirac square (2026-12-11)

Bean `qou-nk50`. Owner card tap 15:16Z 2026-12-11, verbatim "Label it fitted + research Dirac route".
Preregistration: `computations/probes/weitzenbock_orbit_term/PREREGISTRATION.md` (commit 10141cf6d, pushed
before the run). Probe `weitzenbock_orbit_term_probe.py`, witness `weitzenbock-orbit-term.witness.json`.
**Nothing is wired; no number changes.** This builds on `prop:q-dirac-weitzenbock` (PR #13449).

## Question

Does the degree-zero part Δ^q = d_q δ + δ d_q of the q-Dirac square give the Nilsson orbit-orbit term
that would replace N50 (D_N = 11/500, a literature fit)?

## Literature

- Nilsson (1955); Bohr–Mottelson vol. I §2-4: the l² term flattens the oscillator toward a square well.
  Its strength κμ is fitted.
- Raychev et al. (1998) \cite{raychev1998}: the u_q(3) oscillator gives an l(l+1) term at O(τ).
- Lichnerowicz (1963): D² = ∇*∇ + curvature. The corpus q-version, (𝒟^q)² = Δ^q + F^q, has F^q of
  degree +2, so only Δ^q acts on a single form degree.

## Model

The setting is the scalar sector on ℝ³ fibred by r, with constant q̂ = q₀ and a flat codifferential. The
oscillator ½r² is added from outside, and l·s is held at C_K(q₀). The two readings of the vertical
splitting give the following exact spectra:

- **R-fib** (vertical = sphere fibres): e = q₀^(−1/2)(2n_r + λ' + 3/2) − 2C l·s, with λ'(λ'+1) = q₀ l(l+1).
- **R-rad** (vertical = radial): e = 2n_r + λ + 3/2 − 2C l·s, with λ(λ+1) = q₀⁻¹ l(l+1).

## Results

| scheme | closures (7 largest gaps, cum ≤ 184) | hits / FP |
|---|---|---|
| production Nilsson (C_K, 11/500), machinery check | 2, 8, 20, 28, 50, 82, 126 | 7 / 0 |
| R-fib | 2, 8, 16, 20, 40, 58, 70 | 3 / 4 |
| R-rad | 2, 8, 14, 20, 40, 56, 70 | 3 / 4 |

All preregistered predictions held: P-W1 (R-fib ≤ 3/7), P-W2 (R-rad ≤ 5/7) and P-W3 (shape coefficient
within 10 % of q₀⁻¹ − 1).

- **Sign.** R-fib raises high-l levels (shape coefficient +0.107). That is the opposite of Nilsson's D.
- **Shape and strength.** R-rad lowers high l, but λ − l ≈ (q₀⁻¹ − 1) l(l+1)/(2l+1). This is nearly linear
  in l, with coefficient −0.1014 to −0.1016 at l = 1…6. Across the N = 6 shell, the spread from l = 0 to
  l = 6 is −0.328 ħω, against −0.924 ħω for the production D_N. The closures stay at the oscillator values
  40 and 70, so 28, 50, 82 and 126 never appear.

## What it means

Rescaling the angular or radial derivative by q₀ in d_q does not give the l² flattening, under either
reading and at the proton pin. The degree-zero Δ^q acts like a slightly changed centrifugal barrier, which
is linear in l. Nilsson's term is quadratic in l and about three times stronger at the top of a shell. So
N50 stays a literature fit.

Scope (a): this covers one sector (0-forms), constant q̂, a flat δ and the crude gap criterion. It does not
cover:
- a varying q̂ (the ℓ term), which enters only through F^q and so only through degree mixing;
- the spinor sector;
- the open curvature closed form, conj:categorical-dq-squared-curvature (qou-vor4).

## Next

- An l² term needs a potential that is quadratic in l(l+1): a deformation of the radial profile (the
  square-well direction), not of the derivative. The corpus candidate is a q-deformed radial measure. None is
  proposed here.
- Do not adopt any rescaling of these readings; the scores are recorded negatives.
