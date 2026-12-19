# The unit ε is not fixed by a vacuum valuation or a vacuum pressure (2026-12-12)

**Owner question:** "Unit e is related the valuation of the vacuum? Vacuum pressure."
**Scope:** (a) for the numerical comparison, (b) for the valuation and dimensional statements (the invariants are named below). Nothing is wired, no number moves, no row is added.
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/vacuum_valuation_unit/PREREGISTRATION.md), committed alone first (`baa4bac8c`). **Probe:** `computations/probes/vacuum_valuation_unit/probe.py`, output `probe.out.txt` (exact sympy; one empirical comparison line, outside any proof). Issue #13889.
**Reading chosen:** ε = E₀ = m_e/(q(q−1)) (ħc/ε = λ̄_C·q(q−1), ruled Reading U-1); "valuation" = order of vanishing at the cyclotomic primes Φ_d(q) of Z[q,q⁻¹]. Backups: e as the electron charge (no located corpus block, units survey; SI 2019 fixes e and makes ε₀ a derived unit convention, so nothing to test).

## Literature and corpus first
Weinberg 1989 and Zel'dovich 1967: vacuum energy density ρ with P = −ρ. Volovik: a vacuum variable (his q, not ours) with P = ε_vac − q dε_vac/dq. MIT bag model: hadronic vacuum pressure B. Corpus: audit 2026-12-07 (vacuum = unknot, carries no pressure, ruled; the only nonzero vacuum pressure is the underived Casimir conjecture), units survey 2026-12-12 (E₀ = m_e c²ħ, no energy per step derived), PR 13879/13887 (no length from ε), PR 13851 (Reeb pressure −h² at σ²).

## Results

| test | prediction | measured | verdict |
|---|---|---|---|
| V1 vacuum valuation | vacuum has valuation 0 at every Φ_d | tr(unknot)=1 has valuation 0 at d = 1..12 | holds; the vacuum is the multiplicative unit, so it constrains no valuation |
| V1 ε valuation | only Φ₁, order −1 | ε/m_e has valuation −1 at Φ₁, 0 elsewhere; the same for q^k/(q−1), any k | holds |
| P2 sign | Reeb pressure cannot be ε⁴ | h² has valuation +2 at Φ₁ (and Φ₂); ε/m_e has −1 | holds |
| P2 exact search | no sign-consistent ε = ±q^k p^(a/b) | only hits are ε/m_e = q⁻²/ħ_q (a/b = −1 for every b), i.e. ε·q²·ħ_q = 1 exactly | no pressure hit; the hit is the known Planck-step reading |
| N look-elsewhere | chance rate | ε = 4.186 MeV is 0.0289 × B^{1/4} (145 MeV), 1.8×10⁹ × ρ_Λ^{1/4} (2.3 meV); 0 of 256 corpus constant × coefficient forms within 1 % of the bag ratio | no match, nothing proposed |

## What this says

1. **Valuation.** The (q−1)-adic valuation −1 of ε is forced (T4 of the E₀ thread: the pole cancels the order-1 zero of the weak amplitude). The factor q is a unit in Z[q,q⁻¹] (units are ±q^k), so no valuation can see it; U-1 is exactly the choice of that unit. The vacuum, being the unit object, has valuation 0 everywhere and so forces no valuation of ε at any prime. Valuations at other primes (the T5 alternative g = q⁵(q+1)/(q²+1)² carries Φ₂ and Φ₄) are equally unconstrained. So the vacuum valuation reading adds nothing to the one-choice statement.
2. **Pressure.** In ħ = c = 1 a pressure is an energy⁴. A pure-number corpus pressure (Reeb pressure h², the gas-law pressure ħ_q at unit density) fixes ε only with a dimensionless coefficient X in P = Xε⁴, and the coefficient is the same one choice. Reeb pressure has the wrong sign of valuation for P ∝ ε⁴. The W(V) weight is unconstructed (PR 13879), so there is no Gibbs pressure to test.
3. **The exact relation that exists** is ε = m_e·q⁻²·t_P with t_P = 1/ħ_q the discrete Planck step: a time, not a pressure. It restates U-1.
4. **Empirical scales** (comparison only): ε is neither the cosmological vacuum scale nor the bag scale, and the look-elsewhere count says a near-match would have been chance.

## Status and next step
Negative, scope (a)/(b). Nothing in the paper changes. The open item stays the one in the E₀ handoff: the unit factor q^k and the factor beyond h. A vacuum pressure would need the unconstructed W(V) first.

## Backups run after the coordinator's request

**e as the charge unit (scope a/b).** The corpus has no located charge block (units survey), so I used the unverified |Q| = qħ_q² = (q−1)²/q the coordinator cited, as a label only. Exact identity: ε²·Q·q³ = m_e² (so ε = m_e·q^(−3/2)·Q^(−1/2)); it is a rewriting of q(q−1), not a relation to e. Dimensional check: a charge enters energy as e²/length = αε with α = e²/ħc; the test "αε = m_e" would need α = q(q−1) = 0.122, against 1/137.036 (factor 16.7). The measured α is empirical and only compared. Q·ε/m_e = 0.0893 is 12.2 times α, no match. Vacuum permittivity: a unit-system convention (SI 2019), no content. Negative.

**Gibbs-weight route (scope b).** With Z = V^N W(V) the vacuum-free pressure is P = T(N/V + W'/W), zero at the equilibrium volume v (`bound-knot-gas-law-stiffness`). A Conditional class "ε = ħc/(v·κ)" can only carry ε, v or the coefficient κ as a field, which makes the theorem a projection of its own hypothesis (self-assuming, forbidden by §3b-cond 5). W(V) itself is unconstructed (PR 13879), so there is no non-vacuous hypothesis to state. Not written as a class; no Lean added. Negative, and it reduces to: W must first be constructed from the braid structure.
