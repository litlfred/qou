/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.UqMinusA2PBW
import MathlibExt.GAlgebraTools

/-!
# `U_v^-(sl₃)` is Noetherian

With the root vector `F₁₂ = F₁F₂ − vF₂F₁` and the generators in the order `F₁, F₁₂, F₂`,
`U_v^-(sl₃)` is a G-algebra for the degree-lexicographic order: `F₁₂F₁ = v F₁F₁₂`,
`F₂F₁₂ = v F₁₂F₂` (the Serre relations) and `F₂F₁ = v⁻¹ F₁F₂ − v⁻¹ F₁₂`, whose correction has
degree `1 < 2` (`isGRel`). So over any Noetherian commutative ring and any unit `v` it is
**left Noetherian** (`isNoetherianRing`). It is **right Noetherian** because reversing products
fixes the Serre relations (`rev`, an anti-automorphism fixing `F₁, F₂`).
-/

set_option autoImplicit false

namespace QuantumWeight.A2

open Finsupp

variable {R : Type*} [CommRing R] (v : Rˣ)

/-- The generators `F₁, F₁₂, F₂`. -/
noncomputable def gens3 : Fin 3 → UqMinus cartan v
  | 0 => f1 v
  | 1 => f12 v
  | 2 => f2 v

theorem isGRel : GAlgebra.IsGRel (R := R) (gens3 v) MonomialOrder.degLex := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp at hij
  · refine ⟨v, ?_⟩
    show f12 v * f1 v - _ • (f1 v * f12 v) ∈ _
    rw [f12_mul_f1, sub_self]; exact zero_mem _
  · refine ⟨v⁻¹, ?_⟩
    show f2 v * f1 v - _ • (f1 v * f2 v) ∈ _
    rw [f2_mul_f1, sub_sub_cancel_left]
    have h : f12 v = GAlgebra.mono (gens3 v) (single 1 1) := by rw [GAlgebra.mono_single]; rfl
    rw [h]
    exact neg_mem (GAlgebra.smul_mono_mem_Flt _ _ _ (GAlgebra.degLex_single_lt _ _ _))
  · refine ⟨v, ?_⟩
    show f2 v * f12 v - _ • (f12 v * f2 v) ∈ _
    rw [f2_mul_f12, sub_self]; exact zero_mem _

theorem adjoin_gens3 : Algebra.adjoin R (Set.range (gens3 v)) = ⊤ := by
  suffices h : ∀ w, UqMinus.mk cartan v w ∈ Algebra.adjoin R (Set.range (gens3 v)) by
    refine eq_top_iff.mpr fun z _ => ?_
    obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel cartan v) z
    exact h w
  intro w
  induction w using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 i =>
    fin_cases i
    · exact Algebra.subset_adjoin ⟨0, rfl⟩
    · exact Algebra.subset_adjoin ⟨2, rfl⟩
  | mul a b ha hb => rw [map_mul]; exact Subalgebra.mul_mem _ ha hb
  | add a b ha hb => rw [map_add]; exact Subalgebra.add_mem _ ha hb

/-- **`U_v^-(sl₃)` is left Noetherian.** -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (UqMinus cartan v) :=
  GAlgebra.isNoetherianRing (isGRel v) (adjoin_gens3 v)

/-- Reversal of products, the anti-automorphism fixing `F₁, F₂`. -/
noncomputable def rev : UqMinus cartan v →ₐ[R] (UqMinus cartan v)ᵐᵒᵖ :=
  UqMinus.lift cartan v (fun i => MulOpposite.op (UqMinus.F cartan v i)) fun i j h => by
    have H := UqMinus.serre cartan v h
    rw [serreElt, serreLen_cartan h, serre_two] at H ⊢
    apply MulOpposite.unop_injective
    simp only [MulOpposite.unop_add, MulOpposite.unop_sub, MulOpposite.unop_mul,
      MulOpposite.unop_smul, MulOpposite.unop_op, MulOpposite.unop_zero]
    simp only [mul_assoc] at H ⊢
    rw [← H]
    abel

theorem rev_surjective : Function.Surjective (rev (R := R) v) := by
  intro z
  obtain ⟨w, hw⟩ := RingQuot.mkAlgHom_surjective R (Rel cartan v) z.unop
  rw [← MulOpposite.op_unop z, ← hw]
  clear hw z
  induction w using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp [AlgHom.commutes]⟩
  | grade1 i => exact ⟨UqMinus.F cartan v i, by simp [rev]; rfl⟩
  | mul a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨b' * a', by rw [map_mul, ha', hb', map_mul, MulOpposite.op_mul]⟩
  | add a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨a' + b', by rw [map_add, ha', hb', map_add, MulOpposite.op_add]⟩

/-- **`U_v^-(sl₃)` is right Noetherian.** -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (UqMinus cartan v)ᵐᵒᵖ := by
  haveI := isNoetherianRing v
  exact isNoetherianRing_of_surjective _ _ (rev v).toRingHom (rev_surjective v)

end QuantumWeight.A2
