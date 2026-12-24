# Preregistration: Pauli-ladder asymmetry and odd-even terms (beans qou-o16c, qou-r6r0)

Written 2026-12-04 before `pauli_ladder_probe.py` was run.

**Order of events, stated plainly.** The residual split (`residual_split_probe.py`, D2) was run
first, to say what is missing. The value of P1 below (about 8.03 MeV) was worked out by hand
in the thread *before* D2 ran, but this file was committed *after* D2 printed a missing
coefficient of 8.30. So P1 is not blind in the commit sense. P2 and P3 were written after D2
and D4 and before the probe computed them.

## Inputs (no measured nuclear value)

* m_π (CAL-3 proxy, 139.57039 MeV), model nucleon mass m_N = (m_p + m_n)/2 from the production
  summary (m_e × the model ratio), ħc only as a unit (it cancels).
* The corpus radius law R = λ̄_π·A^{1/3} (`coulomb_energy.nuclear_radius_fm`). The corpus names
  this an **underived step**, so everything below is conditional on it, as the corpus Coulomb is.

## Mechanism

Pauli filling of a ladder of spin-paired levels with spacing d per species. Exact identities
(Lean `QOU/Nuclear/PauliLadderSymmetry.lean`, generic commutative ring):

* even N, Z: E(N,Z) − E(A/2,A/2) = d·(N−Z)²/8;
* three-point filter: Δ3 = d/2 at an even centre, 0 at an odd centre.

The spacing comes from the Fermi gas at the radius-law density ρ = 3/(4π λ̄_π³):
k_F = (9π/8)^{1/3}/λ̄_π, ε_F = (9π/8)^{2/3} m_π²/(2 m_N), d = 8ε_F/(3A).

## Predictions

* **P1.** Kinetic symmetry coefficient a_kin = d·A/8 = ε_F/3 = (9π/8)^{2/3} m_π²/(6 m_N)
  ≈ 8.03 MeV, A-independent. Against D2 (missing 8.30 overall; 9.4, 12.1, 7.95, 7.41 by band):
  within 10 % of the two heavy bands, short in 17–56. Not a derivation of the whole symmetry
  energy: the model's bonds already carry a potential part (10.96).
* **P2.** Mean-field odd-even: A·(Δ3_even − Δ3_odd) has median about 4ε_F/3 ≈ 32 MeV per
  species, within a factor 2 of the residual's value. Expected to be the weaker of the two.
* **P3 (negative expected).** The pairing gap itself (Δ3 at odd centres, about 10/√A in the
  residual) is not produced by the ladder (it gives 0 there). A gap needs a pairing strength G,
  which nothing in the corpus fixes. Recorded as a scope-(a) negative unless a derived G appears.

## Rules

Comparison values (AME2020) are never fed back. No production change, no Conditional row: wiring
would need a compiled Lean conjecture class for the radius law and the Fermi-gas spacing, and
an owner decision.
