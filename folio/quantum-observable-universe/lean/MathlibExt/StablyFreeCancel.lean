import MathlibExt.IdempotentRankAtStalk
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.LocalRing.ResidueField.Basic

/-!
# A stably free module of rank one is free

Let `K` be a commutative ring, `φ : Kᵐ → Kᵐ⁺¹` a linear map with a left inverse `r`. Then
`y ↦ det (y, φ e₁, …, φ e_m)` takes the value `1` at some `w`, so `w, φ e₁, …, φ e_m` is a basis.
Hence the complement `ker r` of the image of `φ` is free with one generator.

* `exists_det_eq_one`: the vector `w`;
* `exists_generator`: `ker r` is free on one generator;
* `exists_generator_of_retract`: the form used for a module `P` with `P ⊕ Kᵐ ≃ Kᵐ⁺¹`;
* `nonempty_equiv_fin`: a stably free module whose rank is `t ≤ 1` at every prime is free on `t`
  generators. (`StablyFreeRankOne` is the case of one free summand.)

-- Ref: [lam2006] Serre's Problem on Projective Modules, I.4.11
-/

set_option autoImplicit false

namespace StablyFreeCancel

open Module

variable {K : Type*} [CommRing K] {ι : Type*} [Fintype ι] [DecidableEq ι]
  (φ : (ι → K) →ₗ[K] (Option ι → K)) (r : (Option ι → K) →ₗ[K] (ι → K))

