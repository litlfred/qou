# Preregistration: where the R2 n–p splitting error lives (2026-12-07)

Thread "Fix the neutron–proton mass splitting". Base: main `058e9ff70`, read together with draft PR #12992
(owner ruling R2, 2026-12-07 17:10Z: the N33 decay functional is `m_n − m_p`, so the scored
`m_n − m_p = |ε̂|·Λ = 0.948344 MeV`, −26.7 %). Scope (a): diagnostic. Nothing is wired, no scored row moves.
CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only. It enters no formula and no Lean statement.

## Objects (all from main, none new)

* `ε̂ = ([2]³/3)·ε_flavour(V³)`, `ε_flavour(V³) = (q²−1)P(q)/(q⁴(q²+1)³)`,
  `P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1` (Lean `FlavourWeightSplit.epsFlavour_V3_eq`; per-state ruling 2026-12-05).
* `Λ = m_e·(q⁴+1)/(q²(q²−1)) · 1/(1−ħ_q²)`, `ħ_q = 1 − 1/q` (U-1 class unit, tower; `qbeta_e0.canonical`).
* `t(q)` = the plain trace of `V³ = (σ₁σ₂⁻¹)³` on one nucleon weight space (equal on both, `normalised_split_V3_eq_zero`).

## Tests and predictions (fixed before the probe is written)

| id | test | prediction |
|---|---|---|
| T0 | Exact: `t = P/q⁶`, `t(q⁻¹) = t(q)`, `t(1) = −3`, and `(m_n − m_p)/m_e = (|t|/3)·[2]_{q²}·q⁻¹·q²/(2q−1)` with `[2]_{q²} = q² + q⁻²` | holds exactly (sympy); residual against `derived_masses` at q₀ below 1e−25 |
| T1 | Classical value of the R2 cell at q = 1 | `2` (in units of m_e) |
| T2 | Every factor of the form `Σ a_k (q^k + q^{−k})` normalised to 1 at q = 1 is `1 + O((q−1)²)`: its first-order coefficient in `q − 1` is 0 | holds (algebraic identity `q^k + q^{−k} − 2 = (q^k − 1)²/q^k`) |
| T3 | Bar-invariant corpus family `([n]_q/n)^a ([n]_{q²}/n)^b`, `n ∈ {2,3}`, `a, b ∈ {−3..3}`: hits within 1 % of the needed factor `F_need = target/cell` | **0 hits**; the largest member's `|ln F|` is below `ln F_need` |
| T4 | Fully quantum per-state normaliser `Tr_s(K^{⊗3}V³)/Tr_s(K^{⊗3})` | the split is identically 0 |
| T5 | Nucleon isotypic projection (drop the `I = 3/2` state of each weight space; divide the `(2,1)`-block trace by its multiplicity 2) | changes the cell by less than 0.5 % |
| T6 | The #12833 factor `c = q⁻²([2]/2)³` applied under R2 | moves the cell further from the target (below 0.80 MeV) |
| T7 | Handedness: the only first-order (bar-non-invariant) pieces of the cell are `q⁻¹` and the tower `q²/(2q−1)`; the needed handed exponent `k` with `cell·q^{k+1} = target` | `k` lies in `[1.9, 2.1]`; current `k = −1` |
| T8 | The same `k` under R1 (target `Q_β = 0.78233 MeV`) | `k` lies in `[−3.0, −2.7]` |

## Disclosure (selection hygiene)

Before writing this file the following were computed by hand at q₀ = 1.10997858275: `F_need = 1.36378`,
`q³ = 1.36755` (+0.28 % from `F_need`), and the handed exponent `k ≈ 1.97` of T7. They are why T7/T8
have the windows they have. They are diagnostics, not candidates: no power of `q` is proposed as a fix,
and nothing is wired. A power of `q` with no derivation is a fit.

## Pass/fail meaning

* T0–T2 and T4 are exact statements; they go to Lean if they hold.
* T3 + T2 together say whether any bar-invariant quantum-dimension correction can close the gap.
  The prediction is that none can: the gap is first order in `q − 1`, and such corrections are second order.
* T7/T8 locate the remaining freedom in the handed part of the unit (structural gap 2).
