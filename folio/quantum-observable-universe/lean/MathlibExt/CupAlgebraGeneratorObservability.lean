import MathlibExt.CupAlgebraNotNoetherianField
import Mathlib.FieldTheory.ChevalleyWarning
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Generator observability: a self-dual generator of rank `≥ 3` breaks Noetherianity

Ring-first form of the colour case of condition 3(b) for a degree-two coform. Let `E` be any cup
form on `n ≥ 3` generators over a commutative ring `R`, and suppose `R` maps onto a field `k`
that is finite or algebraically closed (every finitely generated commutative ring has a finite
residue field). Then the cup algebra `R⟨x₁, …, xₙ⟩/(Σ E_ij x_i x_j)` is not left Noetherian
(`not_isNoetherianRing_of_surjective`).

* `exists_flag_of_isotropic`: over any field, an isotropic `α ≠ 0` extends to the flag of
  `CupAlgebra.not_isNoetherianRing`.
* `exists_isotropic_finite`: over a finite field every quadratic form in `n ≥ 3` variables has a
  nonzero zero (Chevalley–Warning).
* `CupAlgebra.mapRingHom`, `isNoetherianRing_map`: the cup algebra over `R` maps onto the cup
  algebra over `k`, so Noetherianity descends.

Consequence (the N34 lead): if the flavoured universe asks the quadratic vacuum algebra of every
non-degenerate coform of the colour fundamental `W` to be Noetherian, then `W`, of rank three
by clause 4, has no non-degenerate coform: it is not self-dual.
-/

namespace CupAlgebra

section Field

variable {K : Type*} [Field K] {n : ℕ}

theorem exists_flag_of_isotropic (E : Fin n → Fin n → K) (hn : 3 ≤ n) (α : Fin n → K)
    (hα0 : α ≠ 0) (hα : ∑ i, ∑ j, E i j * α i * α j = 0) :
    ∃ α β u v : Fin n → K, ∑ i, ∑ j, E i j * α i * α j = 0 ∧
      ∑ i, ∑ j, E i j * β i * α j = 0 ∧ ∑ i, u i * α i = 1 ∧ ∑ i, u i * β i = 0 ∧
      ∑ i, v i * α i = 0 ∧ ∑ i, v i * β i = 1 := by
  -- the functional `w ↦ wᵀ E α`
  let f : (Fin n → K) →ₗ[K] K :=
    { toFun := fun w => ∑ i, ∑ j, E i j * w i * α j
      map_add' := fun w w' => by
        simp only [Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib]
      map_smul' := fun r w => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring)) }
  have hf : ∀ w, f w = ∑ i, ∑ j, E i j * w i * α j := fun _ => rfl
  -- its kernel has dimension at least `n − 1 ≥ 2`
  have hrk := LinearMap.finrank_range_add_finrank_ker f
  have hrange : Module.finrank K (LinearMap.range f) ≤ 1 := by
    simpa using Submodule.finrank_le (LinearMap.range f)
  rw [Module.finrank_fin_fun] at hrk
  have hker : 2 ≤ Module.finrank K (LinearMap.ker f) := by omega
  have hspan : Module.finrank K (K ∙ α) ≤ 1 := by
    rw [finrank_span_singleton hα0]
  obtain ⟨β, hβk, hβα⟩ : ∃ β ∈ LinearMap.ker f, β ∉ K ∙ α := by
    by_contra hcon
    push_neg at hcon
    have := Submodule.finrank_mono (show LinearMap.ker f ≤ K ∙ α from hcon)
    omega
  have hβ : ∑ i, ∑ j, E i j * β i * α j = 0 := by rw [← hf]; exact hβk
  -- `α, β` are independent: the map `(c₀, c₁) ↦ c₀ α + c₁ β` is injective
  let g₀ : (Fin 2 → K) →ₗ[K] (Fin n → K) :=
    { toFun := fun c => c 0 • α + c 1 • β
      map_add' := fun c c' => by simp only [Pi.add_apply, add_smul]; abel
      map_smul' := fun r c => by simp only [Pi.smul_apply, smul_eq_mul, mul_smul,
        RingHom.id_apply, smul_add] }
  have hinj : LinearMap.ker g₀ = ⊥ := by
    rw [LinearMap.ker_eq_bot']
    intro c hc
    change c 0 • α + c 1 • β = 0 at hc
    have h1 : c 1 = 0 := by
      by_contra h1
      apply hβα
      have hb : c 1 • β = -(c 0 • α) := eq_neg_of_add_eq_zero_right hc
      have : β = (-(c 1)⁻¹ * c 0) • α := by
        calc β = (c 1)⁻¹ • (c 1 • β) := by rw [smul_smul, inv_mul_cancel₀ h1, one_smul]
          _ = (-(c 1)⁻¹ * c 0) • α := by rw [hb, smul_neg, smul_smul, neg_mul, neg_smul]
      rw [this]
      exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self α)
    rw [h1, zero_smul, add_zero, smul_eq_zero] at hc
    have h0 : c 0 = 0 := hc.resolve_right hα0
    funext i
    fin_cases i
    · exact h0
    · exact h1
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective g₀ hinj
  have hgα : g α = ![1, 0] := by
    have := LinearMap.congr_fun hg ![1, 0]
    simpa [g₀] using this
  have hgβ : g β = ![0, 1] := by
    have := LinearMap.congr_fun hg ![0, 1]
    simpa [g₀] using this
  let e : Fin n → Fin n → K := fun i j => if i = j then 1 else 0
  refine ⟨α, β, fun i => g (e i) 0, fun i => g (e i) 1, hα, hβ, ?_, ?_, ?_, ?_⟩
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g α) 0
    rw [hgα] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g β) 0
    rw [hgβ] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g α) 1
    rw [hgα] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g β) 1
    rw [hgβ] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm


