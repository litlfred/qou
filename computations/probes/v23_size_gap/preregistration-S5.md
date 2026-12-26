# Preregistration S5: full-table rescore with the spin-reading isospin split (issue #14487)

Written 2026-12-15, before any run. Owner card 04:55Z, option *"B: Rescore spin split, full table"* on
"Which route should the V(2)3 binding work take next?": preregistered probe on all 2548 nuclides, production with
its j-parity isospin split replaced by the spin-reading split; nothing wired; any wiring needs a second card.
Measured values (AME2020) are comparison only; none enters a formula or proof. No parameter is fitted.

## What changes, and only that

Production (`arm_4`, `tetrahedral_3d_simplicial_binding`) gives a p–n edge the pair weight b_pair and a like
edge b_like = b_pair · ρ, with ρ = `w_like_over_pn` from j-parity channel weights (ρ(q₀) = 0.788097…). S5 replaces
ρ, and nothing else: b_pair, the face, tetrahedron and hinge cells, Coulomb, the shell term and every other arm
ingredient stay as they are. The patch is made in `_k2_slot1_balls` so the mpmath and Arb paths both see it.

Spin-reading channel strengths, from the exact S1 forms (`s1-channel-ratios.result.json`): w_S = −ln r_S, with
w₀ = (8/3)h³ + …, w₁ = (40/9)h³ + … (w₁/w₀ → 5/3 as q → 1; at q₀ w₀ = 0.0034676, w₁ = 0.0079585). A contact
(relative s-wave) pair has S + T odd, so T = 1 ↔ S = 0 and T = 0 ↔ S = 1. A like pair is pure T = 1; a p–n pair
is half T = 0, half T = 1. Two counting rules, both run, neither chosen by its score:

- **B1, channel-projected:** like = w₀, p–n = (w₀ + w₁)/2, so ρ₁ = 2w₀/(w₀ + w₁). Predicted ρ₁(q₀) ≈ 0.607,
  ρ₁ → 3/4 as q → 1.
- **B2, spin states counted (uncorrelated spins, Pauli-forbidden states dropped):** like = w₀/4,
  p–n = (3w₁ + w₀)/8, so ρ₂ = 2w₀/(3w₁ + w₀). Predicted ρ₂(q₀) ≈ 0.254, ρ₂ → 1/3 as q → 1.

## Reported (both arms and the unpatched baseline, same run)

binding median and mean |ΔB|/B on 2548; rest-mass median; Q_β 1013 unified median; Q_α 1051 median; and the
same split by N = Z, |N − Z| ≤ 4, |N − Z| > 4.

## Predictions (recorded before the run)

1. The baseline run reproduces the committed witness binding median (0.5604 %) to 10 digits. (Pass/fail gate:
   if it fails, nothing else is reported as a result.)
2. Both spin arms lower every like-edge weight, so every A ≥ 3 nuclide loses binding; B2 more than B1.
3. Binding median: B1 worse than baseline by 2× to 20×; B2 worse than B1. P(either arm beats baseline) < 10 %.
   The baseline's own ρ is closer to the measured mirror and N ≠ Z trends because it was not derived from
   antisymmetry; a worse score from a derived split is a result, not a reason to retune.

No producer, paper block, witness or scored row changes. The committed witness is restored after the run.