theorem apply_eq_sum {ι' M : Type*} [Fintype ι'] [DecidableEq ι'] [AddCommGroup M] [Module K M]
    (f : (ι' → K) →ₗ[K] M) (c : ι' → K) :
    f c = ∑ i, c i • f (Pi.single i (1 : K)) := by
  rw [f.pi_apply_eq_sum_univ c]
  refine Finset.sum_congr rfl fun i _ => ?_
  congr 2
  funext j
  simp [Pi.single_apply, eq_comm]

/-- Over a field `m` independent vectors of `Fᵐ⁺¹` can be completed to a basis. -/
theorem exists_det_ne_zero {F : Type*} [Field F] {v : ι → Option ι → F}
    (hv : LinearIndependent F v) : ∃ x : Option ι → F,
      (Pi.basisFun F (Option ι)).det (fun o => o.elim x v) ≠ 0 := by
  have hs : Submodule.span F (Set.range v) ≠ ⊤ := fun e => by
    have h1 := finrank_span_eq_card hv
    rw [e, finrank_top, finrank_fintype_fun_eq_card, Fintype.card_option] at h1
    omega
  obtain ⟨x, hx⟩ : ∃ x, x ∉ Submodule.span F (Set.range v) := by
    by_contra hx; push_neg at hx; exact hs (Submodule.eq_top_iff'.2 hx)
  have hu : LinearIndependent F (fun o : Option ι => o.elim x v) :=
    linearIndependent_option.2 ⟨hv, hx⟩
  exact ⟨x, (((Pi.basisFun F (Option ι)).is_basis_iff_det).1
    ⟨hu, hu.span_eq_top_of_card_eq_finrank' (by rw [finrank_fintype_fun_eq_card])⟩).ne_zero⟩

/-- `y ↦ det (y, φ e₁, …, φ e_m)`. -/
noncomputable def detWith : (Option ι → K) →ₗ[K] K :=
  (Pi.basisFun K (Option ι)).det.toMultilinearMap.toLinearMap
    (fun o => o.elim 0 fun i => φ (Pi.single i 1)) none

theorem detWith_apply (y : Option ι → K) : detWith φ y =
    (Pi.basisFun K (Option ι)).det (fun o => o.elim y fun i => φ (Pi.single i 1)) := by
  refine congrArg (Pi.basisFun K (Option ι)).det ?_
  funext o
  cases o with
  | none => exact Function.update_self _ _ _
  | some i => exact Function.update_of_ne (by simp) _ _

theorem detWith_apply_range (c : ι → K) : detWith φ (φ c) = 0 := by
  rw [apply_eq_sum φ c, map_sum]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [map_smul, detWith_apply,
    AlternatingMap.map_eq_zero_of_eq _ _ (i := none) (j := some i) rfl (by simp), smul_zero]

variable {φ r} (h : ∀ c, r (φ c) = c)
include h

theorem exists_det_eq_one : ∃ w, detWith φ w = 1 := by
  by_contra hw
  have hI : LinearMap.range (detWith φ) ≠ ⊤ := fun e => hw (by
    have : (1 : K) ∈ LinearMap.range (detWith φ) := e ▸ Submodule.mem_top
    exact this)
  obtain ⟨m, hm, hle⟩ := Ideal.exists_le_maximal (LinearMap.range (detWith φ) : Ideal K) hI
  letI : Field (K ⧸ m) := Ideal.Quotient.field m
  let π := Ideal.Quotient.mk m
  -- the images of `φ e_i` are independent
  let v : ι → Option ι → K ⧸ m := fun i o => π (φ (Pi.single i 1) o)
  have hr : ∀ y : Option ι → K, (∀ o, y o ∈ m) → ∀ i, r y i ∈ m := fun y hy i => by
    rw [apply_eq_sum r y, Finset.sum_apply]
    exact m.sum_mem fun o _ => Ideal.mul_mem_right _ _ (hy o)
  have hv : LinearIndependent (K ⧸ m) v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    choose c hc using fun i => Ideal.Quotient.mk_surjective (I := m) (g i)
    have h1 : ∀ o, φ c o ∈ m := fun o => by
      rw [← Ideal.Quotient.eq_zero_iff_mem, apply_eq_sum φ c, Finset.sum_apply, map_sum]
      refine Eq.trans ?_ (congrFun hg o)
      rw [Finset.sum_apply]
      refine Finset.sum_congr rfl fun i _ => ?_
      show π (c i * _) = g i * _
      rw [map_mul, ← hc i]
    have h2 := hr _ h1 i
    rw [h] at h2
    rw [← hc i]; exact Ideal.Quotient.eq_zero_iff_mem.2 h2
  obtain ⟨x, hx⟩ := exists_det_ne_zero hv
  choose y hy using fun o => Ideal.Quotient.mk_surjective (I := m) (x o)
  apply hx
  have h3 : π (detWith φ y) = 0 := Ideal.Quotient.eq_zero_iff_mem.2 (hle ⟨y, rfl⟩)
  rw [← h3, detWith_apply, Pi.basisFun_det_apply, Pi.basisFun_det_apply, RingHom.map_det]
  congr 1
  funext o p
  cases o with
  | none => exact (hy p).symm
  | some i => rfl

/-- **The complement of `Kᵐ` in `Kᵐ⁺¹` is free on one generator.** -/
theorem exists_generator : ∃ w, r w = 0 ∧ (∀ y, r y = 0 → ∃ c : K, y = c • w) ∧
    ∀ c : K, c • w = 0 → c = 0 := by
  obtain ⟨w, hw⟩ := exists_det_eq_one h
  have hw' : detWith φ (w - φ (r w)) = 1 := by rw [map_sub, detWith_apply_range, hw, sub_zero]
  have hb := ((Pi.basisFun K (Option ι)).is_basis_iff_det
    (v := fun o => o.elim w fun i => φ (Pi.single i 1))).2
    (by rw [← detWith_apply, hw]; exact isUnit_one)
  refine ⟨w - φ (r w), by rw [map_sub, h, sub_self], fun y hy => ?_, fun c hc => ?_⟩
  · have hy' : y ∈ Submodule.span K (Set.range fun o : Option ι =>
        o.elim w fun i => φ (Pi.single i 1)) := hb.2 ▸ Submodule.mem_top
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).1 hy'
    rw [Fintype.sum_option] at hc
    have e : ∑ i, c (some i) • φ (Pi.single i 1) = φ fun i => c (some i) :=
      (apply_eq_sum φ fun i => c (some i)).symm
    change c none • w + ∑ i, c (some i) • φ (Pi.single i 1) = y at hc
    rw [e] at hc
    refine ⟨c none, ?_⟩
    have h1 := congrArg r hc
    rw [map_add, map_smul, h, hy] at h1
    rw [smul_sub, ← map_smul φ, ← hc, eq_neg_of_add_eq_zero_right h1, map_neg, sub_eq_add_neg]
  · have := congrArg (detWith φ) hc
    rwa [map_smul, hw', map_zero, smul_eq_mul, mul_one] at this

omit h in
/-- **A module `P` with `P ⊕ F ≃ K^κ`, `F` free on `ι`, is free on one generator** when `κ` has one
element more than `ι`. -/
theorem exists_generator_of_retract {κ P : Type*} [AddCommGroup P] [Module K P]
    (e : κ ≃ Option ι) (i : P →ₗ[K] (κ → K)) (q : (κ → K) →ₗ[K] P)
    (j : (ι → K) →ₗ[K] (κ → K)) (s : (κ → K) →ₗ[K] (ι → K)) (hq : ∀ x, q (i x) = x)
    (hs : ∀ c, s (j c) = c) (hsi : ∀ x, s (i x) = 0) (ha : ∀ y, i (q y) + j (s y) = y) :
    ∃ u : P, (∀ x, ∃ c : K, x = c • u) ∧ ∀ c : K, c • u = 0 → c = 0 := by
  let E := LinearEquiv.funCongrLeft K K e
  obtain ⟨w, h1, h2, h3⟩ := exists_generator (φ := E.symm.toLinearMap ∘ₗ j)
    (r := s ∘ₗ E.toLinearMap) (fun c => by simp [hs])
  have hw : i (q (E w)) = E w := by
    have := ha (E w)
    rwa [show s (E w) = 0 from h1, map_zero, add_zero] at this
  refine ⟨q (E w), fun x => ?_, fun c hc => h3 c ?_⟩
  · obtain ⟨c, hc⟩ := h2 (E.symm (i x)) (by simp [hsi])
    refine ⟨c, ?_⟩
    rw [← map_smul, ← map_smul, ← hc, LinearEquiv.apply_symm_apply, hq]
  · apply E.injective
    rw [map_smul, map_zero, ← hw, ← map_smul, hc, map_zero]

/-- **A stably free module of rank `t ≤ 1` is free.** -/
theorem nonempty_equiv_fin {P κ : Type*} [Fintype κ] [AddCommGroup P] [Module K P] {m t : ℕ}
    (e : (P × (Fin m → K)) ≃ₗ[K] (κ → K)) (ht : t ≤ 1)
    (hr : rankAtStalk (R := K) P = fun _ => t) : Nonempty (P ≃ₗ[K] (Fin t → K)) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · haveI := Module.subsingleton K P
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩
  have hP : Projective K P := Projective.of_split (e.toLinearMap ∘ₗ LinearMap.inl K P (Fin m → K))
    (LinearMap.fst K P (Fin m → K) ∘ₗ e.symm.toLinearMap) (by ext x; simp)
  have hF : Module.Finite K P := Module.Finite.of_surjective
    (LinearMap.fst K P (Fin m → K) ∘ₗ e.symm.toLinearMap) (LinearMap.fst_surjective.comp e.symm.surjective)
  obtain ⟨p⟩ : Nonempty (PrimeSpectrum K) := inferInstance
  have hc : t + m = Fintype.card κ := by
    have h1 := congrFun (rankAtStalk_eq_of_equiv e) p
    rw [rankAtStalk_prod, Pi.add_apply, hr, IdempotentRankAtStalk.rankAtStalk_fun,
      IdempotentRankAtStalk.rankAtStalk_fun, Fintype.card_fin] at h1
    exact h1
  obtain rfl | rfl : t = 0 ∨ t = 1 := by omega
  · haveI := (rankAtStalk_eq_zero_iff_subsingleton (R := K) (M := P)).1 hr
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩
  · have ek : κ ≃ Option (Fin m) := (Fintype.equivFinOfCardEq (by omega : _ = m + 1)).trans
      (finSuccEquiv m)
    obtain ⟨u, h1, h2⟩ := exists_generator_of_retract ek
      (e.toLinearMap ∘ₗ LinearMap.inl K P (Fin m → K)) (LinearMap.fst K P (Fin m → K) ∘ₗ e.symm.toLinearMap)
      (e.toLinearMap ∘ₗ LinearMap.inr K P (Fin m → K)) (LinearMap.snd K P (Fin m → K) ∘ₗ e.symm.toLinearMap)
      (fun x => by simp) (fun c => by simp) (fun x => by simp) (fun y => by
        have : ((e.symm y).1, (0 : Fin m → K)) + (0, (e.symm y).2) = e.symm y := by ext <;> simp
        simp only [LinearMap.comp_apply, LinearMap.inl_apply, LinearMap.inr_apply,
          LinearMap.fst_apply, LinearMap.snd_apply, LinearEquiv.coe_coe]
        rw [← map_add, this, e.apply_symm_apply])
    refine ⟨(LinearEquiv.ofBijective (LinearMap.toSpanSingleton K P u) ⟨?_, fun x => ?_⟩).symm ≪≫ₗ
      (LinearEquiv.funUnique (Fin 1) K K).symm⟩
    · exact (injective_iff_map_eq_zero _).2 fun c hc => h2 c hc
    · obtain ⟨c, hc⟩ := h1 x; exact ⟨c, hc.symm⟩

end StablyFreeCancel
