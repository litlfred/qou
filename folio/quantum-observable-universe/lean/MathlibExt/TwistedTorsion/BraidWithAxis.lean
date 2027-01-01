import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A braid on three strands together with its axis

Give every strand of a three-strand braid the holonomy `s`, a unit of a commutative ring `R`, and the axis of the closed
braid the holonomy `x`. The torsion of the complement of the closed braid and its axis is `det (x - M)`, where `M` is the
reduced Burau map, an endomorphism of `R × R`.

* `det_pair`: the determinant of an endomorphism of `R × R` is the value of the area form on the images of `(1, 0)` and
  `(0, 1)`.
* `axis_periodic`: for the word `σ₀σ₁σ₀` it is `x² - s³`.
* `axis_word`: for `σ₀ⁿσ₁⁻¹`; at `s = -1` it is `x² - (n + 2) x + 1` (`axis_word_neg_one`).
-/

set_option autoImplicit false

namespace TwistedTorsion.BraidWithAxis

open Finset

variable {R : Type*} [CommRing R]

/-- The area form of `R × R`. -/
def area (R : Type*) [CommRing R] : (R × R) [⋀^Fin 2]→ₗ[R] R where
  toFun v := (v 0).1 * (v 1).2 - (v 0).2 * (v 1).1
  map_update_add' v i a b := by fin_cases i <;> simp <;> ring
  map_update_smul' v i c a := by fin_cases i <;> simp <;> ring
  map_eq_zero_of_eq' v i k h hik := by
    have h1 : v 0 = v 1 := by fin_cases i <;> fin_cases k <;> simp_all
    rw [h1]; ring

/-- The determinant of an endomorphism of `R × R`. -/
theorem det_pair (F : Module.End R (R × R)) :
    LinearMap.det F = (F (1, 0)).1 * (F (0, 1)).2 - (F (1, 0)).2 * (F (0, 1)).1 := by
  let e := Module.Basis.finTwoProd R
  have h0 : area R e = 1 := by simp [area, e]
  have h1 : area R = e.det := by
    have := (area R).eq_smul_basis_det e
    rwa [h0, one_smul] at this
  have h2 := e.det_comp F e
  rw [e.det_self, mul_one, ← h1] at h2
  rw [← h2]
  simp [area, e]

/-- The reduced Burau maps of `σ₀`, `σ₁` and `σ₁⁻¹`. -/
def burau0 (s : Rˣ) : Module.End R (R × R) where
  toFun z := (-(s : R) * z.1 + z.2, z.2)
  map_add' z w := Prod.ext (by simp; ring) (by simp)
  map_smul' c z := Prod.ext (by simp; ring) (by simp)

@[inherit_doc burau0]
def burau1 (s : Rˣ) : Module.End R (R × R) where
  toFun z := (z.1, (s : R) * z.1 - s * z.2)
  map_add' z w := Prod.ext (by simp) (by simp; ring)
  map_smul' c z := Prod.ext (by simp) (by simp; ring)

@[inherit_doc burau0]
def burau1Inv (s : Rˣ) : Module.End R (R × R) where
  toFun z := (z.1, z.1 - ((s⁻¹ : Rˣ) : R) * z.2)
  map_add' z w := Prod.ext (by simp) (by simp; ring)
  map_smul' c z := Prod.ext (by simp) (by simp; ring)

@[simp] theorem burau0_apply (s : Rˣ) (z : R × R) : burau0 s z = (-(s : R) * z.1 + z.2, z.2) := rfl
@[simp] theorem burau1_apply (s : Rˣ) (z : R × R) : burau1 s z = (z.1, (s : R) * z.1 - s * z.2) := rfl
@[simp] theorem burau1Inv_apply (s : Rˣ) (z : R × R) : burau1Inv s z = (z.1, z.1 - ((s⁻¹ : Rˣ) : R) * z.2) := rfl

theorem burau1_mul_inv (s : Rˣ) : burau1 s * burau1Inv s = 1 := by
  refine LinearMap.ext fun z => Prod.ext rfl ?_
  have h : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  simp only [Module.End.mul_apply, burau1_apply, burau1Inv_apply, Module.End.one_apply]
  linear_combination z.2 * h

/-- The braid relation. -/
theorem burau_braid (s : Rˣ) : burau0 s * burau1 s * burau0 s = burau1 s * burau0 s * burau1 s := by
  refine LinearMap.ext fun z => Prod.ext ?_ ?_ <;>
    simp only [Module.End.mul_apply, burau0_apply, burau1_apply] <;> ring

/-- The torsion of the closed braid with its axis. -/
noncomputable def axisTorsion (M : Module.End R (R × R)) (x : R) : R := LinearMap.det (x • 1 - M)

/-- **The word** `σ₀σ₁σ₀` with its axis: `x² - s³`. -/
theorem axis_periodic (s : Rˣ) (x : R) :
    axisTorsion (burau0 s * burau1 s * burau0 s) x = x ^ 2 - (s : R) ^ 3 := by
  rw [axisTorsion, det_pair]; simp; ring

theorem burau0_pow (s : Rˣ) (n : ℕ) (z : R × R) :
    (burau0 s ^ n) z = ((-(s : R)) ^ n * z.1 + (∑ i ∈ range n, (-(s : R)) ^ i) * z.2, z.2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, sum_range_succ', burau0_apply]
    refine Prod.ext ?_ rfl
    simp only [pow_succ', ← mul_sum, pow_zero]
    ring

/-- **The words** `σ₀ⁿσ₁⁻¹` **with their axis.** -/
theorem axis_word (s : Rˣ) (n : ℕ) (x : R) :
    axisTorsion (burau0 s ^ n * burau1Inv s) x = x ^ 2
      - ((-(s : R)) ^ n + ∑ i ∈ range n, (-(s : R)) ^ i - ((s⁻¹ : Rˣ) : R)) * x
      - (-(s : R)) ^ n * ((s⁻¹ : Rˣ) : R) := by
  rw [axisTorsion, det_pair]
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, Module.End.mul_apply, burau0_pow,
    burau1Inv_apply, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

/-- At `s = -1` the torsion is the characteristic polynomial of a monodromy of trace `n + 2`. -/
theorem axis_word_neg_one (n : ℕ) (x : R) :
    axisTorsion (burau0 (-1 : Rˣ) ^ n * burau1Inv (-1)) x = x ^ 2 - ((n : R) + 2) * x + 1 := by
  rw [axis_word]; simp; ring

/-- A holonomy `t` of the axis only rescales its variable. -/
theorem axis_scale (M : Module.End R (R × R)) (t x : R) : axisTorsion (t • M) (t * x) = t ^ 2 * axisTorsion M x := by
  rw [axisTorsion, axisTorsion, det_pair, det_pair]; simp; ring

end TwistedTorsion.BraidWithAxis
