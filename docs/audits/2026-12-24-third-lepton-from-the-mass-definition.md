# What the mass definition gives for the third lepton (2026-12-24)

Owner, 2026-12-24 07:39:36Z, verbatim: *"I don't understand where you are guessing terms from. This all seems haphazard of
looking for where to fix terms, finding new ones etc. Rather this all should be derived. You are not starting from
first principles."* Bean `qou-kbeq`. No paper text, scored number or label changes.

**Result.** If the mass of a lepton is the framing-corrected trace of `def:mass-identity`, the paper's lepton words give
`m_μ² ≤ m_e m_τ` for every real `q ≠ 0`. The measured masses give `m_e m_τ = 0.081 m_μ²`. So this one reading does not
describe the three charged leptons at any real `q`.

The paper does not use this reading for the muon and the tau. Row N5 of the named choices reads the muon by the volume rule
and the tau by Koide's relation, and calls this a named hypothesis. With N5 and the calibrations taken as given, **the open
premise is Koide's relation (K-b), at the tau.** The scored tau value, 3477.44, rests on it.

## The chain

| Step | Source | Status |
|---|---|---|
| Five conditions on `(C, A, τ)` | `def:quantum-observable-universe` | these five name no lepton; the paper's lepton rules are the named choices below |
| The Frobenius form is the Jones–Markov trace | hypothesis inside `def:mass-identity` | assumed there |
| Mass of a braid class = framing-corrected trace | `def:mass-identity` | definition |
| Generation `g` is the class of `σ₀^{2g}`, `g = 1, 2, 3` | named choices N5, N26 | chosen |
| One real `q` for all three, mass ratio = ratio of values | comparison step of `def:mass-identity` | assumed |
| `m_g ∝ (q² + 1 + q⁻²) q^{-2g} + q^{-6g}` | `leptonMass_eq` | proved |
| `m₁m₃ − m₂² ∝ (q² + 1 + q⁻²) q^{-12} (1 − q⁻⁴)² ≥ 0` | `mass_product`, `muon_sq_le` | proved |

Lean: `QOU/MassTheory/ThirdLepton.lean`, over a commutative ring, ordered where an inequality is stated; no `sorry`. The
formula agrees with the value `M(τ)` in `rem:lepton-word-gauge-ledger` (`leptonMass_three`).

## Comparison, made once, with nothing adjusted

- At q₀ = 1.1100 the ratios `m₁ : m₂ : m₃` are 1 : 0.762 : 0.592. The third lepton is lighter than the first
  (`leptonMass_succ_lt`). At `q₀⁻¹` they are 1 : 1.445 : 2.177. Measured: 1 : 206.8 : 3477.
- For any real `q`: with the measured `m_e` and `m_μ`, `m_τ ≥ m_μ²/m_e = 21,847 MeV`. Measured: 1,777 MeV.

## How far the result reaches

`ladder_sq_le` gives the same inequality for every ladder of masses `Σ cᵢ hᵢ^g` with `cᵢ, hᵢ ≥ 0`. That is the case when
each generation repeats one step that is a positive operator, in a positive state. So other words of this kind do not
help. The two-term case was already known here: `lepton_tower_log_convexity.lean`,
`2026-08-08-lepton-additive-class-log-convexity.md`. What is added is the derivation from the definition and the words,
the exact defect, and any number of terms. The inequality itself is Cauchy–Schwarz.

Not covered: complex `q`, words that are not a repeated positive step, and a mass that is not this trace. The muon's
volume rule and Koide's relation are of the last kind. Neither follows from the definition.

## The energy reading

`def:mass-identity` also has an energy reading, `−q ∂_q log m`. The inequality above is about `m` and does not hold for this
reading. At `q = 1` it gives 3, 6, 9, so the square of the second is larger than the product of the other two. At q₀ it gives
2.693, 4.965, 6.986, with ratios 1 : 1.844 : 2.594. On a grid of rational `q` from 0.01 to 10 the second ratio stays below
2.62 and the third below 4.36. So this reading does not give the measured ratios either. The grid is a computation, not a
proof. The mass tower of `def:mass-tower-colour-fidelity` (N18, N20) was not evaluated on the lepton words.

## What is missing

Taken as given: N5, N26, the calibrations, and the volume rule for the muon. In the ideal layer that rule defines q₀
(`def:three-calibration-discipline`). In the active evaluation q₀ comes from the proton, and the rule is the conjecture
`conj:muon-lepton-relation`, which the muon row tests.

Not given: K-b. N5 states it as a condition and says that nothing there proves it. The step from the trace of a lepton word to
either rule is also not derived.
