/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.FilteredSkewNoetherian
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.RingTheory.Adjoin.Polynomial.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# `U_q⁺(sl₃)` is left Noetherian, by two filtered skew extensions

Test case for `FilteredSkew.isNoetherianRing_closure`. In `U_q⁺(sl₃) = R⟨E₁, E₂⟩ / (Serre)`,
with `E₁₂ = E₁E₂ − q E₂E₁`:

* `B₀ = R[E₁]` is left Noetherian (a quotient of `R[X]`);
* `E₁₂ E₁ = q E₁ E₁₂`, so `B₁ = B₀⟨E₁₂⟩` is a filtered skew extension (`σ : E₁ ↦ q E₁`);
* `E₂ E₁ = q⁻¹ E₁ E₂ − q⁻¹ E₁₂` and `E₂ E₁₂ = q E₁₂ E₂`, so `B₁⟨E₂⟩ = U_q⁺(sl₃)` is a filtered
  skew extension (`σ : E₁ ↦ q⁻¹ E₁, E₂ ↦ q² E₂`).

The automorphisms are the grading automorphisms `E₁ ↦ a E₁, E₂ ↦ b E₂` (`scale`).
-/

set_option autoImplicit false

namespace UqPlusSl3

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "ι" => FreeAlgebra.ι R

/-- `q^k`. -/
abbrev u (k : ℤ) : R := ((q ^ k : Rˣ) : R)

/-- The quantum Serre relations. -/
inductive Rel : FreeAlgebra R (Fin 2) → FreeAlgebra R (Fin 2) → Prop
  | serre1 : Rel (ι 0 * (ι 0 * ι 1) - (u q 1 + u q (-1)) • (ι 0 * (ι 1 * ι 0)) +
      ι 1 * (ι 0 * ι 0)) 0
  | serre2 : Rel (ι 1 * (ι 1 * ι 0) - (u q 1 + u q (-1)) • (ι 1 * (ι 0 * ι 1)) +
      ι 0 * (ι 1 * ι 1)) 0

/-- `U_q⁺(sl₃)`. -/
abbrev Up : Type _ := RingQuot (Rel q)

/-- The generators. -/
noncomputable def E (i : Fin 2) : Up q := RingQuot.mkAlgHom R (Rel q) (ι i)

local notation "𝔼₁" => E q 0
local notation "𝔼₂" => E q 1

theorem serre1 : 𝔼₁ * (𝔼₁ * 𝔼₂) - (u q 1 + u q (-1)) • (𝔼₁ * (𝔼₂ * 𝔼₁)) +
    𝔼₂ * (𝔼₁ * 𝔼₁) = 0 := by
  simp only [E, ← map_mul, ← map_smul, ← map_sub, ← map_add]
  simpa using RingQuot.mkAlgHom_rel R (Rel.serre1 (R := R) (q := q))

theorem serre2 : 𝔼₂ * (𝔼₂ * 𝔼₁) - (u q 1 + u q (-1)) • (𝔼₂ * (𝔼₁ * 𝔼₂)) +
    𝔼₁ * (𝔼₂ * 𝔼₂) = 0 := by
  simp only [E, ← map_mul, ← map_smul, ← map_sub, ← map_add]
  simpa using RingQuot.mkAlgHom_rel R (Rel.serre2 (R := R) (q := q))

theorem u_mul (a b : ℤ) : u q a * u q b = u q (a + b) := by
  simp only [u, ← Units.val_mul, ← zpow_add]

theorem hu : u q 1 * u q (-1) = 1 := by rw [u_mul]; simp [u]

/-- The root vector. -/
noncomputable def E12 : Up q := 𝔼₁ * 𝔼₂ - u q 1 • (𝔼₂ * 𝔼₁)

local notation "𝔼₁₂" => E12 q

theorem E12_E1 : 𝔼₁₂ * 𝔼₁ = u q 1 • (𝔼₁ * 𝔼₁₂) := by
  have h := serre1 q
  simp only [E12, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-u q 1) • h - hu q • (𝔼₁ * (𝔼₂ * 𝔼₁))

