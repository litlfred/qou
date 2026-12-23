import MathlibExt.IdempotentRankAtStalk
import Mathlib.LinearAlgebra.Determinant

/-!
# A stably free module of rank one is free

Let `K` be a commutative ring, `φ : Kᵐ → Kᵐ⁺¹` a linear map with a left inverse `r`. Then
`y ↦ det (y, φ e₁, …, φ e_m)` takes the value `1` at some `w`, so `w, φ e₁, …, φ e_m` is a basis.
The vector `w` is explicit: with `b_o = det (x ↦ (x_o, r x))` the products `b_o det (e_p, φ e₁, …)`
are the entries of the idempotent `1 - φ r`, which has trace `1`.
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

/-- An alternating map does not see multiples of one vector added to the others. -/
theorem alternating_shear {W M : Type*} [AddCommGroup W] [Module K W] [AddCommGroup M] [Module K M]
    (f : W [⋀^Option ι]→ₗ[K] M) (x : W) (u : ι → W) (β : ι → K) :
    f (fun o => o.elim x fun i => u i + β i • x) = f (fun o => o.elim x u) := by
  have key : ∀ s : Finset ι, f (fun o => o.elim x fun i => if i ∈ s then u i + β i • x else u i) =
      f (fun o => o.elim x u) := fun s => by
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih =>
      let g : Option ι → W := fun o => o.elim x fun i => if i ∈ s then u i + β i • x else u i
      have h1 : (fun o : Option ι => o.elim x fun i =>
            if i ∈ insert a s then u i + β i • x else u i)
          = Function.update g (some a) (u a + β a • x) := by
        funext o
        cases o with
        | none => rw [Function.update_of_ne (by simp)]; rfl
        | some i =>
          by_cases hi : i = a
          · subst hi; simp
          · rw [Function.update_of_ne (by simpa using hi)]
            simp [g, Finset.mem_insert, hi]
      have h2 : Function.update g (some a) (u a) = g := by
        rw [Function.update_eq_self_iff]
        simp [g, ha]
      rw [h1, f.map_update_add, f.map_update_smul, h2,
        f.map_eq_zero_of_eq (Function.update g (some a) x) (i := none) (j := some a)
          (by rw [Function.update_of_ne (by simp), Function.update_self]; rfl) (by simp),
        smul_zero, add_zero]
      exact ih
  simpa using key Finset.univ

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

theorem det_mul_det (o : Option ι) (y : Option ι → K) :
    LinearMap.det ((LinearMap.pi fun p : Option ι => p.elim (LinearMap.proj o)
      fun i => LinearMap.proj i ∘ₗ r) : (Option ι → K) →ₗ[K] (Option ι → K)) * detWith φ y =
        y o - φ (r y) o := by
  let R : (Option ι → K) →ₗ[K] (Option ι → K) := LinearMap.pi fun p : Option ι =>
    p.elim (LinearMap.proj o) fun i => LinearMap.proj i ∘ₗ r
  let D := (Pi.basisFun K (Option ι)).det
  let u : ι → Option ι → K := fun i => Pi.single (some i) 1
  let x₀ : Option ι → K := Pi.single none 1
  have hD : D (fun p => p.elim x₀ u) = 1 := by
    rw [← (Pi.basisFun K (Option ι)).det_self]
    congr 1
    funext p
    cases p <;> simp [x₀, u]
  -- the images of the vectors under `R`
  have hφ : ∀ i, R (φ (Pi.single i 1)) = u i + φ (Pi.single i 1) o • x₀ := fun i => by
    funext p
    cases p with
    | none => simp [R, u, x₀]
    | some j => simp [R, u, x₀, h, Pi.single_apply]
  have hsum : ∑ i, r y i • φ (Pi.single i 1) o = φ (r y) o := by
    conv_rhs => rw [apply_eq_sum φ (r y), Finset.sum_apply]
    rfl
  have hy : R y = (y o - φ (r y) o) • x₀ + ∑ i, r y i • (u i + φ (Pi.single i 1) o • x₀) := by
    funext p
    rw [Pi.add_apply, Finset.sum_apply]
    cases p with
    | none =>
      have : ∑ i, (r y i • (u i + φ (Pi.single i 1) o • x₀)) none = φ (r y) o := by
        rw [← hsum]; exact Finset.sum_congr rfl fun i _ => by simp [u, x₀]
      rw [this]; simp [R, x₀]
    | some j => simp [R, u, x₀, Pi.single_apply]
  let v : ι → Option ι → K := fun i => u i + φ (Pi.single i 1) o • x₀
  have hup : ∀ z : Option ι → K, (fun p : Option ι => p.elim z v) =
      Function.update (fun p : Option ι => p.elim x₀ v) none z := fun z => by
    funext p
    cases p with
    | none => simp
    | some i => rw [Function.update_of_ne (by simp)]; rfl
  calc _ = LinearMap.det R * D (fun p => p.elim y fun i => φ (Pi.single i 1)) := by
        rw [detWith_apply]
    _ = D (fun p => p.elim (R y) v) := by
        rw [← Module.Basis.det_comp]
        congr 1
        funext p
        cases p with
        | none => rfl
        | some i => exact hφ i
    _ = y o - φ (r y) o := by
        rw [hy, hup, D.map_update_add, D.map_update_smul, D.map_update_sum]
        have h0 : ∑ i, D (Function.update (fun p : Option ι => p.elim x₀ v) none (r y i • v i)) =
            0 := Finset.sum_eq_zero fun i _ => by
          rw [D.map_update_smul, D.map_eq_zero_of_eq _ (i := none) (j := some i)
            (by rw [Function.update_self, Function.update_of_ne (by simp)]; rfl) (by simp),
            smul_zero]
        rw [h0, add_zero, ← hup, alternating_shear D x₀ u, hD, smul_eq_mul, mul_one]

