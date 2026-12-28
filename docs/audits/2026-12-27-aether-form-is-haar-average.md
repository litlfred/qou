# The aether's Frobenius form is the Haar average (qou-64kc, second part)

**Question.** `prop:haploid-aether-q-system` (PR 17454) says that its positive form is not identified
with the Reeb-reflection form. Is the aether's own Frobenius pairing the Haar-state form for which
reflection positivity is proved in `QOU/Core/ThermalReflectionPositivity.lean`?

**Answer.** Up to one scalar, `λ(1)`, yes. For `A = O_q(SU(2))` every invariant form is `λ(1) h`. For any
haploid algebra `A` in `Rep SU_q(2)`, which is the setting of PR 17454, `λ(a) 1 = λ(1) (id ⊗ h) ρ(a)`,
with `ρ` the coaction. With `λ(1) = 1`, `λ` is reflection positive exactly when `A` has some state.

Lean: `CompactQuantumMetrics/OqSU2ComoduleHaar.lean`, `CompactQuantumMetrics/OqSU2ComoduleThermal.lean`
and `QOU/Core/ThermalCircleNotLine.lean`, over a commutative ring (ordered where an inequality is
stated) in which `q` and every `q^n − 1`, `n > 0`, are units.

## Two different objects are called the aether here

- `c-quantum-universe` takes `A = O_q(SU(2))` with the Haar state as Frobenius form. This algebra is
  infinite-dimensional, so it is not an object of the category of finite-dimensional representations,
  and axiom 4 of `def:frobenius-hopf-aether` (a coevaluation `1 → A ⊗ A`) can hold only on truncations.
- PR 17454 treats a finite-dimensional haploid algebra in that category.

The results below cover both, because each is an algebra with a coaction of `O_q(SU(2))` whose only
invariants are the scalars.

## What is proved

1. **The form is the Haar average** (`form_eq_ave`). `ave(a) = (id ⊗ h) ρ(a)` is invariant, since `h` is
   invariant. In a haploid algebra it is therefore a scalar `r`. A form `λ` in the category satisfies
   `λ(ave a) = λ(a)`, so `λ(a) = r λ(1)`. Hence `λ(1)` determines `λ` (`form_unique`).
2. **The regular case** (`form_eq_haar`, `regular_haploid`). For `A = O_q(SU(2))`, `λ = λ(1) h`.
3. **Positivity** (`ave_star_mul_self`, `form_nonneg_iff`, `reflectionPositive_iff_state`). Write
   `ρ(a) = ∑ a_I ⊗ D_I` in the Peter–Weyl basis. Orthogonality of the `D_I` gives
   `ave(a* a) = ∑ ℓ_I a_I* a_I` with every `ℓ_I > 0`. If `ω` is a state of `A`, invariant or not, then
   `λ(a* a) = λ(1) ∑ ℓ_I ω(a_I* a_I) ≥ 0` when `λ(1) ≥ 0`.

The sign of `λ(1)` is a choice, and has to be: if `λ` satisfies the aether axioms so does `−λ`
(`QOU/Core/AetherPositivityNotForced.lean`). The Q-system form of PR 17454, pulled back to `A` along `T`,
is an invariant form that takes `1` to `η* η = 1`, so by item 1 it equals `λ/λ(1)`. That last step is an
argument on paper: the Lean statement is about coactions, not about the C\*-category of that PR.

## What stays a hypothesis

- Haploidy of a finite-dimensional aether, as in PR 17454. It is proved here for `O_q(SU(2))`.
- That `A` has a star respected by the coaction, and a state. A finite-dimensional C\*-algebra has both
  a star and states. The abstract aether axioms give neither.

## The descent to `ℝ⁴`

`def:archimedean-realization-functor` sends a motivic class to a number, its Euler characteristic. It
does not act on observables or correlation functions, so the last sentence of
`conj:os-reflection-positivity-from-reeb` has no statement yet. Two facts say what one would need.

- `realisation_nonneg`: given a map `J` from test functions on the half space to sums of words in the
  half circle, and a monotone map of scalars that fixes `0`, positivity passes. So the inequality is not
  what is missing. `J` is, with its covariance, locality and spatial directions.
- `haar_translation_not_contraction`: no Reeb translation `φ_u`, `u ≠ 1`, is a contraction for `h`. On a
  line, reflection positivity with bounded two-point functions makes the translations contractions. So
  the Reeb parameter cannot be the time coordinate of a theory on `ℝ⁴`. It is the time of a state of
  finite temperature, a circle of length `2 log q` in the parameter `log u`, which is fixed at `q₀`. The
  natural target of a descent at fixed `q` is a circle times `ℝ³`; `ℝ⁴` would need a limit in which the
  length of the circle grows without bound against the unit of length.

The first gives a proposal for the definition a conjecture needs. The conjecture cannot be proved or
refuted before that definition is made, and choosing it is for the owner.

## Proposed text change (owner's card)

- In `prop:haploid-aether-q-system`, replace the second open input by item 1 and item 3.
- State the aether of the main text as `O_q(SU(2))` with the coevaluation on truncations, as
  `def:quantum-universe` item 3 already does.
- In the reflection-positivity block, drop "descends to `ℝ⁴`" or restate it with `J` as data on a circle
  times `ℝ³`.

## Literature

- Høegh-Krohn, Landstad and Størmer (1981), for compact groups, and Boca (1995), for compact quantum
  groups: an ergodic action has a unique invariant state, the average over the Haar state. Items 1 and 3
  are the algebraic form of this over a commutative ring.
- Carpi, Gaudio, Giorgetti and Hillier, [arXiv:2211.12790](https://arxiv.org/abs/2211.12790): haploid
  algebras and Q-systems, as used in PR 17454.
- Osterwalder and Schrader (1973, 1975): the transfer operator of a reflection-positive theory on the
  line is a contraction.
