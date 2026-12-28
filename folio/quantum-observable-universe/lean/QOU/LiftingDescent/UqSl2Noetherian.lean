/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.LiftingDescent.UqSl2Bialgebra
import MathlibExt.GAlgebraTools

/-!
# `U_q(sl₂)` is Noetherian

For the presentation of `QOU.UqSl2.Uq` (`K K⁻¹ = K⁻¹ K = 1`, `K E = q² E K`, `K F = q⁻² F K`,
`E F = F E + c (K − K⁻¹)`), over any Noetherian commutative ring `R`, any unit `q` and any `c`:

* `isGRel`: with the generators in the order `F, K, K⁻¹, E` and the degree-lexicographic
  monomial order, `U_q(sl₂)` is a G-algebra: every pair commutes up to a unit, and the only
  correction, `c (K − K⁻¹)` in `E F`, has degree `1 < 2`.
* `isNoetherianRing`: `U_q(sl₂)` is **left Noetherian** (`GAlgebra.isNoetherianRing`).
* `isNoetherianRing_op`: it is **right Noetherian**, through the anti-automorphism
  `E ↦ E, F ↦ F, K ↦ K⁻¹` (`tau`).

No hypothesis on `c` is used, so this covers the restricted (`c = (q − q⁻¹)⁻¹`) and
non-restricted forms alike. Classical: Jantzen, *Lectures on quantum groups*, Ch. 4; Brown–
Goodearl, *Lectures on algebraic quantum groups*, I.6.
-/

set_option autoImplicit false

namespace QOU.UqSl2

open Finsupp

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-- The generators in the order `F, K, K⁻¹, E`. -/
def gens : Fin 4 → Uq q c
  | 0 => F q c
  | 1 => K q c
  | 2 => Kinv q c
  | 3 => E q c

theorem Kinv_F : Kinv q c * F q c = qz q 2 • (F q c * Kinv q c) := by
  rw [F_Kinv, smul_smul, ← qz_add]
  simp [qz]

/-- **`U_q(sl₂)` is a G-algebra** (generators `F < K < K⁻¹ < E`, degree-lexicographic order). -/
theorem isGRel : GAlgebra.IsGRel (R := R) (gens q c) MonomialOrder.degLex := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp at hij
  · -- K F
    refine ⟨(q ^ 2)⁻¹, ?_⟩
    show K q c * F q c - _ • (F q c * K q c) ∈ _
    rw [K_F, sub_self]; exact zero_mem _
  · -- K⁻¹ F
    refine ⟨q ^ (2 : ℤ), ?_⟩
    show Kinv q c * F q c - _ • (F q c * Kinv q c) ∈ _
    rw [Kinv_F, sub_self]; exact zero_mem _
  · -- E F
    refine ⟨1, ?_⟩
    show E q c * F q c - _ • (F q c * E q c) ∈ _
    rw [E_F, Units.val_one, one_smul, add_sub_cancel_left, smul_sub]
    have hK : K q c = GAlgebra.mono (gens q c) (single 1 1) := by
      rw [GAlgebra.mono_single]; rfl
    have hKi : Kinv q c = GAlgebra.mono (gens q c) (single 2 1) := by
      rw [GAlgebra.mono_single]; rfl
    rw [hK, hKi]
    exact sub_mem (GAlgebra.smul_mono_mem_Flt _ _ c (GAlgebra.degLex_single_lt _ _ _))
      (GAlgebra.smul_mono_mem_Flt _ _ c (GAlgebra.degLex_single_lt _ _ _))
  · -- K⁻¹ K
    refine ⟨1, ?_⟩
    show Kinv q c * K q c - _ • (K q c * Kinv q c) ∈ _
    rw [Kinv_K, K_Kinv, Units.val_one, one_smul, sub_self]; exact zero_mem _
  · -- E K
    refine ⟨q ^ (-2 : ℤ), ?_⟩
    show E q c * K q c - _ • (K q c * E q c) ∈ _
    rw [E_K, sub_self]; exact zero_mem _
  · -- E K⁻¹
    refine ⟨q ^ 2, ?_⟩
    show E q c * Kinv q c - _ • (Kinv q c * E q c) ∈ _
    rw [E_Kinv, sub_self]; exact zero_mem _

