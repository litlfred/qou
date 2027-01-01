# Preregistration: zero-point energy of the strand-harmonic bond network (target 5, step 7)

Written before any code for this step was run. Issue #21591 follow-up; owner choice 2026-12-29 21:17Z:
"Try all three but I think it should do with the harmonics. We know what the sector strands are."

## Object (derived, no free number)
For a nucleus of A sites (the first A points of the producer's FCC shell ordering), the contact graph
joins nearest neighbours (squared distance 2). The strand-network operator is `K = m² I + L`, with L the
graph Laplacian and m² = [2]_q − 2 = (q−1)²/q the strand mass of the open Temperley–Lieb / massive Kenyon
chain (`prop:colour-ladder-massive-kenyon-chain`; positivity: Lean `QOU.Nuclear.StrandHarmonic.energy_pos`).
Its harmonics have squared frequencies m² + μ_k. The dimensionless zero-point sum is
`Z(A) = (1/2) Σ_k √(m² + μ_k)`, computed from rigorous eigenvalue enclosures (python-flint), q at the proton pin.
Bulk/finite split: `Z(A) = z_v A + ΔZ(A)` with z_v from a least-squares leptodermous fit of the model's own
Z(A) over A = 100..340 (no measured value enters).

## Three size premises (each a named premise, none derived; owner asked for all three)
- U1 oscillator: ħΩ(A) = ħω_BM(A) = 43.2266 A^(−1/3) MeV (the producer's own prefactor, from m_p and the FCC spacing).
- U2 bond curvature: ħΩ = 27.73 MeV (formal anti-spring curvature at d = 3/2, ε = ħc/d; audit 2026-12-05).
- U3 oscillator carrier: ħΩ = E_osc = m_e/(q−1)² (corpus named scale; scale law is a hypothesis).

## Readings scored (correction subtracted from the recoil-free arm L1 of the wave-2 model)
- F (full): B = B_L1 − ħΩ · Z(A).
- S (finite-size only; premise: the bulk part is already inside the bond energies): B = B_L1 − ħΩ · ΔZ(A).

## Predictions (fixed now)
- Z1. ΔZ(A) < 0 for every A ≥ 57 (surface sites have fewer bonds, so lower harmonics): reading S ADDS binding,
  i.e. it cannot remove the heavy over-binding (L1 signed residual ≈ +6 MeV at A 57..239).
- Z2. Reading F with any of U1–U3 makes the 2542-nucleus median |error| worse than L1 (volume part not absorbed).
- Z3 (scale-free shape). Over the five heavy bands A 57–99, 100–149, 150–199, 200–239, 240–299, the band means
  of |ΔZ| and of the L1 signed residual have Pearson correlation ≥ 0.8. (Expected to FAIL: residual is flat then
  falls; |ΔZ| grows like A^(2/3).)
- Z4. No premise/reading combination brings the heavy (A 151–270) median below the L1 value while keeping the
  light band (A 2–16) median no worse than L1.

A failed prediction is reported as failed. Nothing is wired; scope (a).
