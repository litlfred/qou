import QOU.MathlibExt.FunctionFieldGenus.Valuations

/-!
# The genus does not depend on the coordinate

`F / k(x)` and `F₂ / k(x₂)` are finite separable extensions and `e : F ≃ F₂` is a `k`-isomorphism;
nothing is assumed about `e x`. Then `e` matches the places, their degrees and the spaces `L(D)`,
so `genus k F = genus k F₂` and `constDeg k F = constDeg k F₂`. In particular the genus of a
function field `F / k` is the same for every `x` over which `F` is finite and separable.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors Polynomial

namespace RiemannRoch

section one

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The coefficient of a divisor at a place. -/
def dcoeff (D : Divisor (chart₁ k F) (chart₂ k F)) (p : Place (chart₁ k F) (chart₂ k F)) : ℤ :=
  Sum.elim (fun v => D.1 v) (fun v => D.2 v) p

theorem mem_L_iff_pord {D : Divisor (chart₁ k F) (chart₂ k F)} {f : F} (hf : f ≠ 0) :
    f ∈ L k F D ↔ ∀ p, -dcoeff D p ≤ pord p f := by
  have h1 : f ∈ U₁ k F D ↔ ∀ v, -D.1 v ≤ ord F v f := mem_chartIdeal_iff_ord hf
  have h2 : f ∈ U₂ k F D ↔ ∀ v, -D.2 v ≤ ord F v f := mem_chartIdeal_iff_ord hf
  rw [L, Submodule.mem_inf, h1, h2, Sum.forall]
  rfl

theorem pord_const (p : Place (chart₁ k F) (chart₂ k F)) {f : F} (hf : f ≠ 0)
    (halg : IsAlgebraic k f) : pord p f = 0 := by
  have h1 : ∀ g : F, g ≠ 0 → IsAlgebraic k g → 0 ≤ pord p g := fun g hg ha => by
    have := (mem_L_iff_pord hg).1 ((mem_L_zero_iff k F g).2 ha) p
    rcases p with v | v <;> simpa [dcoeff] using this
  have h2 := h1 f hf halg
  have h3 := h1 f⁻¹ (inv_ne_zero hf) halg.inv
  rw [(isNormVal_pord p).inv hf] at h3
  omega

variable (k F) in
/-- For all large divisors `dim L(D) = deg D + dim L(0) - g`. -/
theorem exists_large : ∃ E : Divisor (chart₁ k F) (chart₂ k F), ∀ D, E ≤ D →
    (Module.finrank k (L k F D) : ℤ) = deg k D + (constDeg k F - genus k F) := by
  obtain ⟨P⟩ := nonempty_place₁ k F
  obtain ⟨W, hW⟩ := riemannRoch_of' _ (riemann k F) P
  refine ⟨W + (Finsupp.single P 1, 0), fun D hD => ?_⟩
  have h0 : L k F (W - D) = ⊥ := by
    rw [eq_bot_iff]
    intro f hf
    by_contra hf0
    have hf0 : f ≠ 0 := hf0
    have h1 := (mem_L_iff_pord hf0).1 hf
    have h2 : ∀ p, dcoeff (W - D) p ≤ 0 := by
      rintro (v | v)
      · have h3 := hD.1 v
        have h4 : (0 : ℤ) ≤ (Finsupp.single P (1 : ℤ)) v := by
          have : (0 : HeightOneSpectrum (chart₁ k F) →₀ ℤ) ≤ Finsupp.single P 1 :=
            Finsupp.single_nonneg.2 zero_le_one
          exact this v
        simp only [Prod.fst_add, Finsupp.add_apply] at h3
        change W.1 v - D.1 v ≤ 0
        omega
      · have h3 := hD.2 v
        simp only [Prod.snd_add, add_zero] at h3
        change W.2 v - D.2 v ≤ 0
        omega
    have halg : IsAlgebraic k f := by
      refine (mem_L_zero_iff k F f).1 ((mem_L_iff_pord hf0).2 fun p => ?_)
      have h3 := h1 p
      have h4 := h2 p
      have h5 : dcoeff (0 : Divisor (chart₁ k F) (chart₂ k F)) p = 0 := by
        rcases p with v | v <;> rfl
      omega
    have h3 := h1 (Sum.inl P)
    rw [pord_const _ hf0 halg] at h3
    have h4 := hD.1 P
    simp only [Prod.fst_add, Finsupp.add_apply, Finsupp.single_eq_same] at h4
    change -(W.1 P - D.1 P) ≤ 0 at h3
    omega
  have := hW D
  rw [h0, finrank_bot, Nat.cast_zero, sub_zero] at this
  exact this