theorem E2_E12 : 𝔼₂ * 𝔼₁₂ = u q 1 • (𝔼₁₂ * 𝔼₂) := by
  have h := serre2 q
  simp only [E12, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-u q 1) • h - hu q • (𝔼₂ * (𝔼₁ * 𝔼₂))

theorem E2_E1 : 𝔼₂ * 𝔼₁ = u q (-1) • (𝔼₁ * 𝔼₂) - u q (-1) • 𝔼₁₂ := by
  simp only [E12, smul_sub, smul_smul]
  rw [mul_comm (u q (-1)) (u q 1), hu, one_smul, sub_sub_cancel]

/-! ## Grading automorphisms -/

/-- Images of the generators under `scale`. -/
noncomputable def scaleGen (a b : R) : Fin 2 → Up q
  | 0 => a • 𝔼₁
  | 1 => b • 𝔼₂

/-- `E₁ ↦ a E₁, E₂ ↦ b E₂`. -/
noncomputable def scale (a b : R) : Up q →ₐ[R] Up q :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (scaleGen q a b), fun x y h => by
    cases h
    · simp only [map_mul, map_smul, map_sub, map_add, map_zero, FreeAlgebra.lift_ι_apply,
        scaleGen, smul_mul_assoc,
        mul_smul_comm, smul_smul]
      linear_combination (norm := module) (a * a * b) • serre1 q
    · simp only [map_mul, map_smul, map_sub, map_add, map_zero, FreeAlgebra.lift_ι_apply,
        scaleGen, smul_mul_assoc,
        mul_smul_comm, smul_smul]
      linear_combination (norm := module) (b * b * a) • serre2 q⟩

theorem scale_E1 (a b : R) : scale q a b 𝔼₁ = a • 𝔼₁ := by
  simp [scale, E]; rfl

theorem scale_E2 (a b : R) : scale q a b 𝔼₂ = b • 𝔼₂ := by
  simp [scale, E]; rfl

theorem scale_E12 (a b : R) : scale q a b 𝔼₁₂ = (a * b) • 𝔼₁₂ := by
  simp only [E12, map_sub, map_mul, map_smul, scale_E1, scale_E2, smul_mul_assoc, mul_smul_comm,
    smul_smul, smul_sub]
  congr 1
  · rw [mul_comm]
  · congr 1; ring

/-- `scale a b ∘ scale c d = id` when `a c = 1 = b d`. -/
theorem scale_scale {a b c d : R} (hac : a * c = 1) (hbd : b * d = 1) (x : Up q) :
    scale q a b (scale q c d x) = x := by
  have h : (scale q a b).comp (scale q c d) = AlgHom.id R (Up q) := by
    apply RingQuot.ringQuot_ext'
    apply FreeAlgebra.hom_ext
    funext i
    fin_cases i
    · change scale q a b (scale q c d 𝔼₁) = 𝔼₁
      rw [scale_E1, map_smul, scale_E1, smul_smul, mul_comm, hac, one_smul]
    · change scale q a b (scale q c d 𝔼₂) = 𝔼₂
      rw [scale_E2, map_smul, scale_E2, smul_smul, mul_comm, hbd, one_smul]
  exact congrArg (fun f : Up q →ₐ[R] Up q => f x) h

/-! ## The two filtered skew extensions -/

open FilteredSkew

/-- `B₀ = R[E₁]`. -/
noncomputable def B0 : Subring (Up q) := (Algebra.adjoin R {𝔼₁}).toSubring

theorem B0_eq : B0 q = Subring.closure (Set.range (algebraMap R (Up q)) ∪ {𝔼₁}) :=
  Algebra.adjoin_eq_ring_closure _

theorem algebraMap_mem_B0 (r : R) : algebraMap R (Up q) r ∈ B0 q :=
  Subalgebra.algebraMap_mem _ r

theorem E1_mem_B0 : 𝔼₁ ∈ B0 q := Algebra.subset_adjoin rfl

