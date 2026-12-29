import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import QOU.Confinement.operator_selection_lp
import QOU.Confinement.NucleonConventionDPositivity

/-!
# QOU.Confinement.ZeroNetDualH3

**Why the `H₃` operator-selection LP always reports a zero net-constraint
dual.** Bean `qou-augu`.

The operator-selection LP (`QOU.ParticleInteractions`) minimises `Σⱼ tⱼxⱼ`
subject to `Gx ≥ 0`, `Σⱼ xⱼ = n`; a dual is a pair `(y₀, s)` with
`tⱼ = y₀ + Σᵢ sᵢ G_{ij}`. In the committed `H₃(q)` witnesses the basis is
the normal form `(1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)`, `G_{ij} = tr(bᵢbⱼ)` is the
convention-D Markov trace form, and the cost is `tⱼ = tr(bⱼ)`. Since
`b₀ = 1`, the cost is row `0` of `G`.

This file proves, for that LP, that **every** dual has `y₀ = 0`. The proof
uses only:

* the exact Gram `gramDScaled q = (q² + 1)² · G`
  (`QOU.Confinement.gramDScaled`), written with the denominators cleared,
  so that no division appears;
* its exact radical, the q-antisymmetriser
  (`gramDScaled_mulVec_radical_eq_zero`);
* that the radical's coordinate sum, `(q - 1)(q² - q + 1)`, is not zero.

So the zero is neither a solver artefact nor a degenerate constraint
picked by the solver: the cost lies in the image of `G` through the
identity row, and the radical is orthogonal to it.

Ring-first: `R` is a commutative ring with no zero divisors; no order,
no field, no real number, no measured value.
-/

namespace QOU.Confinement

open QOU.ParticleInteractions

variable {R : Type*} [CommRing R]

private lemma sum_fin6' (f : Fin 6 → R) :
    ∑ j : Fin 6, f j =
      f ⟨0, by decide⟩ + f ⟨1, by decide⟩ + f ⟨2, by decide⟩ +
      f ⟨3, by decide⟩ + f ⟨4, by decide⟩ + f ⟨5, by decide⟩ := by
  rw [Fin.sum_univ_six]; rfl

/-- The coordinate sum of the cleared radical `(q³, -q², -q², q, q, -1)`. -/
theorem radicalVecScaled_sum (q : R) :
    ∑ j : Fin 6, radicalVecScaled q j = (q - 1) * (q ^ 2 - q + 1) := by
  rw [sum_fin6']
  simp only [radicalVecScaled]
  ring

/-- **The scaled `H₃` LP.** With the cost equal to row `0` of
`gramDScaled q`, every dual has `y₀ = 0`, provided
`(q - 1)(q² - q + 1) ≠ 0`. -/
theorem y_0_eq_zero_gramDScaled [NoZeroDivisors R] (q : R)
    (hq : (q - 1) * (q ^ 2 - q + 1) ≠ 0)
    {t : Fin 6 → R} {y_0 : R} {s : Fin 6 → R}
    (ht : ∀ j, t j = gramDScaled q 0 j)
    (dual : ∀ j, t j = y_0 + ∑ i, s i * gramDScaled q i j) :
    y_0 = 0 :=
  y_0_eq_zero_of_radical (v := radicalVecScaled q) ht
    (gramDScaled_mulVec_radical_eq_zero q)
    (by rw [radicalVecScaled_sum]; exact hq) dual

/-- **The `H₃` LP as the witnesses state it.** `G` is the convention-D
trace form, given only through `c · G = gramDScaled q` for some `c ≠ 0`
(in `ℚ(q)`, `c = (q² + 1)²`), and the cost is row `0` of `G`. Then every
dual of the LP has `y₀ = 0`. -/
theorem y_0_eq_zero_of_scaled_gram [NoZeroDivisors R] (q c : R)
    (hq : (q - 1) * (q ^ 2 - q + 1) ≠ 0) (hc : c ≠ 0)
    {G : Fin 6 → Fin 6 → R} (hG : ∀ i j, c * G i j = gramDScaled q i j)
    {t : Fin 6 → R} {y_0 : R} {s : Fin 6 → R}
    (ht : ∀ j, t j = G 0 j)
    (dual : ∀ j, t j = y_0 + ∑ i, s i * G i j) :
    y_0 = 0 := by
  have hcy : c * y_0 = 0 :=
    y_0_eq_zero_gramDScaled (t := fun j => c * t j) (s := s) q hq
      (fun j => by simp only; rw [ht j, hG])
      (fun j => by
        simp only
        rw [dual j, mul_add, Finset.mul_sum]
        congr 1
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [← hG]; ring)
  rcases mul_eq_zero.mp hcy with h | h
  · exact absurd h hc
  · exact h

/-- **A dual with `y₀ = 0` exists** for the same LP: `y = e₀`, read off
the identity row (`dualCertificateExists_of_cost_eq_gram_row`). Together
with `y_0_eq_zero_of_scaled_gram`, `y₀ = 0` is attained and forced. -/
theorem dual_exists_identity_row {G : Fin 6 → Fin 6 → R} {t : Fin 6 → R}
    (ht : ∀ j, t j = G 0 j) :
    ∀ j, t j = 0 + ∑ i, (if i = 0 then (1 : R) else 0) * G i j := by
  intro j
  simp [ht j, ite_mul]

end QOU.Confinement
