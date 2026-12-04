import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

/-!
# The 5₂ saddle sum rule: the algebraic skeleton

Algebraic half of `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` (per-theorem strangler,
shard S1-nuclear). Same namespace, so every old name still resolves. Everything here holds over
any commutative ring: the saddle cubic is the branch equation `y² = (1−y)³`; the cube-root
parameter `u³ + u² = 1` presents the saddle root `y = u³` and its reflection `1 − y = u²` at
once; the composed polynomials `X⁹ − 2X⁶ + 3X³ − 1` and `X⁶ − X⁴ + 2X² − 1` factor; and the
distribution relations, for an abstract `Li` carrying only the triplication / duplication
identity, sum over the orbit.

The logarithm branches, the flattened Rogers dilogarithm and the pentagon stay in the
transcendental file.
-/

namespace QOU.QBeta.FiveTwo

/-- The 5₂ saddle cubic **is** the branch equation `y² = (1−y)³`.

Both forms appear in the sources — GGM eq (233) at `x = 1` writes
`y² = (1−y)³`, GGMW eq (184) writes `(1−ξ)³ = ξ²`, and the corpus carries
`y³ − 2y² + 3y − 1`. They are the same equation, over any commutative ring:
no positivity, ordering, or archimedean structure is used. -/
theorem cubic_iff_sq_eq_cube {R : Type*} [CommRing R] (y : R) :
    y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 ↔ y ^ 2 = (1 - y) ^ 3 := by
  constructor <;> intro h <;> linear_combination h

/-- `u³ + u² = 1` gives `1 − u³ = u²`: the cube-root parameter presents the
saddle root `y = u³` and its reflection `1 − y` at once. -/
theorem one_sub_cube_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) : 1 - u ^ 3 = u ^ 2 := by
  linear_combination -hu

/-- **`y = u³` solves the saddle cubic.** The cofactor is the sextic factor of
`saddle_comp_cube_factor`, which is not a coincidence: it is the same
factorization seen from the other side. -/
theorem saddle_cubic_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) :
    (u ^ 3) ^ 3 - 2 * (u ^ 3) ^ 2 + 3 * u ^ 3 - 1 = 0 := by
  linear_combination (u ^ 6 - u ^ 5 + u ^ 4 - 2 * u ^ 3 + u ^ 2 + 1) * hu

/-- **`w = u²` solves `w³ − w² + 2w − 1`**, the minimal polynomial of `1 − y`. -/
theorem reflected_cubic_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) :
    (u ^ 2) ^ 3 - (u ^ 2) ^ 2 + 2 * u ^ 2 - 1 = 0 := by
  linear_combination (u ^ 3 - u ^ 2 + 1) * hu

/-- **`u⁵ = 1 − u`.** The reflection of the cube-root parameter is again a
power of it — the plastic-number identity `ρ⁻¹ + ρ⁻⁵ = 1`, where `u = ρ⁻¹`. -/
theorem pow_five_of_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) : u ^ 5 = 1 - u := by
  linear_combination (u ^ 2 - u + 1) * hu

/-- **The branch equation is trivial in the cube-root parameter.**

`y² = (1−y)³` — the content of `cubic_iff_sq_eq_cube`, and the source of every
branch subtlety in this file — collapses to `u⁶ = u⁶` once `y = u³`. -/
theorem branch_trivial_in_cubeRoot {R : Type*} [CommRing R] {u : R}
    (hu : u ^ 3 + u ^ 2 - 1 = 0) : (u ^ 3) ^ 2 = (1 - u ^ 3) ^ 3 := by
  rw [one_sub_cube_of_cubeRoot hu]; ring

/-- **`X⁹ − 2X⁶ + 3X³ − 1` is reducible.** The nine cube roots of the saddle
orbit are not a single new Galois orbit: they split as a cubic and a sextic.
This is what makes the distribution relation informative rather than vacuous. -/
theorem saddle_comp_cube_factor {R : Type*} [CommRing R] (X : R) :
    X ^ 9 - 2 * X ^ 6 + 3 * X ^ 3 - 1
      = (X ^ 3 + X ^ 2 - 1) * (X ^ 6 - X ^ 5 + X ^ 4 - 2 * X ^ 3 + X ^ 2 + 1) := by
  ring

/-- **`X⁶ − X⁴ + 2X² − 1` is reducible**, into *two* cubics — both of
discriminant `−23`, i.e. both generating the same field as `y`. -/
theorem reflected_comp_sq_factor {R : Type*} [CommRing R] (X : R) :
    X ^ 6 - X ^ 4 + 2 * X ^ 2 - 1 = (X ^ 3 - X ^ 2 + 1) * (X ^ 3 + X ^ 2 - 1) := by
  ring

/-- The two cubic factors of `reflected_comp_sq_factor` are exchanged by
`X ↦ −X`, so the second orbit is the negation of the first. -/
theorem cubeRoot_factor_neg {R : Type*} [CommRing R] (X : R) :
    X ^ 3 - X ^ 2 + 1 = -((-X) ^ 3 + (-X) ^ 2 - 1) := by ring

/-- Generating-polynomial form of `saddle_comp_cube_factor`. -/
theorem genPoly_saddle_comp_cube {R : Type*} [CommRing R] (z : R) :
    1 - 2 * z ^ 3 + 3 * z ^ 6 - z ^ 9
      = (1 + z - z ^ 3) * (1 - z + z ^ 2 - 2 * z ^ 3 + z ^ 4 + z ^ 6) := by
  ring

/-- Generating-polynomial form of `reflected_comp_sq_factor`. -/
theorem genPoly_reflected_comp_sq {R : Type*} [CommRing R] (z : R) :
    1 - z ^ 2 + 2 * z ^ 4 - z ^ 6 = (1 - z + z ^ 3) * (1 + z - z ^ 3) := by
  ring

/-- **The distribution relation, summed over the orbit.**

With `Li` abstract and carrying only the triplication identity
`Li (z³) = 3·(Li z + Li (ωz) + Li (ω²z))`, summing over the three cube-root
parameters gives `Σⱼ Li(yⱼ) = 3·S₉`, with `S₉` the `Li`-sum over the nine
numbers `ω^k uⱼ`.

On its own this is one equation in one new unknown, and that is all this
theorem says — it is deliberately as weak as its hypothesis. Its value is that
`saddle_comp_cube_factor` then splits `S₉` along a cubic and a sextic, so the
new unknown is not irreducibly new. Turning that split into a relation between
`Li₂` sums needs the analytic input this file does not have. -/
theorem sum_distribution_of_triplication
    {R : Type*} [CommRing R] (Li : R → R) (ω : R) (u : Fin 3 → R)
    (htrip : ∀ z : R, Li (z ^ 3) = 3 * (Li z + Li (ω * z) + Li (ω ^ 2 * z))) :
    (∑ j, Li ((u j) ^ 3))
      = 3 * ∑ j, (Li (u j) + Li (ω * u j) + Li (ω ^ 2 * u j)) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => htrip (u j)

/-- The same for duplication on `w = u²`, giving `Σⱼ Li(1 − yⱼ) = 2·S₆`. -/
theorem sum_distribution_of_duplication
    {R : Type*} [CommRing R] (Li : R → R) (u : Fin 3 → R)
    (hdup : ∀ z : R, Li (z ^ 2) = 2 * (Li z + Li (-z))) :
    (∑ j, Li ((u j) ^ 2)) = 2 * ∑ j, (Li (u j) + Li (-(u j))) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => hdup (u j)


end QOU.QBeta.FiveTwo