theorem adjoin_gens : Algebra.adjoin R (Set.range (gens q c)) = ⊤ := by
  suffices h : ∀ f, mk q c f ∈ Algebra.adjoin R (Set.range (gens q c)) by
    refine eq_top_iff.mpr fun z _ => ?_
    obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) z
    exact h f
  intro f
  induction f using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 g =>
    cases g
    · exact Algebra.subset_adjoin ⟨3, rfl⟩
    · exact Algebra.subset_adjoin ⟨0, rfl⟩
    · exact Algebra.subset_adjoin ⟨1, rfl⟩
    · exact Algebra.subset_adjoin ⟨2, rfl⟩
  | mul a b ha hb => rw [map_mul]; exact Subalgebra.mul_mem _ ha hb
  | add a b ha hb => rw [map_add]; exact Subalgebra.add_mem _ ha hb

/-- **`U_q(sl₂)` is left Noetherian** over any Noetherian commutative ring. -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (Uq q c) :=
  GAlgebra.isNoetherianRing (isGRel q c) (adjoin_gens q c)

/-- The anti-automorphism `E ↦ E, F ↦ F, K ↦ K⁻¹`, into `U_q(sl₂)ᵐᵒᵖ`. -/
def tau : Uq q c →ₐ[R] (Uq q c)ᵐᵒᵖ :=
  lift q c (MulOpposite.op (E q c)) (MulOpposite.op (F q c)) (MulOpposite.op (Kinv q c))
    (MulOpposite.op (K q c))
    (by rw [← MulOpposite.op_mul, K_Kinv, MulOpposite.op_one])
    (by rw [← MulOpposite.op_mul, Kinv_K, MulOpposite.op_one])
    (by rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, E_Kinv, MulOpposite.op_smul])
    (by rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, F_Kinv, MulOpposite.op_smul, q2i_eq_qz])
    (by
      rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, ← MulOpposite.op_sub, ← MulOpposite.op_smul,
        ← MulOpposite.op_add, E_F, smul_sub, smul_sub]
      congr 1
      abel)

theorem tau_surjective : Function.Surjective (tau q c) := by
  intro z
  obtain ⟨f, hf⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) z.unop
  rw [← MulOpposite.op_unop z, ← hf]
  clear hf z
  induction f using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp [AlgHom.commutes]⟩
  | grade1 g =>
    cases g
    · exact ⟨E q c, by simp [tau]; rfl⟩
    · exact ⟨F q c, by simp [tau]; rfl⟩
    · exact ⟨Kinv q c, by simp [tau]; rfl⟩
    · exact ⟨K q c, by simp [tau]; rfl⟩
  | mul a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨b' * a', by rw [map_mul, ha', hb', map_mul, MulOpposite.op_mul]⟩
  | add a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨a' + b', by rw [map_add, ha', hb', map_add, MulOpposite.op_add]⟩

/-- **`U_q(sl₂)` is right Noetherian**: `U_q(sl₂)ᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (Uq q c)ᵐᵒᵖ := by
  haveI := isNoetherianRing q c
  exact isNoetherianRing_of_surjective _ _ (tau q c).toRingHom (tau_surjective q c)

end

/-- **Every item of the page**: over a commutative Noetherian ring, for every unit `q` and every `c`,
the algebra `U_{q,c}` is left Noetherian and right Noetherian. -/
theorem noetherian_every_item {R : Type*} [CommRing R] [IsNoetherianRing R] (q : Rˣ) (c : R) :
    IsNoetherianRing (Uq q c) ∧ IsNoetherianRing (Uq q c)ᵐᵒᵖ :=
  ⟨isNoetherianRing q c, isNoetherianRing_op q c⟩

end QOU.UqSl2
