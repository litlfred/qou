# What the mass definition gives for the third lepton (2026-12-24)

Owner, 2026-12-24 07:39:36Z, verbatim: *"I don't understand where you are guessing terms from. This all seems haphazard of
looking for where to fix terms, finding new ones etc. Rather this all should be derived. You are not starting from
first principles."* Bean `qou-kbeq`. No paper text, scored number or label changes.

**Result.** The mass definition and the lepton words give `m_μ² ≤ m_e m_τ` for every real `q ≠ 0`. The measured masses give
`m_e m_τ = 0.081 m_μ²`. So the definition with these words does not describe the three charged leptons at any real `q`.
The scored tau value, 3477.44, does not come from this chain. It comes from Koide's relation, which is an extra premise.

## The chain

| Step | Source | Status |
|---|---|---|
| Five conditions on `(C, A, τ)` | `def:quantum-observable-universe` | postulates; they name no lepton |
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

## What is missing

The first gap is not at the tau. It is at the muon: the definition gives 0.762 where 206.8 is measured. A derivation needs
one of three things from the postulates: a different mass functional, a different rule for the words, or the step from
the closed-braid value to a volume. Until then the muon and tau rows rest on the volume rule and on K-b, not on the
postulates.