/-- **Chevalley–Warning.** Over a finite field a quadratic form in `n ≥ 3` variables has a
nonzero zero. -/
theorem exists_isotropic_finite [Fintype K] [DecidableEq K] (E : Fin n → Fin n → K) (hn : 3 ≤ n) :
    ∃ α : Fin n → K, α ≠ 0 ∧ ∑ i, ∑ j, E i j * α i * α j = 0 := by
  classical
  let f : MvPolynomial (Fin n) K :=
    ∑ i, ∑ j, MvPolynomial.C (E i j) * MvPolynomial.X i * MvPolynomial.X j
  have hdeg : f.totalDegree < Fintype.card (Fin n) := by
    rw [Fintype.card_fin]
    have : f.totalDegree ≤ 2 := by
      refine (MvPolynomial.totalDegree_finset_sum _ _).trans (Finset.sup_le fun i _ => ?_)
      refine (MvPolynomial.totalDegree_finset_sum _ _).trans (Finset.sup_le fun j _ => ?_)
      refine (MvPolynomial.totalDegree_mul _ _).trans ?_
      refine (add_le_add_right (MvPolynomial.totalDegree_mul _ _) _).trans ?_
      simp [MvPolynomial.totalDegree_C, MvPolynomial.totalDegree_X]
    omega
  have hdvd := char_dvd_card_solutions (ringChar K) hdeg
  by_contra hcon
  push_neg at hcon
  have huniq : ∀ x : {x : Fin n → K // MvPolynomial.eval x f = 0}, x = ⟨0, by simp [f]⟩ := by
    rintro ⟨x, hx⟩
    apply Subtype.ext
    by_contra hx0
    apply hcon x hx0
    simpa [f, MvPolynomial.eval_sum, mul_assoc] using hx
  have hcard : Fintype.card {x : Fin n → K // MvPolynomial.eval x f = 0} = 1 :=
    Fintype.card_eq_one_iff.mpr ⟨_, huniq⟩
  rw [hcard, Nat.dvd_one] at hdvd
  have := CharP.ringChar_ne_one (R := K)
  exact this hdvd

/-- Over a finite field the cup algebra on `n ≥ 3` generators is not left Noetherian. -/
theorem not_isNoetherianRing_finite [Fintype K] [DecidableEq K] (E : Fin n → Fin n → K)
    (hn : 3 ≤ n) : ¬ IsNoetherianRing (CupAlg E) := by
  obtain ⟨α, hα0, hα⟩ := exists_isotropic_finite E hn
  obtain ⟨α', β, u, v, h1, h2, h3, h4, h5, h6⟩ := exists_flag_of_isotropic E hn α hα0 hα
  exact not_isNoetherianRing α' β u v h1 h2 h3 h4 h5 h6

end Field

section BaseChange

variable {R : Type*} [CommRing R] {k : Type*} [CommRing k] {n : ℕ}

/-- The cup algebra over `R` maps to the cup algebra over `k` along `φ : R →+* k`. -/
noncomputable def mapRingHom (φ : R →+* k) (E : Fin n → Fin n → R) :
    CupAlg E →+* CupAlg (fun i j => φ (E i j)) := by
  letI : Algebra R (CupAlg (fun i j => φ (E i j))) := Algebra.compHom _ φ
  refine (RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun i => gen _ i), ?_⟩).toRingHom
  rintro _ _ ⟨⟩
  simp only [cup, map_sum, map_smul, map_mul, FreeAlgebra.lift_ι_apply, map_zero]
  have h := RingQuot.mkAlgHom_rel k (CupRel.cup (E := fun i j => φ (E i j)))
  simp only [cup, map_sum, map_smul, map_mul, map_zero] at h
  rw [← h]
  refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
  rfl

theorem mapRingHom_gen (φ : R →+* k) (E : Fin n → Fin n → R) (i : Fin n) :
    mapRingHom φ E (gen E i) = gen _ i := by
  simp only [mapRingHom, gen, AlgHom.toRingHom_eq_coe, RingHom.coe_coe,
    RingQuot.liftAlgHom_mkAlgHom_apply, FreeAlgebra.lift_ι_apply]

theorem mapRingHom_algebraMap (φ : R →+* k) (E : Fin n → Fin n → R) (r : R) :
    mapRingHom φ E (algebraMap R (CupAlg E) r) = algebraMap k _ (φ r) := by
  simp only [mapRingHom, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, AlgHom.commutes]
  rfl

theorem mapRingHom_surjective (φ : R →+* k) (hφ : Function.Surjective φ)
    (E : Fin n → Fin n → R) : Function.Surjective (mapRingHom φ E) := by
  intro y
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective k (CupRel (fun i j => φ (E i j))) y
  induction x using FreeAlgebra.induction with
  | grade0 c =>
    obtain ⟨r, rfl⟩ := hφ c
    exact ⟨algebraMap R _ r, by rw [mapRingHom_algebraMap, AlgHom.commutes]⟩
  | grade1 i => exact ⟨gen E i, by rw [mapRingHom_gen]; rfl⟩
  | mul a b ha hb =>
    obtain ⟨a', ha'⟩ := ha; obtain ⟨b', hb'⟩ := hb
    exact ⟨a' * b', by rw [map_mul, ha', hb', map_mul]⟩
  | add a b ha hb =>
    obtain ⟨a', ha'⟩ := ha; obtain ⟨b', hb'⟩ := hb
    exact ⟨a' + b', by rw [map_add, ha', hb', map_add]⟩

/-- **Generator observability, ring-first.** If `R` maps onto a finite field, the cup algebra
over `R` on `n ≥ 3` generators is not left Noetherian, for every cup form `E`. -/
theorem not_isNoetherianRing_of_finite_residue {K : Type*} [Field K] [Fintype K] [DecidableEq K]
    (φ : R →+* K) (hφ : Function.Surjective φ) (E : Fin n → Fin n → R) (hn : 3 ≤ n) :
    ¬ IsNoetherianRing (CupAlg E) := fun _ =>
  not_isNoetherianRing_finite _ hn
    (isNoetherianRing_of_surjective _ _ (mapRingHom φ E) (mapRingHom_surjective φ hφ E))

/-- The same with an algebraically closed residue field. -/
theorem not_isNoetherianRing_of_algClosed_residue {K : Type*} [Field K] [IsAlgClosed K]
    (φ : R →+* K) (hφ : Function.Surjective φ) (E : Fin n → Fin n → R) (hn : 3 ≤ n) :
    ¬ IsNoetherianRing (CupAlg E) := fun _ =>
  not_isNoetherianRing_of_three_le _ hn
    (isNoetherianRing_of_surjective _ _ (mapRingHom φ E) (mapRingHom_surjective φ hφ E))

end BaseChange

end CupAlgebra