theorem smul_mem_B0 (r : R) {x : Up q} (hx : x ∈ B0 q) : r • x ∈ B0 q :=
  Subalgebra.smul_mem (Algebra.adjoin R {𝔼₁}) hx r

theorem B0_isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (B0 q) := by
  let e := Subalgebra.equivOfEq _ _ (Algebra.adjoin_singleton_eq_range_aeval R 𝔼₁).symm
  let f : Polynomial R →ₐ[R] Algebra.adjoin R {𝔼₁} :=
    e.toAlgHom.comp (Polynomial.aeval 𝔼₁).rangeRestrict
  have hf : Function.Surjective f :=
    e.surjective.comp (AlgHom.rangeRestrict_surjective _)
  exact isNoetherianRing_of_surjective (Polynomial R) (Algebra.adjoin R {𝔼₁}) f.toRingHom hf

/-- A grading automorphism maps `B₀` into `B₀`. -/
theorem scale_mem_B0 (a b : R) {x : Up q} (hx : x ∈ B0 q) : scale q a b x ∈ B0 q := by
  rw [B0_eq] at hx
  refine map_mem_closure (scale q a b).toRingHom (D := B0 q) (fun g hg => ?_) x hx
  rcases hg with ⟨r, rfl⟩ | hg
  · simpa using algebraMap_mem_B0 q r
  · rw [Set.mem_singleton_iff.mp hg]
    show scale q a b 𝔼₁ ∈ _
    rw [scale_E1]; exact smul_mem_B0 q a (E1_mem_B0 q)

/-- `B₁ = B₀⟨E₁₂⟩`. -/
noncomputable def B1 : Subring (Up q) := Subring.closure ((B0 q : Set (Up q)) ∪ {𝔼₁₂})

theorem B0_le_B1 : B0 q ≤ B1 q := fun _ h => Subring.subset_closure (Or.inl h)

theorem E12_mem_B1 : 𝔼₁₂ ∈ B1 q := Subring.subset_closure (Or.inr rfl)

/-- **Step 1.** `B₁ = B₀⟨E₁₂⟩` is left Noetherian. -/
theorem B1_isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (B1 q) := by
  haveI := B0_isNoetherianRing q
  refine isNoetherianRing_closure (σ := (scale q (u q 1) 1).toRingHom)
    (fun b hb => scale_mem_B0 q _ _ hb) (fun b hb => ?_) (fun b hb => ?_)
  · rw [B0_eq] at hb
    refine delta_mem_closure 𝔼₁₂ (scale q (u q 1) 1).toRingHom (D := B0 q) (B0_eq q).symm.le
      (fun b hb => scale_mem_B0 q _ _ ((B0_eq q).symm ▸ hb)) (fun g hg => ?_) b hb
    rcases hg with ⟨r, rfl⟩ | hg
    · simp [Algebra.commutes]
    · rw [Set.mem_singleton_iff.mp hg]
      show 𝔼₁₂ * 𝔼₁ - scale q (u q 1) 1 𝔼₁ * 𝔼₁₂ ∈ _
      rw [scale_E1, E12_E1, smul_mul_assoc, sub_self]; exact zero_mem _
  · refine ⟨scale q (u q (-1)) 1 b, scale_mem_B0 q _ _ hb, scale_scale q (hu q) (one_mul 1) b⟩

/-- A grading automorphism maps `B₁` into `B₁`. -/
theorem scale_mem_B1 (a b : R) {x : Up q} (hx : x ∈ B1 q) : scale q a b x ∈ B1 q := by
  refine map_mem_closure (scale q a b).toRingHom (D := B1 q) (fun g hg => ?_) x hx
  rcases hg with hg | hg
  · exact B0_le_B1 q (scale_mem_B0 q a b hg)
  · rw [Set.mem_singleton_iff.mp hg]
    show scale q a b 𝔼₁₂ ∈ _
    rw [scale_E12, Algebra.smul_def]
    exact (B1 q).mul_mem (B0_le_B1 q (algebraMap_mem_B0 q _)) (E12_mem_B1 q)

