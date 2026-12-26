import MathlibExt.CupAlgebraNoetherian
import MathlibExt.VacuumAlgebraRankTwo

/-!
# A non-degenerate vacuum algebra is Noetherian exactly in rank at most two

Let `R` be a nonzero commutative Noetherian ring, `M` a free `R`-module of rank `n`, and
`w ∈ M ⊗ M` a non-degenerate element: its coefficient array in a basis has an inverse. Then the
vacuum algebra `T(M)/(w)` is left and right Noetherian if and only if `n ≤ 2`
(`isNoetherianAlg_iff`).

* `n ≥ 3`: `VacuumAlgebra.rank_le_two_of_isNoetherianRing`, for every `w`.
* `n = 2`: `CupAlgebra.isNoetherianRing_two`, a twist of the polynomial ring in two variables.
* `n ≤ 1`: the algebra is a quotient of `R[X]`.

Zhang, *Non-Noetherian regular rings of dimension 2*, Proc. AMS 126 (1998), Thm. 0.2, is the case of
a field. No measured value enters.
-/

set_option autoImplicit false

namespace MathlibExt.VacuumAlgebra

open TensorProduct Module

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] {n : ℕ}

theorem relator_eq_sum (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    relator R w = ∑ i, ∑ j, coformCoeffs b w i j •
      (TensorAlgebra.ι R (b i) * TensorAlgebra.ι R (b j)) := by
  have hw : w = ∑ i, ∑ j, coformCoeffs b w i j • (b i ⊗ₜ[R] b j) := by
    conv_lhs => rw [← (b.tensorProduct b).sum_repr w, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Basis.tensorProduct_apply]; rfl
  conv_lhs => rw [hw]
  simp only [relator, map_sum, map_smul, TensorProduct.lift.tmul]
  rfl

/-- **The cup algebra maps onto the vacuum algebra**, `xᵢ ↦ bᵢ`. -/
noncomputable def ofCupAlg (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    CupAlgebra.CupAlg (coformCoeffs b w) →ₐ[R] Vac R w :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun i => mk R w (TensorAlgebra.ι R (b i)), by
    rintro _ _ ⟨⟩
    have h := mk_relator R w
    rw [relator_eq_sum b w] at h
    simp only [map_sum, map_smul, map_mul] at h
    simp only [CupAlgebra.cup, map_sum, map_smul, map_mul, FreeAlgebra.lift_ι_apply, map_zero]
    exact h⟩

theorem ofCupAlg_gen (b : Basis (Fin n) R M) (w : M ⊗[R] M) (i : Fin n) :
    ofCupAlg b w (CupAlgebra.gen _ i) = mk R w (TensorAlgebra.ι R (b i)) := by
  simp [ofCupAlg, CupAlgebra.gen, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem ofCupAlg_surjective (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    Function.Surjective (ofCupAlg b w) := by
  intro z
  obtain ⟨t, rfl⟩ := mk_surjective R w z
  change mk R w t ∈ (ofCupAlg b w).range
  induction t using TensorAlgebra.induction with
  | algebraMap r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | ι x =>
    rw [← b.sum_repr x]
    simp only [map_sum, map_smul]
    exact Subalgebra.sum_mem _ fun i _ => Subalgebra.smul_mem _
      ((ofCupAlg b w).mem_range.mpr ⟨_, ofCupAlg_gen b w i⟩) _
  | mul a c ha hc => rw [map_mul]; exact Subalgebra.mul_mem _ ha hc
  | add a c ha hc => rw [map_add]; exact Subalgebra.add_mem _ ha hc

theorem isNoetherianAlg_of_surjective {A B : Type*} [Ring A] [Ring B] (f : A →+* B)
    (hf : Function.Surjective f) (h : IsNoetherianAlg A) : IsNoetherianAlg B := by
  haveI := h.1
  haveI := h.2
  exact ⟨isNoetherianRing_of_surjective _ _ f hf, isNoetherianRing_of_surjective _ _ f.op fun z => by
    obtain ⟨a, ha⟩ := hf z.unop
    exact ⟨MulOpposite.op a, MulOpposite.unop_injective ha⟩⟩

/-- A cup algebra on at most one generator is a quotient of `R[X]`. -/
theorem isNoetherianAlg_cup_of_le_one [IsNoetherianRing R] (hn : n ≤ 1) (E : Fin n → Fin n → R) :
    IsNoetherianAlg (CupAlgebra.CupAlg E) := by
  have h : ∃ x : CupAlgebra.CupAlg E, ∀ i, CupAlgebra.gen E i = x := by
    obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
    · exact ⟨0, fun i => i.elim0⟩
    · exact ⟨CupAlgebra.gen E 0, fun i => by rw [Subsingleton.elim i 0]⟩
  obtain ⟨x, hx⟩ := h
  refine isNoetherianAlg_of_surjective (Polynomial.aeval (R := R) x).toRingHom (fun z => ?_)
    (isNoetherianAlg_of_comm (Polynomial R))
  obtain ⟨t, rfl⟩ := RingQuot.mkAlgHom_surjective R (CupAlgebra.CupRel E) z
  change _ ∈ (Polynomial.aeval (R := R) x).range
  induction t using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 i => exact ⟨Polynomial.X, by simp only [Polynomial.aeval_X]; exact (hx i).symm⟩
  | mul a c ha hc => rw [map_mul]; exact Subalgebra.mul_mem _ ha hc
  | add a c ha hc => rw [map_add]; exact Subalgebra.add_mem _ ha hc

/-- `w` is **non-degenerate** in the basis `b`: its coefficient array has a right inverse. -/
def Nondegenerate (b : Basis (Fin n) R M) (w : M ⊗[R] M) : Prop :=
  ∃ F : Fin n → Fin n → R, ∀ i k, ∑ j, coformCoeffs b w i j * F j k = if i = k then 1 else 0

/-- **Rank at most two suffices.** -/
theorem isNoetherianAlg_of_le_two [IsNoetherianRing R] (hn : n ≤ 2) (b : Basis (Fin n) R M)
    {w : M ⊗[R] M} (hw : Nondegenerate b w) : IsNoetherianAlg (Vac R w) := by
  refine isNoetherianAlg_of_surjective (ofCupAlg b w).toRingHom (ofCupAlg_surjective b w) ?_
  obtain hn | rfl : n ≤ 1 ∨ n = 2 := by omega
  · exact isNoetherianAlg_cup_of_le_one hn _
  · obtain ⟨F, hF⟩ := hw
    set E := coformCoeffs b w
    have hE : IsUnit (E 0 0 * E 1 1 - E 0 1 * E 1 0) := by
      refine isUnit_iff_exists_inv.mpr ⟨F 0 0 * F 1 1 - F 0 1 * F 1 0, ?_⟩
      have h00 := hF 0 0
      have h01 := hF 0 1
      have h10 := hF 1 0
      have h11 := hF 1 1
      simp only [Fin.sum_univ_two, if_true, zero_ne_one, one_ne_zero, if_false]
        at h00 h01 h10 h11
      linear_combination (E 1 0 * F 0 1 + E 1 1 * F 1 1) * h00 + h11 -
        (E 1 0 * F 0 0 + E 1 1 * F 1 0) * h01
    exact ⟨CupAlgebra.isNoetherianRing_two E hE, CupAlgebra.isNoetherianRing_op_two E hE⟩

/-- **The vacuum algebra of a non-degenerate element is Noetherian exactly in rank at most two.** -/
theorem isNoetherianAlg_iff [Nontrivial R] [IsNoetherianRing R] (b : Basis (Fin n) R M)
    {w : M ⊗[R] M} (hw : Nondegenerate b w) : IsNoetherianAlg (Vac R w) ↔ n ≤ 2 :=
  ⟨fun h => rank_le_two_of_isNoetherianRing b w h.1, fun h => isNoetherianAlg_of_le_two h b hw⟩

end MathlibExt.VacuumAlgebra
