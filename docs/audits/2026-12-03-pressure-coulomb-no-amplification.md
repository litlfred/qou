# Does the quantum pressure amplify a Coulomb term? No (variational bound)

**Date:** 2026-12-03 · Issue #11074 · Owner asked: *"how does EM interact with quantum pressure/volume? amplification?"*
**Lean:** `QOU/Nuclear/PressureCoulombNoAmplification.lean`, lean-direct exit 0, axioms propext / Classical.choice /
Quot.sound only. Unconditional, over any ordered field.

## Statement

Let `E λ` be the ground energy of `H₀ + λU` for a bilinear form `B` (a lower bound on every unit Rayleigh value,
attained at each coupling). On an eigenvector, the discrete quantum pressure is `Q_A = E − U_A`
(`prop:discrete-quantum-pressure` (d)), so a Coulomb term `λU` changes the pressure at site A by `ΔE − λ U_A`.

- `no_amplification`: `E λ − E 0 ≤ λ ⟨U⟩₀`. The energy shift is at most the first-order Coulomb expectation in the
  uncoupled ground state. The amplitude's response can only reduce it.
- `energy_concave`: `E` is concave in the coupling λ.
- `feedback_negative`: if `λ₁ < λ₂`, the Coulomb expectation of the ground state at λ₂ is at most that at λ₁. The
  amplitude moves off the charged sites: negative feedback.

## Reading

- The pressure redistributes the Coulomb energy (`ΔQ_A = ΔE − λU_A`), but the total shift is never larger than
  first order. There is no amplification in absolute energy, on any graph and for any `U`.
- The only sense in which EM is "amplified" is relative to the binding: near threshold the binding B is small, so
  `ΔB/B` can be large and a weak Coulomb term can unbind a state. That is the Thomas–Ehrman effect (literature
  context), and it is a statement about the size of B, not about the pressure.
- Consequence for the binding gaps: the Coulomb error cannot be closed by a pressure feedback that enlarges the
  first-order Coulomb energy. The corrections it supplies have the opposite sign (they reduce the Coulomb shift).

No measured value enters. Nothing is wired.