/-- The trace of `1 - φ r` is `1`, so the vector of the `b_o` has determinant `1`. -/
theorem exists_det_eq_one : ∃ w, detWith φ w = 1 := by
  let b : Option ι → K := fun o => LinearMap.det ((LinearMap.pi fun p : Option ι =>
    p.elim (LinearMap.proj o) fun i => LinearMap.proj i ∘ₗ r) :
      (Option ι → K) →ₗ[K] (Option ι → K))
  refine ⟨b, ?_⟩
  have h1 : ∑ o, φ (r (Pi.single o 1)) o = Fintype.card ι := by
    have e : ∀ o, φ (r (Pi.single o 1)) o =
        ∑ i, r (Pi.single o 1) i * φ (Pi.single i 1) o := fun o => by
      conv_lhs => rw [apply_eq_sum φ (r (Pi.single o 1)), Finset.sum_apply]
      rfl
    simp_rw [e]
    rw [Finset.sum_comm]
    have e2 : ∀ i, ∑ o, r (Pi.single o 1) i * φ (Pi.single i 1) o = 1 := fun i => by
      have h2 := congrFun (h (Pi.single i 1)) i
      rw [apply_eq_sum r (φ (Pi.single i 1)), Finset.sum_apply, Pi.single_eq_same] at h2
      exact (Finset.sum_congr rfl fun o _ => mul_comm _ _).trans h2
    simp_rw [e2]
    simp
  rw [apply_eq_sum (detWith φ) b]
  have h3 : ∀ o, b o • detWith φ (Pi.single o 1) = 1 - φ (r (Pi.single o 1)) o := fun o => by
    rw [smul_eq_mul, det_mul_det h o, Pi.single_eq_same]
  simp_rw [h3]
  rw [Finset.sum_sub_distrib, h1]
  simp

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

omit [Fintype ι] [DecidableEq ι] h in
/-- **A stably free module of rank `t ≤ 1` is free.** -/
theorem nonempty_equiv_fin {P κ : Type*} [Fintype κ] [AddCommGroup P] [Module K P] {m t : ℕ}
    (e : (P × (Fin m → K)) ≃ₗ[K] (κ → K)) (ht : t ≤ 1)
    (hr : rankAtStalk (R := K) P = fun _ => t) : Nonempty (P ≃ₗ[K] (Fin t → K)) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · haveI := Module.subsingleton K P
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩
  let i : P →ₗ[K] (κ → K) := e.toLinearMap ∘ₗ LinearMap.inl K P (Fin m → K)
  let q : (κ → K) →ₗ[K] P := LinearMap.fst K P (Fin m → K) ∘ₗ e.symm.toLinearMap
  let j : (Fin m → K) →ₗ[K] (κ → K) := e.toLinearMap ∘ₗ LinearMap.inr K P (Fin m → K)
  let s : (κ → K) →ₗ[K] (Fin m → K) := LinearMap.snd K P (Fin m → K) ∘ₗ e.symm.toLinearMap
  have hq : ∀ x, q (i x) = x := fun x => by simp [q, i]
  have hP : Projective K P := Projective.of_split i q (LinearMap.ext hq)
  have hF : Module.Finite K P := Module.Finite.of_surjective q fun x => ⟨i x, hq x⟩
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
    obtain ⟨u, h1, h2⟩ := exists_generator_of_retract ek i q j s hq (fun c => by simp [s, j])
      (fun x => by simp [s, i]) (fun y => by
        have : ((e.symm y).1, (0 : Fin m → K)) + (0, (e.symm y).2) = e.symm y := by ext <;> simp
        show e _ + e _ = y
        rw [← map_add]
        exact (congrArg e this).trans (e.apply_symm_apply y))
    let f := LinearMap.toSpanSingleton K P u
    refine ⟨(LinearEquiv.ofBijective f ⟨?_, fun x => ?_⟩).symm ≪≫ₗ
      (LinearEquiv.funUnique (Fin 1) K K).symm⟩
    · exact (injective_iff_map_eq_zero _).2 fun c hc => h2 c hc
    · obtain ⟨c, hc⟩ := h1 x; exact ⟨c, hc.symm⟩

end StablyFreeCancel
