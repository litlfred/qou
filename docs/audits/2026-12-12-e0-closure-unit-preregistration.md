# E₀ closure-unit route and backups (preregistration, 2026-12-12)

Owner 2026-12-12: "continue. keep draining. dont stop. close derivations and improve accuracy". Committed before any test below is run. Builds on T4–T6 (PR #11275, merged) and the U-1 ruling (PR #11276).

## Literature first
Nothing in the literature fixes an energy unit for a braid-word closure; the route is internal. Held: the corpus Hecke relation σ² = hσ + 1 (h = q − q⁻¹), Markov parameter z = q³/(q²+1) (convention D), and T5/T6 of `docs/audits/2026-12-04-e0-pole-in-decay.md`. No external source is claimed.

## Candidates (unit u(q) so that Q_β = |ε|·u; all Conditional, none wired)
- **K0** U-1 order zero: u = m_e/(q(q−1)) (the current ruled reading).
- **K1** closure unit: u = m_e/(h z²), from 1 Hecke rewrite and 2 Markov peels (T5).
- **K2** one peel only: u = m_e/(h z).
- **K3** rewrite only: u = m_e/h.
- **K4** free electron: u = m_e/τ_e, τ_e = q³(q⁴+1)/(q²+1)².

## Tests
- **C1 (finite limit).** For each candidate, Q_β/m_e has a finite nonzero limit at q = 1 iff the unit's pole is exactly order 1. Prediction: K0, K1, K2, K3 pass; K4 fails (limit 0).
- **C2 (forcedness).** The unit is Derived only if its factors follow from the word's closure, not from matching ε's zero. Prediction: K1's factor count (1 rewrite, 2 peels) is forced by the electron word; the choice of using that product as the energy unit is not, so K1 is a Reading, not Derived.
- **C3 (consistency across candidates).** Prediction: K1, K2 and K3 differ by a smooth factor z or z² that is 1/2 and 1/4-ish at q = 1; the three limits differ by exactly those factors.
- **C4 (comparison, unscored).** q₀ values against CODATA Q_β are listed for information only; no candidate is selected by its residual.

## Labels
C1 and C3 are exact algebra (Derived once computed). Any use of a candidate as the unit is a Conditional Reading. A compiled Lean conjecture class is required before any Conditional row is wired; none is wired here. No number in the paper changes.
