import Mathlib.Topology.Algebra.Module.LinearMap
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Linarith
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Order.Interval.Finset.Defs

/-!
# Slope decompositions and block triangular operators

A slope decomposition of `E` is a finite family of commuting projections `P μ`, `μ ∈ ℤ`, with sum
`1`. An operator `X : E → E'` has the blocks `P' μ X P ν`, from the slope `ν` to the slope `μ`. The
condition `Up k X` says that a nonzero block has `ν ≥ μ + k`. So `Up 0` is block triangular and
`Up 1` is strictly block triangular.
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

variable {R : Type*} [CommRing R]

/-- A decomposition of `E` by integral slopes. -/
structure Slopes (R : Type*) [CommRing R] (E : Type*) [AddCommGroup E] [Module R E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] where
  /-- a finite set which contains all slopes -/
  s : Finset ℤ
  /-- the projection to the part of slope `μ` -/
  P : ℤ → E →L[R] E
  P_mul : ∀ μ ν, P μ * P ν = if μ = ν then P μ else 0
  P_sum : ∑ μ ∈ s, P μ = 1

variable {E E' E'' : Type*} [AddCommGroup E] [Module R E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [AddCommGroup E'] [Module R E'] [TopologicalSpace E']
  [IsTopologicalAddGroup E'] [AddCommGroup E''] [Module R E''] [TopologicalSpace E'']
  [IsTopologicalAddGroup E'']

namespace Slopes

variable (σ : Slopes R E) (τ : Slopes R E') (ρ : Slopes R E'')

theorem P_apply (μ ν : ℤ) (x : E) : σ.P μ (σ.P ν x) = if μ = ν then σ.P μ x else 0 := by
  have h := DFunLike.congr_fun (σ.P_mul μ ν) x
  rw [ContinuousLinearMap.mul_apply] at h
  rw [h]; split_ifs <;> rfl

theorem sum_apply (x : E) : ∑ μ ∈ σ.s, σ.P μ x = x := by
  have h := DFunLike.congr_fun σ.P_sum x
  rwa [ContinuousLinearMap.sum_apply] at h

theorem P_eq_zero {μ : ℤ} (h : μ ∉ σ.s) : σ.P μ = 0 := by
  have h1 : σ.P μ * ∑ ν ∈ σ.s, σ.P ν = σ.P μ := by rw [σ.P_sum, mul_one]
  rw [← h1, mul_sum]
  exact sum_eq_zero fun ν hν => by rw [σ.P_mul, if_neg]; rintro rfl; exact h hν

/-- Two vectors with the same components are equal. -/
theorem ext_P {x y : E} (h : ∀ μ, σ.P μ x = σ.P μ y) : x = y := by
  rw [← σ.sum_apply x, ← σ.sum_apply y]
  exact sum_congr rfl fun μ _ => h μ

/-- The diagonal operator with the value `f μ` on the part of slope `μ`. -/
def dg [ContinuousConstSMul R E] (f : ℤ → R) : E →L[R] E := ∑ μ ∈ σ.s, f μ • σ.P μ

section dg

variable [ContinuousConstSMul R E]

theorem P_dg (f : ℤ → R) (μ : ℤ) (x : E) : σ.P μ (σ.dg f x) = f μ • σ.P μ x := by
  simp only [dg, ContinuousLinearMap.sum_apply, map_sum, ContinuousLinearMap.smul_apply, map_smul,
    P_apply]
  by_cases h : μ ∈ σ.s
  · rw [sum_eq_single_of_mem μ h fun ν _ hν => by rw [if_neg hν.symm, smul_zero], if_pos rfl]
  · rw [σ.P_eq_zero h]
    simp

theorem dg_P (f : ℤ → R) (μ : ℤ) (x : E) : σ.dg f (σ.P μ x) = f μ • σ.P μ x := by
  simp only [dg, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply, P_apply]
  by_cases h : μ ∈ σ.s
  · rw [sum_eq_single_of_mem μ h fun ν _ hν => by rw [if_neg hν, smul_zero], if_pos rfl]
  · rw [σ.P_eq_zero h]
    simp [h]

theorem dg_mul (f g : ℤ → R) : σ.dg f * σ.dg g = σ.dg fun μ => f μ * g μ := by
  ext x
  refine σ.ext_P fun μ => ?_
  rw [ContinuousLinearMap.mul_apply, P_dg, P_dg, P_dg, smul_smul]

theorem dg_one : σ.dg (fun _ => 1) = 1 := by
  simp only [dg, one_smul, σ.P_sum]

end dg

/-- Two operators with the same blocks are equal. -/
theorem ext_blk {X Y : E →L[R] E'}
    (h : ∀ μ ν x, τ.P μ (X (σ.P ν x)) = τ.P μ (Y (σ.P ν x))) : X = Y := by
  ext x
  refine τ.ext_P fun μ => ?_
  rw [← σ.sum_apply x, map_sum, map_sum, map_sum, map_sum]
  exact sum_congr rfl fun ν _ => h μ ν x

/-- A nonzero block of `X` goes from a slope `ν` to a slope `μ` with `ν ≥ μ + k`. -/
def Up (k : ℤ) (X : E →L[R] E') : Prop := ∀ μ ν, ν < μ + k → ∀ x, τ.P μ (X (σ.P ν x)) = 0

variable {σ τ ρ}

theorem Up.mono {k l : ℤ} {X : E →L[R] E'} (h : Up σ τ k X) (hl : l ≤ k) : Up σ τ l X :=
  fun μ ν hν => h μ ν (by linarith)

theorem Up.zero (k : ℤ) : Up σ τ k 0 := fun μ ν _ x => by
  rw [ContinuousLinearMap.zero_apply, map_zero]

theorem Up.add {k : ℤ} {X Y : E →L[R] E'} (h : Up σ τ k X) (h' : Up σ τ k Y) :
    Up σ τ k (X + Y) := fun μ ν hν x => by
  rw [ContinuousLinearMap.add_apply, map_add, h μ ν hν, h' μ ν hν, add_zero]

theorem Up.neg {k : ℤ} {X : E →L[R] E'} (h : Up σ τ k X) : Up σ τ k (-X) := fun μ ν hν x => by
  rw [ContinuousLinearMap.neg_apply, map_neg, h μ ν hν, neg_zero]

theorem Up.sub {k : ℤ} {X Y : E →L[R] E'} (h : Up σ τ k X) (h' : Up σ τ k Y) :
    Up σ τ k (X - Y) := by rw [sub_eq_add_neg]; exact h.add h'.neg

theorem Up.smul [ContinuousConstSMul R E'] {k : ℤ} {X : E →L[R] E'} (h : Up σ τ k X) (a : R) :
    Up σ τ k (a • X) := fun μ ν hν x => by
  rw [ContinuousLinearMap.smul_apply, map_smul, h μ ν hν, smul_zero]

theorem Up.sum {ι : Type*} {t : Finset ι} {k : ℤ} {X : ι → E →L[R] E'}
    (h : ∀ i ∈ t, Up σ τ k (X i)) : Up σ τ k (∑ i ∈ t, X i) := fun μ ν hν x => by
  rw [ContinuousLinearMap.sum_apply, map_sum]
  exact sum_eq_zero fun i hi => h i hi μ ν hν x

theorem Up.comp {k l : ℤ} {Y : E' →L[R] E''} {X : E →L[R] E'} (hY : Up τ ρ k Y)
    (hX : Up σ τ l X) : Up σ ρ (k + l) (Y.comp X) := fun μ ν hν x => by
  rw [ContinuousLinearMap.comp_apply, ← τ.sum_apply (X (σ.P ν x)), map_sum, map_sum]
  refine sum_eq_zero fun κ _ => ?_
  by_cases h : κ < μ + k
  · exact hY μ κ h _
  · rw [hX κ ν (by linarith), map_zero, map_zero]

theorem Up.one : Up σ σ 0 (1 : E →L[R] E) := fun μ ν hν x => by
  rw [ContinuousLinearMap.one_apply, P_apply, if_neg (by linarith)]

theorem Up.pow {X : E →L[R] E} (hX : Up σ σ 1 X) (n : ℕ) : Up σ σ n (X ^ n) := by
  induction n with
  | zero => exact pow_zero X ▸ Up.one
  | succ n ih => rw [pow_succ, Nat.cast_succ]; exact ih.comp hX

theorem Up.dg [ContinuousConstSMul R E] (f : ℤ → R) : Up σ σ 0 (σ.dg f) := fun μ ν hν x => by
  rw [P_dg, P_apply, if_neg (by linarith), smul_zero]

variable (σ τ)

/-- There is a height above which all blocks vanish. -/
theorem exists_height : ∃ K : ℕ, ∀ X : E →L[R] E', Up σ τ K X → X = 0 := by
  obtain ⟨a, ha⟩ := σ.s.bddAbove
  obtain ⟨b, hb⟩ := τ.s.bddBelow
  refine ⟨(a - b + 1).toNat, fun X hX => ext_blk σ τ fun μ ν x => ?_⟩
  rw [ContinuousLinearMap.zero_apply, map_zero]
  by_cases hμ : μ ∈ τ.s
  · by_cases hν : ν ∈ σ.s
    · have h1 := ha hν
      have h2 := hb hμ
      have h3 := Int.self_le_toNat (a - b + 1)
      exact hX μ ν (by linarith) x
    · rw [σ.P_eq_zero hν, ContinuousLinearMap.zero_apply, map_zero, map_zero]
  · rw [τ.P_eq_zero hμ, ContinuousLinearMap.zero_apply]

/-- The part of `X` which lowers the slope by `δ`. -/
def deg (δ : ℤ) (X : E →L[R] E') : E →L[R] E' :=
  ∑ μ ∈ τ.s, (τ.P μ).comp (X.comp (σ.P (μ + δ)))

theorem blk_deg (δ : ℤ) (X : E →L[R] E') (μ ν : ℤ) (x : E) :
    τ.P μ (deg σ τ δ X (σ.P ν x)) = if ν = μ + δ then τ.P μ (X (σ.P ν x)) else 0 := by
  simp only [deg, ContinuousLinearMap.sum_apply, map_sum, ContinuousLinearMap.comp_apply, P_apply]
  by_cases h : μ ∈ τ.s
  · rw [sum_eq_single_of_mem μ h fun κ _ hκ => if_neg hκ.symm, if_pos rfl]
    by_cases h2 : ν = μ + δ
    · rw [if_pos h2.symm, if_pos h2, h2]
    · rw [if_neg (Ne.symm h2), if_neg h2, map_zero, map_zero]
  · rw [τ.P_eq_zero h]
    simp

variable {σ τ}

theorem Up.sub_deg {k : ℤ} {X : E →L[R] E'} (hX : Up σ τ k X) :
    Up σ τ (k + 1) (X - deg σ τ k X) := fun μ ν hν x => by
  rw [ContinuousLinearMap.sub_apply, map_sub, blk_deg]
  split_ifs with h
  · exact sub_self _
  · rw [sub_zero, hX μ ν (lt_of_le_of_ne (by linarith) h)]

theorem Up.deg (δ : ℤ) (X : E →L[R] E') : Up σ τ δ (deg σ τ δ X) := fun μ ν hν x => by
  rw [blk_deg, if_neg hν.ne]

theorem deg_deg (δ : ℤ) (X : E →L[R] E') : deg σ τ δ (deg σ τ δ X) = deg σ τ δ X :=
  ext_blk σ τ fun μ ν x => by
    rw [blk_deg σ τ δ (deg σ τ δ X), blk_deg]
    split_ifs <;> rfl

/-- The unipotent operators are nilpotent perturbations of `1`. -/
theorem Up.isNilpotent {X : E →L[R] E} (hX : Up σ σ 1 X) : IsNilpotent X :=
  let ⟨K, hK⟩ := exists_height σ σ
  ⟨K, hK _ (hX.pow K)⟩

end Slopes

end MathlibExt.QAlien
