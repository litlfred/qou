import BraidKnotOctonion.HeckeTranspositionExpansion
import HeckeTemperleyLieb.BraidMonoidTwist

/-!
# `∏Lᵢ = Δ²` for every `n`

In an algebra with generators `σ₀, σ₁, …` of the stable Hecke algebra (`HeckeGenerators`), let
`delta k = σ₀σ₁⋯σ_{k−1}` be the ascending word and `jmProd k = L₀L₁⋯L_{k−1}` the ordered product of
the Jucys–Murphy elements. Then `L₀L₁⋯Lₙ = (delta n)^{n+1}`, the full twist of `B_{n+1}`
(`jmProd_eq_delta_pow`).

This is `BraidMonoidTwist.ascPow_eq_murphyProd` at the generators `σ`: it needs the braid relations
only, so the Hecke relation is not used, and neither is `jmRaw_comm`. Commutativity makes the
product `L₀L₁⋯Lₙ` independent of the order of its factors; it does not identify it with the full
twist.

Refs:
- [wenzl1988] Hecke algebra representations.
-/

namespace QOU.BraidKnot.Hecke

open QOU.SchurWeyl

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {q : R}

/-- **Ascending word** `delta k = σ₀ σ₁ ⋯ σ_{k−1}`.  The full twist of `B_{n+1}` is
`(delta n)^{n+1}`. -/
def delta (H : HeckeGenerators R A q) : ℕ → A := BraidMonoidTwist.asc H.σ

@[simp] theorem delta_zero (H : HeckeGenerators R A q) : delta H 0 = 1 := rfl

theorem delta_succ (H : HeckeGenerators R A q) (k : ℕ) :
    delta H (k + 1) = delta H k * H.σ k := rfl

/-- The Murphy recursion of a monoid, at the Hecke generators. -/
theorem murphy_eq_jmRaw (H : HeckeGenerators R A q) : ∀ k, BraidMonoidTwist.murphy H.σ k = jmRaw H k
  | 0 => rfl
  | k + 1 => by rw [jmRaw_succ, ← murphy_eq_jmRaw H k]; rfl

/-- The ordered product `L₀ L₁ ⋯ L_{n−1}`.  The factors are multiplied in this order: `A` is not
commutative. -/
def jmProd (H : HeckeGenerators R A q) : ℕ → A := BraidMonoidTwist.murphyProd H.σ

@[simp] theorem jmProd_zero (H : HeckeGenerators R A q) : jmProd H 0 = 1 := rfl

theorem jmProd_succ (H : HeckeGenerators R A q) (n : ℕ) :
    jmProd H (n + 1) = jmProd H n * jmRaw H n := by
  rw [← murphy_eq_jmRaw]; rfl

/-- **`∏Lᵢ = Δ²`, for every `n`.**  `L₀L₁⋯Lₙ = (delta n)^{n+1}`, the full twist of `B_{n+1}`, from
the braid relations alone. -/
theorem jmProd_eq_delta_pow (H : HeckeGenerators R A q) (n : ℕ) :
    jmProd H (n + 1) = delta H n ^ (n + 1) :=
  (QOU.SchurWeyl.BraidMonoidTwist.ascPow_eq_murphyProd (N := n) (fun i _ => H.braid i)
    (fun i j h _ => (H.far j i (by omega)).symm) n le_rfl).symm

/-! ## Consistency with the hand-proved small cases -/

theorem delta_two (H : HeckeGenerators R A q) : delta H 2 = H.σ 0 * H.σ 1 := by
  simp [delta_succ]

/-- The `n = 2` case of `HeckeJucysMurphyElements.jmRaw_prod_two`, recovered from the general
theorem. -/
theorem jmProd_two_eq_fullTwist2 (H : HeckeGenerators R A q) :
    jmProd H 2 = fullTwist2 H := by
  rw [jmProd_eq_delta_pow H 1]
  simp [delta_succ, fullTwist2, pow_succ]

/-- The `n = 3` case of `HeckeJucysMurphyElements.jmRaw_prod_three`, recovered from the general
theorem — the hand proof there used one explicit braid move on a six-letter word; this one is the
`n = 2` instance of an induction. -/
theorem jmProd_three_eq_fullTwist3 (H : HeckeGenerators R A q) :
    jmProd H 3 = fullTwist3 H := by
  rw [jmProd_eq_delta_pow H 2, delta_two]
  rfl

end QOU.BraidKnot.Hecke
