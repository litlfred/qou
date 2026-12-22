import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import Mathlib.RingTheory.Ideal.Basic
import Mathlib.Algebra.Group.Submonoid.Membership
import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-!
# Braid words in a filtration of the Hecke algebra by ideals

Let `J 0, J 1, …` be ideals of a ring, and give an element `x` the level `min {ℓ | x ∈ J ℓ}`. A
unit lies in an ideal only if the ideal is the whole ring, so every unit has the same level, the
first `ℓ` at which `J ℓ` is everything (`level_of_isUnit`, `level_eq_of_isUnit`).

In the Hecke algebra `H_n(q)` with `q qi = 1` every generator is invertible, so every braid word is
a unit. The averaged letters `(σᵢ + σᵢ⁻¹)/2`, which are not braids, have square `((q + q⁻¹)/2)²`,
so they are units as soon as `q + q⁻¹` and `2` are. Hence every word in the letters `σᵢ`, `σᵢ⁻¹` and
their averages is a unit (`isUnit_of_mem_words`), and no filtration by ideals tells two such words
apart (`level_eq_of_mem_words`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.IdealFiltration

section Ring

variable {A : Type*} [Semiring A]

/-- The level of `x` in a sequence of ideals: the least `ℓ` with `x ∈ J ℓ`. -/
noncomputable def level (J : ℕ → Ideal A) (x : A) : ℕ := sInf {l | x ∈ J l}

/-- A unit lies in an ideal exactly when the ideal is the whole ring. -/
theorem mem_iff_of_isUnit {I : Ideal A} {x : A} (hx : IsUnit x) : x ∈ I ↔ I = ⊤ :=
  ⟨fun h => I.eq_top_of_isUnit_mem h hx, fun h => h ▸ Submodule.mem_top⟩

/-- The level of a unit is the first index at which the filtration is everything. -/
theorem level_of_isUnit (J : ℕ → Ideal A) {x : A} (hx : IsUnit x) :
    level J x = sInf {l | J l = ⊤} := by
  simp only [level, mem_iff_of_isUnit hx]

/-- All units have the same level. -/
theorem level_eq_of_isUnit (J : ℕ → Ideal A) {x y : A} (hx : IsUnit x) (hy : IsUnit y) :
    level J x = level J y := by
  rw [level_of_isUnit J hx, level_of_isUnit J hy]

end Ring

section Hecke

open Hecke

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ}

theorem isUnit_σ (hq : q * qi = 1) (i : Fin n) : IsUnit (σ R q qi n i) := by
  have h := σ_quadratic_qou R q qi n hq i
  refine ⟨⟨σ R q qi n i, σ R q qi n i - (q - qi) • 1, ?_, ?_⟩, rfl⟩
  · rw [mul_sub, h, mul_smul_comm, mul_one, add_sub_cancel_left]
  · rw [sub_mul, h, smul_mul_assoc, one_mul, add_sub_cancel_left]

theorem isUnit_σInv (hq : q * qi = 1) (i : Fin n) : IsUnit (σInv R q qi n i) := by
  obtain ⟨s, hs⟩ := isUnit_σ (n := n) hq i
  have h : (s : Hecke R q qi n) * σInv R q qi n i = 1 := by rw [hs]; exact σ_mul_σInv R q qi n hq i
  have e : σInv R q qi n i = ((s⁻¹ : (Hecke R q qi n)ˣ) : Hecke R q qi n) := by
    rw [← one_mul (σInv R q qi n i), ← s.inv_mul, mul_assoc, h, mul_one]
  rw [e]
  exact s⁻¹.isUnit

/-- The average of `σᵢ` and its inverse, for `t` with `2 t = 1`. -/
noncomputable def avg (t : R) (i : Fin n) : Hecke R q qi n :=
  t • (σ R q qi n i + σInv R q qi n i)

/-- The averaged letter squares to the scalar `(t (q + q⁻¹))²`. -/
theorem avg_mul_avg (hq : q * qi = 1) (t : R) (i : Fin n) :
    avg (q := q) (qi := qi) t i * avg t i = (t * (q + qi)) ^ 2 • 1 := by
  have h := σ_quadratic_qou R q qi n hq i
  simp only [avg, σInv, smul_mul_assoc, mul_smul_comm, add_mul, mul_add, sub_mul, mul_sub,
    one_mul, mul_one, h]
  match_scalars
  · ring
  · linear_combination (-4 * t ^ 2) * hq

theorem isUnit_avg (hq : q * qi = 1) {t : R} (ht : 2 * t = 1) (h2 : IsUnit (q + qi)) (i : Fin n) :
    IsUnit (avg (q := q) (qi := qi) t i) := by
  have h1 : IsUnit t := ⟨⟨t, 2, by rw [mul_comm]; exact ht, ht⟩, rfl⟩
  have hu : IsUnit ((t * (q + qi)) ^ 2) := (h1.mul h2).pow 2
  have hs : IsUnit (avg (q := q) (qi := qi) t i * avg t i) := by
    rw [avg_mul_avg hq t, ← Algebra.algebraMap_eq_smul_one]
    exact hu.map _
  exact (Commute.isUnit_mul_iff (Commute.refl _)).mp hs |>.1

/-- The words in the letters `σᵢ`, `σᵢ⁻¹` and their averages. -/
def words (R : Type*) [CommRing R] (q qi : R) (n : ℕ) (t : R) : Submonoid (Hecke R q qi n) :=
  Submonoid.closure
    (Set.range (σ R q qi n) ∪ Set.range (σInv R q qi n) ∪ Set.range (avg t))

/-- Every word is a unit. -/
theorem isUnit_of_mem_words (hq : q * qi = 1) {t : R} (ht : 2 * t = 1) (h2 : IsUnit (q + qi))
    {x : Hecke R q qi n} (hx : x ∈ words R q qi n t) : IsUnit x := by
  have h : words R q qi n t ≤ IsUnit.submonoid _ := by
    refine Submonoid.closure_le.2 ?_
    rintro _ ((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨i, rfl⟩)
    exacts [isUnit_σ hq i, isUnit_σInv hq i, isUnit_avg hq ht h2 i]
  exact h hx

/-- No filtration by ideals separates two words. -/
theorem level_eq_of_mem_words (hq : q * qi = 1) {t : R} (ht : 2 * t = 1) (h2 : IsUnit (q + qi))
    (J : ℕ → Ideal (Hecke R q qi n)) {x y : Hecke R q qi n} (hx : x ∈ words R q qi n t)
    (hy : y ∈ words R q qi n t) : level J x = level J y :=
  level_eq_of_isUnit J (isUnit_of_mem_words hq ht h2 hx) (isUnit_of_mem_words hq ht h2 hy)

end Hecke

end QOU.SchurWeyl.IdealFiltration
