# Tower amplitude reading and the n–p remainder (bean qou-y3bm), 2026-12-12

Scope (a), preregistered (`computations/probes/tower_amplitude/PREREGISTRATION.md`, committed before any number). Nothing wired, nothing Derived, no scored row moves. Measured values (CODATA `m_n − m_p`) enter only as the comparison target `F_need = 1.013512`.

## Literature and corpus first
- Corpus: `prop:brane-tower-q-laplacian-decay` (tower `Σ ħ_q^{2n} Δ^{(n)}`), `prop:delta-max-uniform-bound` (`|Δ^{(n)}| ≤ Δ_max`), `TowerGeometricSum.lean`. The bound is an inequality: it gives the series `1/(1−ħ²)` only if every level is populated with unit weight, which is the reading the bean flags.
- Audit `2026-12-08-np-second-order-remainder.md` already scored the length `L_q`, its placement (H0, settled as a reading), the shunts, the nucleon trace, EM, vertex and associator. The amplitude weights were the piece it named as left.
- External: none held that fixes level weights of this tower (the Habiro-ring picture terminates at M = 8, which is not geometric; unreconciled, per the bean).

## Result (26 readings, `result.json`)
| reading | F vs wired | off target |
|---|---|---|
| wired, w_n = 1 | 1 | −1.333 % |
| w_n = n+1, [n+1], 2^n (all have w_1 ≈ 2) | 1.00991 – 1.01002 | −0.345 % to −0.355 % |
| [n+1]² | 1.0304 | +1.665 % |
| decaying (1/[n]!, 1/n!, q^{-n}) | ≤ 1 | wrong way |
| q^n, q^{2n}, [n], n, Catalan | 1.0001 – 1.0023 | −1.1 % to −1.3 % |

Hits within 0.1 %: **0 of 26** (decoy rate 0.008). P1 and P2 held. The odd-only variants move nothing useful.

## What this says
1. Only the first-level weight matters (the tower is `1 + w_1 x + O(x²)`, `x = 0.00982`). Reaching the target needs `w_1 ≈ 2.4`. The readings with `w_1 = 2` (the classical count, `[2]`, `2^n`) raise the tower from `1/(1−ħ²)` toward `1/(1−2ħ²)`, and the cell from −1.33 % to about −0.35 % (Q about −0.57 %). That is the closest reading, still about 3000 times `σ_exp/100`.
2. A `w_1 = 2` reading is not derived: nothing in the corpus says the level-1 jet carries the count 2 (it would be `[2]` or the classical 2, which differ by 0.5 %, and they land on the same side). Adopting it because it lands near the target would be selection against the target. Recorded as an unscored diagnostic.
3. The tower is therefore not exhausted as a place for the remainder, but nothing derives a non-unit weight. The decisive input is a derivation of `Δ^{(1)}` relative to `Δ_max` (equality at level 1), not another scan.

## Next step that would be a derivation
Compute the actual level-1 jet `Δ^{(1)}` of the proton and neutron sector masses on the braided tower (the per-braid tower in PR #13570's Arb balls) and compare with `Δ^{(0)}`: a measured ratio replaces the unit-weight assumption. Not done here; it needs the certified tower modules.
