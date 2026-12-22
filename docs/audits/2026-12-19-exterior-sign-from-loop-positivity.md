# The sign on Λ²V is forced by a positive loop (bean qou-x09d, item 1)

## Question

Bean `qou-x09d` item 1: balancing fixes the braiding on the singlet channel
`Λ²V ≅ 𝟙` only up to sign, `(θ·c)² = 1`, and the symmetric quotient satisfies the
axioms as well as the antisymmetric one. Which premise decides the sign?

## Prior coverage checked first

- PR 10196 (`QOU.Core.ExteriorPivotalTraceAndWedgeDuality`, merged) covers items 2, 3
  and 5: the pivotal partial trace `δθ = λ₊d₊ + λ₋d₋`, the spin-1 counterexample to the
  Hecke relation on all of `V⊗V`, and `Λ³W ≅ 𝟙 ⟹ Λ²W ≅ W*`. Its own scope note says
  separating `SL_q(2)` (`c = −s⁻¹`) from `O_q(2)` (`c = +s⁻¹`) needs sign data.
- PRs 15617 and 15582 (merged) are about `W` (rank 3, not self-dual); they do not touch
  the sign on `Λ²V`.
- `QOU.PreTranscription.T2SelfDualLoopSign` relates the snake sign to the loop of a
  given cup; it does not involve the braiding or Yang–Baxter.
- `QOU.BraidsAndKnots.WeakDoublet.tl_braid_difference` supplies the Yang–Baxter scalar
  used below.

## Result

File: `folio/quantum-observable-universe/lean/QOU/Core/ExteriorSignFromLoopPositivity.lean`
(lean-direct exit 0, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`).

For a rank-two self-dual `V` with braiding `σ = a·1 + b·e` (`e` = cup ∘ cap, loop `δ`):

| step | statement | ring |
|---|---|---|
| Yang–Baxter | `a² + abδ + b² = 0` (b a unit, `e₁ − e₂` torsion-free) | any `CommRing` |
| twist | the pivotal identity gives `θ = aδ + b` (δ a unit) | any `CommRing` |
| balancing product | `θλ₋ = ab` and `abδ = −(a² + b²)` | any `CommRing` |
| sign | `(θλ₋)² = 1` and `δ > 0` force `θλ₋ = −1`, `b = −a⁻¹`, `δ = a² + a⁻²` | ordered |
| orthogonal sign | `ab = 1` forces `δ = −(a² + a⁻²) < 0` | ordered |
| consistency | both `b = ∓a⁻¹, δ = ±(a² + a⁻²)` solve Yang–Baxter | any `CommRing` |

So the antisymmetric sign `c = −θ⁻¹` on `Λ²V` is equivalent, under Yang–Baxter and
balancing, to the positivity of the loop `δ = dim_q V`. Neither Yang–Baxter nor balancing
alone excludes the orthogonal sign; the loop's sign is the one extra premise.

## What this does not do

Item 1 is reduced, not closed. Whether `δ > 0` is itself derived from the corpus
premises (rather than taken from `δ = [2]_q` at real `q > 0`) is not settled here, so the
bean stays open. The Temperley–Lieb form of the braiding is a hypothesis of the theorem
(it is the general form when `V⊗V` has two channels and `e` spans the singlet).

## Literature first

- Kauffman, *State models and the Jones polynomial* (1987): the bracket braiding
  `A + A⁻¹e` with loop `−(A² + A⁻²)`, i.e. the orthogonal-sign normal form with a
  negative loop, the same dichotomy seen from the other side.
- Turaev, *Quantum Invariants of Knots and 3-Manifolds* (1994): the twist as the partial
  trace of the braiding, and positivity of quantum dimensions in the unitary setting.
- The statement "the symplectic sign corresponds to positive quantum dimension
  `[2]_q`, the orthogonal sign to `−[2]_q`" is standard for `SL_q(2)` versus `O_q(2)`
  (the sign twist of `Rep U_q(sl₂)`); this file proves the forcing direction from the
  scalar equations.