theorem dcoeff_le {D D' : Divisor (chart₁ k F) (chart₂ k F)} :
    D ≤ D' ↔ ∀ p, dcoeff D p ≤ dcoeff D' p := by
  rw [Sum.forall]; exact Iff.rfl

end one

section two

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
  {F₂ : Type*} [Field F₂] [Algebra k F₂] [Algebra k[X] F₂]
  [Algebra (RatFunc k) F₂] [IsScalarTower k[X] (RatFunc k) F₂] [IsScalarTower k k[X] F₂]
  [IsScalarTower k (RatFunc k) F₂] [FiniteDimensional (RatFunc k) F₂]
  [Algebra.IsSeparable (RatFunc k) F₂] (e : F ≃ₐ[k] F₂)

theorem isNormVal_comp (p : Place (chart₁ k F) (chart₂ k F)) :
    IsNormVal fun x => pord p (e.symm x) where
  mul x y hx hy := by
    have h := isNormVal_pord p
    rw [map_mul]; exact h.mul _ _ (by simpa using hx) (by simpa using hy)
  add x y hx hy hxy := by
    have h := isNormVal_pord p
    rw [map_add]
    exact h.add _ _ (by simpa using hx) (by simpa using hy) (by rw [← map_add]; exact (map_ne_zero_iff _ e.symm.injective).2 hxy)
  surj := by
    obtain ⟨x, hx, h1⟩ := (isNormVal_pord p).surj
    exact ⟨e x, by simpa using hx, by simpa using h1⟩

theorem exists_image_place (p : Place (chart₁ k F) (chart₂ k F)) :
    ∃ q : Place (chart₁ k F₂) (chart₂ k F₂), ∀ x, x ≠ 0 → pord q (e x) = pord p x := by
  obtain ⟨q, hq⟩ := exists_place_eq (k := k) (isNormVal_comp e p) fun c hc => by
    rw [AlgEquiv.commutes]
    exact pord_const p (by simpa using hc) (isAlgebraic_algebraMap c)
  exact ⟨q, fun x hx => by rw [← hq _ (by simpa using hx), AlgEquiv.symm_apply_apply]⟩

/-- **The places of `F` and `F₂` correspond.** -/
theorem exists_place_equiv : ∃ π : Place (chart₁ k F) (chart₂ k F) ≃
    Place (chart₁ k F₂) (chart₂ k F₂), ∀ p x, x ≠ 0 → pord (π p) (e x) = pord p x := by
  choose π hπ using exists_image_place e
  choose ρ hρ using exists_image_place e.symm
  refine ⟨⟨π, ρ, fun p => place_unique fun x hx => ?_, fun q => place_unique fun x hx => ?_⟩, hπ⟩
  · have h1 := hρ (π p) (e x) (by simpa using hx)
    rw [AlgEquiv.symm_apply_apply] at h1
    rw [h1, hπ p x hx]
  · have h1 := hπ (ρ q) (e.symm x) (by simpa using hx)
    rw [AlgEquiv.apply_symm_apply] at h1
    rw [h1, hρ q x hx]

/-- Divisors as finitely supported functions on places. -/
noncomputable def divEquiv (k F : Type*) [Field k] [Field F] [Algebra k F] [Algebra k[X] F]
    [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
    [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F] :
    (Place (chart₁ k F) (chart₂ k F) →₀ ℤ) ≃+ Divisor (chart₁ k F) (chart₂ k F) :=
  Finsupp.sumFinsuppAddEquivProdFinsupp

theorem dcoeff_divEquiv (f : Place (chart₁ k F) (chart₂ k F) →₀ ℤ) (p) :
    dcoeff (divEquiv k F f) p = f p := by
  rcases p with v | v <;> rfl

theorem deg_divEquiv_single (p : Place (chart₁ k F) (chart₂ k F)) (n : ℤ) :
    deg k (divEquiv k F (Finsupp.single p n)) = n * placeDeg k (chart₁ k F) (chart₂ k F) p := by
  rcases p with v | v
  · have : divEquiv k F (Finsupp.single (Sum.inl v) n) = (Finsupp.single v n, 0) := by
      refine Prod.ext (Finsupp.ext fun w => ?_) (Finsupp.ext fun w => ?_)
      · change Finsupp.single (Sum.inl v) n (Sum.inl w) = Finsupp.single v n w
        exact Finsupp.single_apply_left Sum.inl_injective _ _ _
      · change Finsupp.single (Sum.inl v) n (Sum.inr w) = 0
        exact Finsupp.single_eq_of_ne (by simp)
    rw [this]; simp [deg, placeDeg]
  · have : divEquiv k F (Finsupp.single (Sum.inr v) n) = (0, Finsupp.single v n) := by
      refine Prod.ext (Finsupp.ext fun w => ?_) (Finsupp.ext fun w => ?_)
      · change Finsupp.single (Sum.inr v) n (Sum.inl w) = 0
        exact Finsupp.single_eq_of_ne (by simp)
      · change Finsupp.single (Sum.inr v) n (Sum.inr w) = Finsupp.single v n w
        exact Finsupp.single_apply_left Sum.inr_injective _ _ _
    rw [this]; simp [deg, placeDeg]

variable {e} {π : Place (chart₁ k F) (chart₂ k F) ≃ Place (chart₁ k F₂) (chart₂ k F₂)}
  (hπ : ∀ p x, x ≠ 0 → pord (π p) (e x) = pord p x)
include hπ

/-- `L(D)` and `L(π D)` correspond. -/
theorem finrank_L_congr (f : Place (chart₁ k F) (chart₂ k F) →₀ ℤ) :
    Module.finrank k (L k F (divEquiv k F f)) =
      Module.finrank k (L k F₂ (divEquiv k F₂ (f.equivMapDomain π))) := by
  have h : (L k F (divEquiv k F f)).map e.toLinearEquiv.toLinearMap =
      L k F₂ (divEquiv k F₂ (f.equivMapDomain π)) := by
    ext y
    obtain ⟨x, rfl⟩ := e.surjective y
    have h1 : e x ∈ (L k F (divEquiv k F f)).map e.toLinearEquiv.toLinearMap ↔
        x ∈ L k F (divEquiv k F f) :=
      ⟨fun ⟨z, hz, h⟩ => e.injective h ▸ hz, fun h => ⟨x, h, rfl⟩⟩
    rw [h1]
    by_cases hx : x = 0
    · rw [hx, map_zero]; exact ⟨fun _ => zero_mem _, fun _ => zero_mem _⟩
    rw [mem_L_iff_pord hx, mem_L_iff_pord (by simpa using hx), ← π.forall_congr_right]
    refine forall_congr' fun p => ?_
    rw [hπ p x hx, dcoeff_divEquiv, dcoeff_divEquiv, Finsupp.equivMapDomain_apply,
      Equiv.symm_apply_apply]
  rw [← h]
  exact (e.toLinearEquiv.submoduleMap _).finrank_eq

/-- For large divisors on both sides the formula of `exists_large` holds for both. -/
theorem exists_large₂ : ∃ E : Place (chart₁ k F) (chart₂ k F) →₀ ℤ, ∀ f, E ≤ f →
    (Module.finrank k (L k F (divEquiv k F f)) : ℤ) =
      deg k (divEquiv k F f) + (constDeg k F - genus k F) ∧
    (Module.finrank k (L k F (divEquiv k F f)) : ℤ) =
      deg k (divEquiv k F₂ (f.equivMapDomain π)) + (constDeg k F₂ - genus k F₂) := by
  obtain ⟨E₁, h₁⟩ := exists_large k F
  obtain ⟨E₂, h₂⟩ := exists_large k F₂
  refine ⟨(divEquiv k F).symm E₁ ⊔ ((divEquiv k F₂).symm E₂).equivMapDomain π.symm,
    fun f hf => ⟨h₁ _ ?_, ?_⟩⟩
  · rw [dcoeff_le]
    intro p
    have h3 := le_sup_left.trans hf p
    rwa [← dcoeff_divEquiv, AddEquiv.apply_symm_apply, ← dcoeff_divEquiv] at h3
  · rw [finrank_L_congr hπ]
    refine h₂ _ ?_
    rw [dcoeff_le]
    intro q
    have h3 := le_sup_right.trans hf (π.symm q)
    rw [Finsupp.equivMapDomain_apply, Equiv.symm_symm, Equiv.apply_symm_apply, ← dcoeff_divEquiv,
      AddEquiv.apply_symm_apply] at h3
    rwa [dcoeff_divEquiv, Finsupp.equivMapDomain_apply]

/-- Corresponding places have the same degree. -/
theorem placeDeg_congr (p : Place (chart₁ k F) (chart₂ k F)) :
    placeDeg k (chart₁ k F₂) (chart₂ k F₂) (π p) = placeDeg k (chart₁ k F) (chart₂ k F) p := by
  obtain ⟨E, hE⟩ := exists_large₂ hπ
  have h1 := hE E le_rfl
  have h2 := hE (E + Finsupp.single p 1) (le_add_of_nonneg_right (Finsupp.single_nonneg.2 zero_le_one))
  have h3 : (E + Finsupp.single p 1).equivMapDomain π =
      E.equivMapDomain π + Finsupp.single (π p) 1 := by
    rw [← Finsupp.equivMapDomain_single]
    ext q; rfl
  rw [h3, map_add, map_add, deg_add, deg_add, deg_divEquiv_single, deg_divEquiv_single] at h2
  have := h1.1.symm.trans h1.2
  have := h2.1.symm.trans h2.2
  have h4 : (placeDeg k (chart₁ k F₂) (chart₂ k F₂) (π p) : ℤ) =
      placeDeg k (chart₁ k F) (chart₂ k F) p := by linarith
  exact_mod_cast h4

theorem deg_congr (f : Place (chart₁ k F) (chart₂ k F) →₀ ℤ) :
    deg k (divEquiv k F₂ (f.equivMapDomain π)) = deg k (divEquiv k F f) := by
  induction f using Finsupp.induction_linear with
  | zero =>
    have : (0 : Place (chart₁ k F) (chart₂ k F) →₀ ℤ).equivMapDomain π = 0 := by ext; rfl
    rw [this, map_zero, map_zero]; simp [deg]
  | add f g hf hg =>
    have : (f + g).equivMapDomain π = f.equivMapDomain π + g.equivMapDomain π := by ext; rfl
    rw [this, map_add, map_add, deg_add, deg_add, hf, hg]
  | single p n =>
    rw [Finsupp.equivMapDomain_single, deg_divEquiv_single, deg_divEquiv_single, placeDeg_congr hπ]

omit hπ
end two

section main

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
  {F₂ : Type*} [Field F₂] [Algebra k F₂] [Algebra k[X] F₂]
  [Algebra (RatFunc k) F₂] [IsScalarTower k[X] (RatFunc k) F₂] [IsScalarTower k k[X] F₂]
  [IsScalarTower k (RatFunc k) F₂] [FiniteDimensional (RatFunc k) F₂]
  [Algebra.IsSeparable (RatFunc k) F₂] (e : F ≃ₐ[k] F₂)
include e

/-- The field of constants has the same degree. -/
theorem constDeg_congr : constDeg k F = constDeg k F₂ := by
  rw [constDeg_eq, constDeg_eq]
  exact (algebraicClosure.algEquivOfAlgEquiv e).toLinearEquiv.finrank_eq

/-- **The genus does not depend on the coordinate.** -/
theorem genus_congr : genus k F = genus k F₂ := by
  obtain ⟨π, hπ⟩ := exists_place_equiv e
  obtain ⟨E, hE⟩ := exists_large₂ hπ
  have h := hE E le_rfl
  rw [deg_congr hπ, constDeg_congr e] at h
  have := h.1.symm.trans h.2
  omega

/-- Neither do the point counts. -/
theorem pointCount_congr (r : ℕ) : pointCount (placeDeg k (chart₁ k F) (chart₂ k F)) r =
    pointCount (placeDeg k (chart₁ k F₂) (chart₂ k F₂)) r := by
  obtain ⟨π, hπ⟩ := exists_place_equiv e
  unfold pointCount
  refine Finset.sum_congr rfl fun d _ => ?_
  congr 1
  exact Nat.card_congr (π.subtypeEquiv fun p => by rw [placeDeg_congr hπ])

end main

end RiemannRoch
