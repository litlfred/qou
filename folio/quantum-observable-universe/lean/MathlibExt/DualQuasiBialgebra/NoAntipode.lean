import MathlibExt.DualQuasiBialgebra.ComeasuringQuotients

/-!
# The comeasuring dual quasi-bialgebras have no antipode

A dual quasi-Hopf algebra is a dual quasi-bialgebra with a linear map `S` and functionals `α`, `β` such
that `S(a₁) α(a₂) a₃ = α(a) 1`, `a₁ β(a₂) S(a₃) = β(a) 1` and
`φ(a₁, S a₃, a₅) β(a₂) α(a₄) = ε(a)`. The paper calls the algebras of its section 6 dual quasi-Hopf
algebras without giving `S`. For the comeasuring algebra itself, its quasi-commutative quotient and
its diagonal quotient there is none (`isEmpty_quasiAntipode_comeasuring` and the two statements after
it): the algebra map to `R` that sends every generator to `0` forces `α` to vanish on the generators.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, sections 2 and 6
(arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section Definition

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

/-- `a ⊗ b ⊗ c ⊗ d ⊗ e ↦ β(b) α(d) a ⊗ S(c) ⊗ e`. -/
noncomputable def antipodeMap (S : H →ₗ[R] H) (α β : H →ₗ[R] R) :
    H ⊗[R] (H ⊗[R] (H ⊗[R] (H ⊗[R] H))) →ₗ[R] H ⊗[R] (H ⊗[R] H) :=
  TensorProduct.map LinearMap.id ((TensorProduct.lid R _).toLinearMap ∘ₗ TensorProduct.map β
    (TensorProduct.map S ((TensorProduct.lid R _).toLinearMap ∘ₗ TensorProduct.map α LinearMap.id)))

/-- `a ↦ a₁ ⊗ a₂ ⊗ a₃ ⊗ a₄ ⊗ a₅`. -/
noncomputable def comul₅ (R H : Type*) [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H] :
    H →ₗ[R] H ⊗[R] (H ⊗[R] (H ⊗[R] (H ⊗[R] H))) :=
  TensorProduct.map LinearMap.id (TensorProduct.map LinearMap.id
    (TensorProduct.map LinearMap.id comul)) ∘ₗ
      TensorProduct.map LinearMap.id (TensorProduct.map LinearMap.id comul) ∘ₗ
        TensorProduct.map LinearMap.id comul ∘ₗ comul

/-- The antipode data of a dual quasi-Hopf algebra. The paper also asks for
`φ⁻¹(S a₁, a₃, S a₅) α(a₂) β(a₄) = ε(a)`, which the results below do not need. -/
structure QuasiAntipode (Q : DualQuasiBialgebra R H) where
  /-- The antipode. -/
  S : H →ₗ[R] H
  /-- The first functional. -/
  α : H →ₗ[R] R
  /-- The second functional. -/
  β : H →ₗ[R] R
  /-- `S(a₁) α(a₂) a₃ = α(a) 1`. -/
  left : ∀ a, Q.mul (TensorProduct.map S ((TensorProduct.lid R H).toLinearMap ∘ₗ
    TensorProduct.map α LinearMap.id ∘ₗ comul) (comul a)) = α a • Q.one
  /-- `a₁ β(a₂) S(a₃) = β(a) 1`. -/
  right : ∀ a, Q.mul (TensorProduct.map LinearMap.id ((TensorProduct.lid R H).toLinearMap ∘ₗ
    TensorProduct.map β S ∘ₗ comul) (comul a)) = β a • Q.one
  /-- `φ(a₁, S a₃, a₅) β(a₂) α(a₄) = ε(a)`. -/
  unit : ∀ a, Q.φ.1 (antipodeMap S α β (comul₅ R H a)) = counit (R := R) a

end Definition

variable {R ι G : Type*} [CommRing R] [Monoid G] [Fintype ι] [DecidableEq ι] (φ : UnitCocycle₃ G R)
  (deg : ι → G) (E : Set (Free R (ι × ι))) [Admissible φ deg E]

/-- If an algebra map to `R` kills the generators of every column `b` with `t_bj ≠ 0`, then there is no
antipode. -/
theorem isEmpty_quasiAntipode [Nontrivial R] (f : QuasiPresented φ deg E →ₗ[R] R) (hf : IsAlg f)
    (j : ι) (h : ∀ b, Presented.gen (assocRel φ deg ∪ E) (b, j) = 0 ∨
      ∀ a, f (Presented.gen _ (a, b)) = 0) : IsEmpty (QuasiAntipode (quasiPresented φ deg E)) := by
  refine ⟨fun T => ?_⟩
  let t : ι × ι → QuasiPresented φ deg E := Presented.gen _
  have hΔ : ∀ i k, comul (R := R) (t (i, k)) = ∑ a, t (i, a) ⊗ₜ t (a, k) :=
    Presented.comul_gen _
  have hα : ∀ k, (∀ a, f (t (a, k)) = 0) → ∀ i, T.α (t (i, k)) = 0 := by
    intro k hk i
    have h1 := congrArg f (T.left (t (i, k)))
    rw [hΔ, map_smul] at h1
    simp only [map_sum, TensorProduct.map_tmul, LinearMap.comp_apply, hΔ, LinearMap.id_apply,
      LinearEquiv.coe_coe, TensorProduct.lid_tmul, TensorProduct.tmul_sum, TensorProduct.tmul_smul,
      map_smul] at h1
    have h2 : ∀ x y : QuasiPresented φ deg E,
        f ((quasiPresented φ deg E).mul (x ⊗ₜ y)) = f x * f y := hf.map_mul
    have h3 : f (quasiPresented φ deg E).one = 1 := hf.map_one
    simp only [h2, h3, hk, mul_zero, Finset.sum_const_zero, smul_eq_mul] at h1
    exact (h1.trans (_root_.mul_one _)).symm
  have h4 := T.unit (t (j, j))
  have h5 : antipodeMap T.S T.α T.β (comul₅ R _ (t (j, j))) = 0 := by
    simp only [comul₅, LinearMap.comp_apply, hΔ, map_sum, TensorProduct.map_tmul, LinearMap.id_apply,
      TensorProduct.tmul_sum, antipodeMap, LinearEquiv.coe_coe, TensorProduct.lid_tmul]
    refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => Finset.sum_eq_zero fun c _ =>
      Finset.sum_eq_zero fun d _ => ?_
    rcases h d with hd | hd
    · rw [show t (d, j) = 0 from hd]; simp
    · rw [hα d hd]; simp
  rw [h5, map_zero] at h4
  have h6 : counit (R := R) (t (j, j)) = 1 := (Presented.counit_gen _ _ _).trans (if_pos rfl)
  exact zero_ne_one (h4.trans h6)

omit [Fintype ι] [DecidableEq ι] in
/-- An algebra map `R{tᵢⱼ} → R` that kills the generators with a degree different from `1` takes a word
to `0`, or both degrees of the word are `1`. -/
theorem character_word (s : ι × ι → R) (hs : ∀ x, s x = 0 ∨ deg x.1 = 1 ∧ deg x.2 = 1)
    (w : Word (ι × ι)) :
    freeLift (R := R) s (δ R w) = 0 ∨ lDeg deg w = 1 ∧ rDeg deg w = 1 := by
  have hf : IsAlg (freeLift (R := R) s) := isAlg_freeLift _
  induction w using Word.induction with
  | one => exact Or.inr ⟨map_one _, map_one _⟩
  | gen x => exact (hs x).imp (fun h => (freeLift_δ _ _).trans h) id
  | mul u v hu hv =>
    rw [← δ_mul, hf.map_mul]
    rcases hu with hu | hu
    · exact Or.inl (by rw [hu, zero_mul])
    rcases hv with hv | hv
    · exact Or.inl (by rw [hv, mul_zero])
    exact Or.inr ⟨by rw [map_mul, hu.1, hv.1, _root_.mul_one],
      by rw [map_mul, hu.2, hv.2, _root_.mul_one]⟩

/-- `isEmpty_quasiAntipode` for the algebra map with values `s` on the generators. -/
theorem isEmpty_quasiAntipode_of_character [Nontrivial R] (s : ι × ι → R)
    (hs : ∀ x, s x = 0 ∨ deg x.1 = 1 ∧ deg x.2 = 1) (hE : ∀ x ∈ E, freeLift (R := R) s x = 0)
    (j : ι) (h : ∀ b, Presented.gen (assocRel φ deg ∪ E) (b, j) = 0 ∨ ∀ a, s (a, b) = 0) :
    IsEmpty (QuasiAntipode (quasiPresented φ deg E)) := by
  have hf : IsAlg (freeLift (R := R) s) := isAlg_freeLift _
  have hF : ∀ x ∈ assocRel φ deg ∪ E, freeLift (R := R) s x = 0 := by
    rintro x (⟨a, b, c, rfl⟩ | hx)
    · rw [map_sub, map_smul, map_smul, hf.map_mul, hf.map_mul, hf.map_mul, hf.map_mul]
      rcases character_word deg s hs a with ha | ha
      · simp [ha]
      rcases character_word deg s hs b with hb | hb
      · simp [hb]
      rcases character_word deg s hs c with hc | hc
      · simp [hc]
      rw [ha.1, hb.1, hc.1, ha.2, hb.2, hc.2, mul_assoc, sub_self]
    · exact hE x hx
  exact isEmpty_quasiAntipode φ deg E (Presented.desc _ hf hF) (Presented.isAlg_desc _ _ _) j
    fun b => (h b).imp_right fun hb a => (freeLift_δ _ _).trans (hb a)

/-- There is no antipode if the relations have no constant term. -/
theorem isEmpty_quasiAntipode_of_augmentation [Nontrivial R] [Nonempty ι]
    (hE : ∀ x ∈ E, freeLift (R := R) (fun _ : ι × ι => (0 : R)) x = 0) :
    IsEmpty (QuasiAntipode (quasiPresented φ deg E)) :=
  isEmpty_quasiAntipode_of_character φ deg E _ (fun _ => Or.inl rfl) hE
    (Nonempty.some inferInstance) fun _ => Or.inr fun _ => rfl

omit [DecidableEq ι] in
theorem augmentation_comeasureRel (c : ι → ι → ι → R) {x : Free R (ι × ι)} (hx : x ∈ comeasureRel c) :
    freeLift (R := R) (fun _ : ι × ι => (0 : R)) x = 0 := by
  obtain ⟨i, j, k, rfl⟩ := hx
  have hf : IsAlg (freeLift (R := R) (fun _ : ι × ι => (0 : R))) := isAlg_freeLift _
  have hg : ∀ x, freeLift (R := R) (fun _ : ι × ι => (0 : R)) (δ R (Word.gen x)) = 0 := fun x =>
    freeLift_δ _ _
  simp [hf.map_mul, hg]

/-- **Correction to Proposition 6.1**: the comeasuring dual quasi-bialgebra has no antipode. -/
theorem isEmpty_quasiAntipode_comeasuring [Nontrivial R] [Nonempty ι] (c : ι → ι → ι → R)
    [Fact (∀ i j k, deg i * deg j ≠ deg k → c i j k = 0)] :
    IsEmpty (QuasiAntipode (quasiPresented φ deg (comeasureRel c))) :=
  isEmpty_quasiAntipode_of_augmentation φ deg _ fun _ => augmentation_comeasureRel c

/-- **Correction to Proposition 6.4**: the diagonal quotient has no antipode. -/
theorem isEmpty_quasiAntipode_diag [Nontrivial R] [Nonempty ι] (c : ι → ι → ι → R)
    [Fact (∀ i j k, deg i * deg j ≠ deg k → c i j k = 0)] :
    IsEmpty (QuasiAntipode (quasiPresented φ deg (comeasureRel c ∪ diagRel R ι))) :=
  isEmpty_quasiAntipode_of_augmentation φ deg _ fun x hx => by
    rcases hx with hx | ⟨i, j, -, rfl⟩
    · exact augmentation_comeasureRel c hx
    · exact freeLift_δ _ _

/-- **Correction to Proposition 6.2**: the quasi-commutative quotient has no antipode. -/
theorem isEmpty_quasiAntipode_comm {G : Type*} [CommMonoid G] (φ : UnitCocycle₃ G R) (deg : ι → G)
    [Nontrivial R] [Nonempty ι] (c : ι → ι → ι → R)
    [Fact (∀ i j k, deg i * deg j ≠ deg k → c i j k = 0)] (r : G → G → Rˣ) :
    IsEmpty (QuasiAntipode (quasiPresented φ deg (comeasureRel c ∪ commRel deg r))) :=
  isEmpty_quasiAntipode_of_augmentation φ deg _ fun x hx => by
    rcases hx with hx | ⟨a, b, rfl⟩
    · exact augmentation_comeasureRel c hx
    · have hf : IsAlg (freeLift (R := R) (fun _ : ι × ι => (0 : R))) := isAlg_freeLift _
      rw [map_sub, map_smul, map_smul, hf.map_mul, hf.map_mul]
      rcases character_word deg (fun _ => (0 : R)) (fun _ => Or.inl rfl) a with ha | ha
      · simp [ha]
      rcases character_word deg (fun _ => (0 : R)) (fun _ => Or.inl rfl) b with hb | hb
      · simp [hb]
      rw [ha.1, hb.1, ha.2, hb.2, mul_comm, sub_self]

/-- **Correction to Proposition 6.5**: the reduced quotient has no antipode when the product of two
basis elements different from `1` has no component along `1` and there is such an element, as for
`R[x]/(x²)`. -/
theorem isEmpty_quasiAntipode_reduced [Nontrivial R] (c : ι → ι → ι → R)
    [Fact (∀ i j k, deg i * deg j ≠ deg k → c i j k = 0)] {o j : ι} [Fact (deg o = 1)] (hj : j ≠ o)
    (h0 : ∀ i k, c i o k = if i = k then 1 else 0) (h0' : ∀ i k, c o i k = if i = k then 1 else 0)
    (hc : ∀ i j, i ≠ o → j ≠ o → c i j o = 0) :
    IsEmpty (QuasiAntipode (quasiPresented φ deg (comeasureRel c ∪ unitRel R o))) := by
  have ho : deg o = 1 := Fact.out
  let s : ι × ι → R := fun x => if x.1 = o ∧ x.2 = o then 1 else 0
  refine isEmpty_quasiAntipode_of_character φ deg _ s (fun x => ?_) (fun x hx => ?_) j fun b => ?_
  · by_cases h : x.1 = o ∧ x.2 = o
    · exact Or.inr ⟨by rw [h.1, ho], by rw [h.2, ho]⟩
    · exact Or.inl (if_neg h)
  · have hf : IsAlg (freeLift (R := R) s) := isAlg_freeLift _
    have hg : ∀ i j, freeLift (R := R) s (δ R (Word.gen (i, j))) =
        if i = o ∧ j = o then 1 else 0 := fun i j => freeLift_δ _ _
    rcases hx with ⟨i, j, k, rfl⟩ | rfl | ⟨i, hi, rfl | rfl⟩
    · rw [map_sub, sub_eq_zero]
      simp only [map_sum, map_smul, hf.map_mul, hg, smul_eq_mul]
      have hl : ∑ a, c i j a * (if k = o ∧ a = o then (1 : R) else 0) =
          if k = o then c i j o else 0 := by
        rw [Finset.sum_eq_single o (fun a _ ha => by rw [if_neg fun h => ha h.2, mul_zero])
          (fun h => absurd (Finset.mem_univ o) h)]
        by_cases hk : k = o <;> simp [hk]
      have hr : ∑ a, ∑ b, c a b k * ((if a = o ∧ i = o then (1 : R) else 0) *
          if b = o ∧ j = o then 1 else 0) = if i = o ∧ j = o then c o o k else 0 := by
        rw [Finset.sum_eq_single o (fun a _ ha => Finset.sum_eq_zero fun b _ => by
            rw [if_neg fun h => ha h.1, zero_mul, mul_zero]) (fun h => absurd (Finset.mem_univ o) h),
          Finset.sum_eq_single o (fun b _ hb => by
            rw [if_neg (c := b = o ∧ j = o) fun h => hb h.1, mul_zero, mul_zero])
            (fun h => absurd (Finset.mem_univ o) h)]
        by_cases hi : i = o <;> by_cases hj : j = o <;> simp [hi, hj]
      rw [hl, hr]
      by_cases hi : i = o
      · subst hi
        rw [h0', h0]
        by_cases hk : k = i <;> by_cases hj : j = i <;> simp [hk, hj, eq_comm (a := i)]
      · by_cases hj : j = o
        · subst hj
          rw [h0]
          simp [hi]
        · rw [hc i j hi hj]
          simp [hi]
    · rw [map_sub, hg, if_pos ⟨rfl, rfl⟩, hf.map_one, sub_self]
    · rw [hg, if_neg fun h => hi h.1]
    · rw [hg, if_neg fun h => hi h.2]
  · by_cases hb : b = o
    · subst hb
      exact Or.inl (unit_relation_right (Set.subset_union_right.trans Set.subset_union_right) hj)
    · exact Or.inr fun a => if_neg fun h => hb h.2

end DualQuasiBialgebra
