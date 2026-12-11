# Preregistration: one lattice length for shape and radius (Coulomb A-law, p-shell)

Date 2026-12-04, written and committed before any number below was computed.

## Question

The Coulomb row uses the derived q-Hankel shapes f (0s for A ≤ 4, 0s²0p^(Z−2) for
5 ≤ A ≤ 16) but takes the radius from the volume law r_rms = √(3/5)·c·λ̄_π·A^(1/3),
c = q₀² (Conditional, `CellFibreSteps`). The routes audit (2026-12-03, §6) leaves open
"whether shapes and the pressure radius must come from the same amplitude". The
p-shell probe already puts both orbitals on ONE Jackson lattice (step 1/q₀, index n = 0).
So the orbitals carry a radius in lattice units. Law S: the charge radius is that radius.

## Law S (fixed before computing)

- ρ_Z² = Σ_k w_k(Z)·(p^k)², p = 1/q₀, with the charge weights of the p-shell probe:
  w = (min(Z,2)·ρ_s + max(Z−2,0)·ρ_p)/Z, n_p = 0 primary, n_p = ±1 reported only.
- r_rms(Z) = L·ρ_Z, one length L for every nucleus.
- Anchor (not blind, same as the N3 anchor of the routes audit): L fixed so that the
  s-shell (Z ≤ 2) radius equals the production radius at A = 3, √(3/5)·q₀²·λ̄_π·3^(1/3).
- E_C(Z) = f(Z)·Z(Z−1)·αħc / r_rms(Z), each mirror member with its own charge radius.
  Secondary: both members at the radius of the lower-Z member.
- Pairs: ³H/³He (anchor, so not a test), ⁷Li/⁷Be, ¹¹B/¹¹C, ¹³C/¹³N, ¹⁵N/¹⁵O.
  Comparison only against AME2020 splits copied from the p-shell probe.

## Predictions (my judgement, before computing)

- P1: ρ_p / ρ_s > 1 (the 0p orbital sits outside the 0s one).
- P2: law S over-predicts every p-shell split (A = 7..15), by +10 % to +40 %; the
  volume law under-predicts 11, 13, 15. So the truth is bracketed by the two laws.
- P3: the drift slope d ln(pred/AME)/d ln A over A = 3..15 is negative for A^(1/3)
  and positive for law S.
- P4: n_p = ±1 moves the p-shell radius by about ×q₀^(±1) on the 0p part, so law S is
  much more sensitive to the lattice-index convention than f is (f moved ≤ 0.5 %).

No measured value enters any computed quantity. If P2 holds, law S is a scope-(a)
negative and a bracket, not a closure.
