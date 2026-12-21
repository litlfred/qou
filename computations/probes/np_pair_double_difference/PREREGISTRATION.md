# Preregistration: the T = 0 pn pair term in odd-odd N = Z nuclei (bean qou-8d6i)

Written 2026-12-19, before any number below is computed. Scope (a), diagnostic. Nothing wired, no Lean class for a Reading,
no measured value in any derived statement; AME2020 is the comparison boundary only.

## Why
PR 16029 found that the cup-cap Q readout of ⁶He → ⁶Li lacks the T = 0 pn pair that binds ⁶Li. Its amendment 1 tried the
corpus singlet reading P0 = −U₁ ln μ₋ (one constant per odd-odd N = Z nucleus) and overshot. That test used one nucleus.
This one asks the A-dependence across all odd-odd N = Z nuclei, with a quantity that isolates the pn pair.

## Literature first (context only; no literature number enters a computation; library grep for Satuła, Macchiavelli,
"Wigner energy", "neutron-proton pairing" in library/INDEX.md returned nothing, so all are cited, not held)
* Zhang, Casten, Brenner, Phys. Lett. B 227 (1989) 1: the empirical pn interaction as a double difference of binding.
* Jänecke 1965; Satuła, Dean, Gary, Mizutori, Nazarewicz, Phys. Lett. B 407 (1997) 103: the Wigner energy, an extra binding
  at N = Z, coefficient falling roughly as 1/A.
* Frauendorf, Macchiavelli, Prog. Part. Nucl. Phys. 78 (2014) 24: T = 0 versus T = 1 pn pairing; odd-odd N = Z ground
  states are T = 0 at light A and T = 1 from A ≈ 34 on, except ⁵⁸Cu.
Corpus: conj:t1-interface-pairing (like-pair bonus P = −U₁ ln μ₊), prop:isospin-singlet-binds-more (μ₋ = (q − z)/(q + q⁻¹)),
conj:pauli-ladder-fermi-spacing with the odd-odd SU(4) label (`pauli_ladder_conditional.ladder_shift`), PR 16029 results.

## Quantity
For odd Z, the odd-odd N = Z nucleus (Z, Z):
D(Z) = B(Z, Z) − B(Z−1, Z) − B(Z, Z−1) + B(Z−1, Z−1).
Every like-pair count floor(N/2) + floor(Z/2) is the same k + k on all four terms (Z = 2k + 1), so the like-pair bonus cancels
exactly, and so does any function of A alone up to its second difference. A singlet pair bonus counted once per odd-odd N = Z
nucleus enters D once, with coefficient 1.

Nuclei: Z = 5, 7, …, 29 (A = 10 … 58), all four masses experimental in AME2020 and present in the production rows
(`computations/probes/binding_error_budget/rows_cache.json`, field Bwit = production B_pred). ⁶Li is reported from AME only:
the production rows lack ⁴He.

## Arms
* AME: D from AME2020 (comparison).
* PROD: D from production Bwit (strong contact budget, Coulomb, shell; as wired).
* LAD: PROD plus the Conditional Pauli ladder, binding shift −ladder_shift, ε_F = 35.0231 MeV (FCC density, PR 16029), with
  the odd-odd label as wired; LAD0 the same without the label.
* P0: the corpus singlet reading, a constant P0 = −U₁ ln μ₋(q₀) per odd-odd N = Z nucleus, computed here from q₀ (proton pin),
  z = q³/(q² + 1), U₁ = m_e/f, f = q²(q² − 1)/(q⁴ + 1). Gap g(Z) = D_AME − D_PROD is compared to P0.
mpmath at 30 dps, no float64 arithmetic.

## Predictions (fixed now)
* T1. D_AME is positive for every Z and falls with A: D_AME(A = 58) < D_AME(A = 10)/2.
* T2. The production network does not carry it: |D_PROD| < D_AME/2 for every Z.
* T3. The label makes LAD worse than LAD0 at every Z (it charges the odd-odd N = Z nucleus, lowering D by d/2).
* T4 (the test of the reading). A constant P0 does not follow the A-dependence: |g − P0| < 1 MeV at no more than 3 of the
  13 nuclei. The reading passes only if |g − P0| < 1 MeV at 10 or more.
* T5 (shape, diagnostic). g·A is closer to constant than g (smaller coefficient of variation), i.e. the missing pair term
  scales like 1/A, as the Wigner energy does. No coefficient is read off as a result.

## Reporting
Failures first. Every arm on every nucleus in a table. Nothing selected by closeness.
