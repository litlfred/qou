# Preregistration: the n–p second-order remainder on the (2,1) hook block (2026-12-13)

Attack 5 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md` §3.5 (PR #14125), owner "All five".
Committed and pushed before any number is computed. Scope (a) unless a proved invariant gives (b).
Nothing is wired; no scored row moves. CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only.

## Objects (all from main or open PRs, none new)

* Hook idempotent `e = K/(P P′)` of `H₃(q)`, `K = P P′ − P′·Sym − P·Alt` (PR #14113, `Sm36HookIdempotent`).
  Central, so `e` projects any element onto the two-dimensional (2,1) block.
* Wired cell `(m_n − m_p)/m_e = [2]·q²·(t/3)·T`, `t = tr V³` on a nucleon weight space,
  `V = σ₀σ₁⁻¹`, `T = q²/(2q − 1)` (audit 2026-12-08, `NPSecondOrderBudget`). Remainder `F_need = 1.013512`,
  second order: `ln F_need ≈ 1.23·ℓ²`, `ℓ = ln q`.
* Second-row skein readout (PR #13554): `V̂(σ) = tr_M(σ)`, `V̂_pp/V̂_nn = tr(σ)/tr(σ⁻¹)`.
* Markov weights under convention D (`y_(1³) = 0`).

## Readings scored (fixed list, no additions after the numbers)

| id | readout on the hook block | prediction |
|---|---|---|
| H1 | per-state hook trace `τ(e V³)/τ(e)` for ANY trace functional `τ` | equals `χ^{(2,1)}(V³)/2`, independent of `τ`; reproduces the 2026-12-07 T5 value (cell −0.097 % relative to wired, i.e. the wrong direction); differs from `t/3` only at fourth order in `ℓ` |
| H2 | the Markov mass of the block, `tr_M(e V³)`, against its classical value `y_(2,1)(1)·χ^{(2,1)}(V³)` | second order, sign **negative** (`4y_(2,1) = 1/cosh²ℓ`): wrong direction |
| H3 | mixed reading: plain block trace over the block's Markov weight relative to classical (inverse of H2) | second order, positive, coefficient 1 (not 1.23); not adopted whatever it gives (it mixes a plain numerator with a Markov denominator, a layer straddle) |
| H4 | Form B second-row readout projected on the block, `χ^{(2,1)}(σ)/χ^{(2,1)}(σ⁻¹)` | `= −1`, `ln|·| = 0`: Form B has no hook-block content |

## Predictions that would make this a positive result

A reading derived from the hook (not chosen against the target) whose second-order coefficient in `ℓ`
is `+1.23 ± 0.05` and whose cell lands within 0.1 % of the target. Expected outcome: none (clean negative),
because a central idempotent cannot change a per-state trace ratio at second order.

## Decoy rule

H3 is scored only to show its size; a hit by H3 would be selection, not a derivation.

## Lean (if the algebra is clean)

`QOU/Nuclear/NPHookProjection.lean`, ring-first: `tr(V³)` on the 2-dimensional representation of #14113
is `2 − (q − q⁻¹)⁴[3]`; `3·χ^{(2,1)} − 2·t = −(q − q⁻¹)⁴[3]`; `y_(2,1)·(q² + 1)² = q²` under D;
`χ^{(2,1)}(σ) = −χ^{(2,1)}(σ⁻¹)`.
