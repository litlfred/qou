# Preregistration: the odd-odd SU(4) label, scored on binding staggering and on isobaric Q together

Written 2026-12-19, before any number below was computed. Owner card 18:11:45Z, option
"Score both uses on one table".

## Question

The ladder's odd-odd N = Z label (owner card 2026-12-07 06:45Z; docs/audits/2026-12-07-odd-odd-nz-sign.md)
was scored only on the staggering Δ at odd-odd centres. PR 16029 found it turns the β⁻ Q into
⁶Li, ¹⁰B and ¹⁴N endothermic. Is the conflict real on one table?

## Table and arms

The binding rows of `probes/binding_error_budget/rows_cache.json` (the same rows and strong part
`odd_odd_nz_sign_probe.py` uses), with its four ladder arms, unchanged:
LE (ladder counts T, production placement), LE_P (ladder counts P, production placement; the form
`pauli_ladder_conditional.py` wires), LE_m (T, mirror placement), LE_mP (P, mirror placement).
LE_P is the one arm not in the 2026-12-07 probe; it is that probe's LE_mP rule on LE's placement.

## Metrics (both, every arm)

- **U1 staggering**: at every odd-odd N = Z centre with all four stencil neighbours, mean |Δ_model − Δ_AME|
  and mean Δ_model, Δ = B(centre) − ¼ Σ B(neighbours) (as in the 2026-12-07 probe).
- **U2 isobaric Q**: for every odd-odd N = Z nuclide in the table and each isobar (Z−1, N+1),
  (Z+1, N−1) in the table, the binding difference ΔB = B(isobar) − B(centre); report mean
  |ΔB_model − ΔB_AME| and the number of pairs whose ΔB_model has the AME sign. This is the β± and
  EC Q into or out of the odd-odd nuclide, up to the common nucleon-mass term.

## Predictions and reading rule, fixed now

- **J1.** The label improves U1 (as in 2026-12-07) on both placements.
- **J2.** The label worsens U2 on both placements, by the label step ε_F·4/(3A) per pair on average.
- **Reading.** If J1 and J2 both hold, the conflict is real: the label buys staggering by moving
  the odd-odd nuclide against its isobars. If J2 fails, the conflict was specific to the three
  β⁻ cases and the label is not to blame. Nothing is wired either way; the numbers go to the owner.