/-- **Step 2.** `B₁⟨E₂⟩` is left Noetherian. -/
theorem B2_isNoetherianRing [IsNoetherianRing R] :
    IsNoetherianRing (Subring.closure ((B1 q : Set (Up q)) ∪ {𝔼₂})) := by
  haveI := B1_isNoetherianRing q
  have hs1 : u q (-1) * u q 2 = u q 1 := by rw [u_mul]; norm_num
  refine isNoetherianRing_closure (σ := (scale q (u q (-1)) (u q 2)).toRingHom)
    (fun b hb => scale_mem_B1 q _ _ hb) (fun b hb => ?_) (fun b hb => ?_)
  · refine delta_mem_closure 𝔼₂ (scale q (u q (-1)) (u q 2)).toRingHom (D := B1 q) le_rfl
      (fun b hb => scale_mem_B1 q _ _ hb) (fun g hg => ?_) b hb
    rcases hg with hg | hg
    · rw [B0_eq] at hg
      refine delta_mem_closure 𝔼₂ (scale q (u q (-1)) (u q 2)).toRingHom (D := B1 q)
        ((B0_eq q).symm ▸ B0_le_B1 q)
        (fun b hb => B0_le_B1 q (scale_mem_B0 q _ _ ((B0_eq q).symm ▸ hb))) (fun g hg => ?_) g hg
      rcases hg with ⟨r, rfl⟩ | hg
      · simp [Algebra.commutes]
      · rw [Set.mem_singleton_iff.mp hg]
        show 𝔼₂ * 𝔼₁ - scale q (u q (-1)) (u q 2) 𝔼₁ * 𝔼₂ ∈ _
        rw [scale_E1, E2_E1, smul_mul_assoc, sub_sub_cancel_left, Algebra.smul_def]
        exact (B1 q).neg_mem ((B1 q).mul_mem (B0_le_B1 q (algebraMap_mem_B0 q _)) (E12_mem_B1 q))
    · rw [Set.mem_singleton_iff.mp hg]
      show 𝔼₂ * 𝔼₁₂ - scale q (u q (-1)) (u q 2) 𝔼₁₂ * 𝔼₂ ∈ _
      rw [scale_E12, hs1, E2_E12, smul_mul_assoc, sub_self]; exact zero_mem _
  · have h1 : u q (-1) * u q 1 = 1 := by rw [mul_comm]; exact hu q
    have h2 : u q 2 * u q (-2) = 1 := by rw [u_mul]; norm_num
    exact ⟨scale q (u q 1) (u q (-2)) b, scale_mem_B1 q _ _ hb, scale_scale q h1 h2 b⟩

theorem closure_eq_top : Subring.closure ((B1 q : Set (Up q)) ∪ {𝔼₂}) = ⊤ := by
  set C := Subring.closure ((B1 q : Set (Up q)) ∪ {𝔼₂})
  refine eq_top_iff.mpr fun z _ => ?_
  clear ‹z ∈ ⊤›
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q) z
  induction f using FreeAlgebra.induction with
  | grade0 r =>
    rw [AlgHom.commutes]
    exact Subring.subset_closure (Set.mem_union_left _ (B0_le_B1 q (algebraMap_mem_B0 q r)))
  | grade1 i =>
    fin_cases i
    · exact Subring.subset_closure (Set.mem_union_left _ (B0_le_B1 q (E1_mem_B0 q)))
    · exact Subring.subset_closure (Set.mem_union_right _ rfl)
  | mul a b ha hb => rw [map_mul]; exact C.mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact C.add_mem ha hb

/-- **`U_q⁺(sl₃)` is left Noetherian** (via two filtered skew extensions of `R[E₁]`). -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (Up q) := by
  haveI := B2_isNoetherianRing q
  set C := Subring.closure ((B1 q : Set (Up q)) ∪ {𝔼₂})
  refine isNoetherianRing_of_surjective C (Up q) C.subtype fun z => ?_
  have hz : z ∈ C := by rw [show C = ⊤ from closure_eq_top q]; exact Subring.mem_top z
  exact ⟨⟨z, hz⟩, rfl⟩

end UqPlusSl3
