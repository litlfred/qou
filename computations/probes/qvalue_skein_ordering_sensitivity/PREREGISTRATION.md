# Preregistration: does the skein Q-value depend on the nucleon ordering?

Written 2026-12-19, before the probe first ran. Scope (a): a measurement only. Nothing is wired, fitted or selected.

## Object

`computations/spectral_decomposition_qvalue_d.py` (on main) computes `Q_bare = |Δ ln P| · (ħ_q/ln q) · m_e/3`. `ln P = Σ_i ln|V_i|`, `V_i = z·M_i[1][0] + M_i[1][1]` (the second-row readout, owner ruling 2026-12-11), and `M_i = ∏_{j>i} T(type_i, type_j)`. It uses convention D (`z = q³/(q²+1)`) at the proton pin. The producer orders nucleons protons first, then neutrons. Its own docstring and the paper block list that ordering as an error source. It has never been varied.

All `T(c=1, d)` matrices equal `d·I + S` with `S = [[h,1],[1,0]]`, so they commute. `M_i` therefore depends only on **which** nucleons follow `i`, not on the order among them. The ordering can still move `ln P`, because each `ln|V_i|` is a nonlinear function of a different suffix multiset.

Main's producer still carries the first-column readout `z·M[0][0] + M[1][0]`. The second-row readout lands with PR 13596. The probe computes both. The decision uses the **second-row** readout, which is the ruled one. The first-column numbers are a labelled side column.

## Hypothesis H1

`Q_bare` for each of the six benchmark β⁻ decays (³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi) is invariant under the nucleon ordering.

## Orderings tested (fixed in advance)

1. `pn` — protons first (production).
2. `np` — neutrons first.
3. `alt` — alternate p, n while both remain, then the rest.
4. Ten seeded random permutations (`random.Random(20261219)`).

The daughter's ordering applies the **same rule** to `(Z+1, N−1)`. For the random arm, the daughter takes the parent's sequence with its **last** neutron relabelled p. This is a second fixed rule. It is reported separately, never chosen between.

## Decision rule

- H1 holds if `max/min − 1` of `Q_bare` over all orderings is `< 1e-30` for all six decays. That is within the 70-dps arithmetic.
- H1 is refuted otherwise. The finding is then: "the published Q_bare is not a function of (Z, N) alone; the ordering is an unstated choice" (a derivation gap, scope (a)).
- For each decay the spread is reported beside the current residual against NNDC, so the reader can see whether ordering could matter at the size of the miss. **No ordering is selected by its residual**; that would be fitting against the target.

## Not in scope

The `ħ_q/ln q` normalisation question and the degree-2 / Pauli factors of the combined formula belong to a second probe.
