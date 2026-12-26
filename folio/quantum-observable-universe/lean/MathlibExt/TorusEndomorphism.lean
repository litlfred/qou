import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.Localization.Module

/-!
# Endomorphisms of the torus

A family `a : ι → ι → ℤ` of integer vectors gives the endomorphism `x ↦ (⟨a i, x⟩)_i` of
`(ℝ/ℤ)^ι`. It pulls the character of index `v` back to the character of index `∑ i, v i • a i`, and
it is onto when the family is linearly independent: over `ℚ` the coordinate equations
`⟨a i, y⟩ = r i` can then be solved, and a real right-hand side is a real combination of the
coordinate vectors. An injective additive map of `ℤ^ι` carries the coordinate vectors to such a
family. Bean qou-pddf.
-/

set_option autoImplicit false

namespace LatticeGreen

open UnitAddTorus

variable {ι : Type*} [Fintype ι]

/-- The endomorphism of the torus given by a family of integer vectors. -/
noncomputable def torusHom (a : ι → ι → ℤ) : UnitAddTorus ι →+ UnitAddTorus ι where
  toFun x i := ∑ j, a i j • x j
  map_zero' := by ext; simp
  map_add' x y := by ext i; simp [Finset.sum_add_distrib]

/-- The character of index `v` pulls back to the character of index `∑ i, v i • a i`. -/
theorem mFourier_torusHom (a : ι → ι → ℤ) (v : ι → ℤ) (x : UnitAddTorus ι) :
    mFourier v (torusHom a x) = mFourier (∑ i, v i • a i) x := by
  have hz : ∀ (n : ℤ) (y : UnitAddCircle), fourier n y = AddCircle.toCircle (n • y) := fun _ _ =>
    fourier_apply
  have hsum : ∀ g : ι → UnitAddCircle,
      ((AddCircle.toCircle (∑ i, g i) : Circle) : ℂ) = ∏ i, (AddCircle.toCircle (g i) : ℂ) :=
    fun g => map_prod (⟨⟨fun x => (AddCircle.toCircle x.toAdd : ℂ), by simp⟩,
      fun x y => by simp [AddCircle.toCircle_add]⟩ : Multiplicative UnitAddCircle →* ℂ)
      (fun i => Multiplicative.ofAdd (g i)) Finset.univ
  change ∏ i, fourier (v i) (∑ j, a i j • x j) = ∏ j, fourier ((∑ i, v i • a i) j) (x j)
  simp only [hz, ← hsum, Finset.smul_sum, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    Finset.sum_smul, smul_smul]
  rw [Finset.sum_comm]

/-- Linearly independent integer vectors: every system `⟨a i, y⟩ = r i` has a rational solution. -/
theorem exists_rat_solution [DecidableEq ι] {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a) (r : ι → ℚ) :
    ∃ y : ι → ℚ, ∀ i, ∑ j, (a i j : ℚ) * y j = r i := by
  let c : (ι → ℤ) →ₗ[ℤ] (ι → ℚ) := (Int.castAddHom ℚ).toIntLinearMap.compLeft ι
  have hc : LinearIndependent ℚ fun i => c (a i) :=
    (LinearIndependent.iff_fractionRing ℤ ℚ).1
      (ha.map' c (LinearMap.ker_eq_bot.2 fun u v h => funext fun j =>
        Int.cast_injective (α := ℚ) (congrFun h j)))
  let L : (ι → ℚ) →ₗ[ℚ] (ι → ℚ) := LinearMap.pi fun i => ∑ j, (a i j : ℚ) • LinearMap.proj j
  have hL : ∀ y i, L y i = ∑ j, (a i j : ℚ) * y j := fun y i => by simp [L]
  suffices h : LinearMap.range L = ⊤ by
    obtain ⟨y, hy⟩ := LinearMap.range_eq_top.1 h r
    exact ⟨y, fun i => by rw [← hL, hy]⟩
  by_contra hne
  obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
  have hfr : ∀ x : ι → ℚ, f x = ∑ i, x i * f (Pi.single i 1) := fun x => by
    conv_lhs => rw [pi_eq_sum_univ' x]
    simp
  refine hf (LinearMap.ext fun x => ?_)
  rw [hfr]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [Fintype.linearIndependent_iff.1 hc (fun i => f (Pi.single i 1)) (funext fun j => ?_) i,
    mul_zero]
  have h0 : f (L (Pi.single j 1)) = 0 := hle ⟨_, rfl⟩
  rw [hfr] at h0
  simpa [hL, Pi.single_apply, c, mul_comm] using h0

/-- Linearly independent integer vectors give a surjection of the torus. -/
theorem surjective_torusHom [DecidableEq ι] {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a) :
    Function.Surjective (torusHom a) := by
  intro u
  choose r hr using fun i => QuotientAddGroup.mk_surjective (u i)
  choose y hy using fun k => exists_rat_solution ha (Pi.single k 1)
  refine ⟨fun j => ((∑ k, r k * (y k j : ℝ) : ℝ) : UnitAddCircle), funext fun i => ?_⟩
  have h : ∑ j, (a i j : ℝ) * ∑ k, r k * (y k j : ℝ) = r i := by
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    have hk : ∀ k, ∑ j, (a i j : ℝ) * (r k * (y k j : ℝ)) = r k * (Pi.single k 1 : ι → ℚ) i :=
      fun k => by
        rw [← hy k i]; push_cast; rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => by ring
    simp only [hk, Pi.single_apply, apply_ite (Rat.cast : ℚ → ℝ), Rat.cast_one, Rat.cast_zero,
      mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [← hr i]
  change ∑ j, a i j • ((∑ k, r k * (y k j : ℝ) : ℝ) : UnitAddCircle) = ((r i : ℝ) : UnitAddCircle)
  rw [← h]
  simp only [← AddCircle.coe_zsmul, zsmul_eq_mul]
  exact (map_sum (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))) _ _).symm

/-- An additive map of `ℤ^ι` in coordinates. -/
theorem addHom_apply [DecidableEq ι] (φ : (ι → ℤ) →+ (ι → ℤ)) (v : ι → ℤ) :
    φ v = ∑ i, v i • φ (Pi.single i 1) := by
  conv_lhs => rw [pi_eq_sum_univ' v]
  simp only [map_sum, map_zsmul]

/-- An injective additive map of `ℤ^ι` carries the coordinate vectors to an independent family. -/
theorem linearIndependent_addHom [DecidableEq ι] {φ : (ι → ℤ) →+ (ι → ℤ)}
    (hφ : Function.Injective φ) : LinearIndependent ℤ fun i => φ (Pi.single i 1) :=
  Fintype.linearIndependent_iff.2 fun g hg i => by
    rw [← addHom_apply, ← map_zero φ] at hg
    exact congrFun (hφ hg) i

end LatticeGreen
