import QOU.MathlibExt.BringGenus.PlaceOrders

/-! # The canonical map of Bring's curve

On the model `t⁵ x² (x - 1) = -(x + 1)`, the space `L(W)` of a canonical divisor `W` is spanned by
`1, t, x t², x t³` (`model_canonical`); these are the four eigen-coordinates of Bring's curve, up
to a common factor. So the five coordinates of the curve in `ℙ⁴` are its canonical map.
`aut_span`: an automorphism of the function field acts on this space, up to a common factor. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

/-- The four eigen-coordinates of the model. -/
def eig {F : Type*} [CommRing F] (x t : F) : Fin 4 → F := ![1, t, x * t ^ 2, x * t ^ 3]

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]

/-- `1, t, …, t⁴` are independent over `k[x]`. -/
theorem model_independent {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t)
    (p : Fin 5 → k[X]) (h : ∑ i, algebraMap k[X] F (p i) * t ^ (i : ℕ) = 0) : p = 0 := by
  obtain ⟨pb, hgen, hdim⟩ := model_powerBasis hm
  have hli := (pb.basis.reindex (finCongr hdim)).linearIndependent
  rw [Fintype.linearIndependent_iff] at hli
  have h0 := hli (fun i => algebraMap k[X] (RatFunc k) (p i)) (by
    rw [← h]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Algebra.smul_def, ← IsScalarTower.algebraMap_apply]
    simp [hgen])
  funext i
  exact (map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).1 (h0 i)

theorem const_eq (c : k) : algebraMap k F c = algebraMap k[X] F (C c) := by
  rw [← algebraMap_eq, ← IsScalarTower.algebraMap_apply]

theorem eig_independent {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) :
    LinearIndependent k (eig (algebraMap k[X] F X) t) := by
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have h := model_independent hm ![C (c 0), C (c 1), C (c 2) * X, C (c 3) * X, 0] (by
    rw [← hc]
    simp only [Fin.sum_univ_succ, Algebra.smul_def, const_eq, eig]
    simp
    ring)
  have e0 := congrFun h 0
  have e1 := congrFun h 1
  have e2 := congrFun h 2
  have e3 := congrFun h 3
  simp at e0 e1 e2 e3
  intro i
  fin_cases i <;> assumption

variable [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]

/-- **The orders of `x` and `t` at the places.** -/
theorem model_table {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    (p : Place (chart₁ k F) (chart₂ k F)) :
    (pord p (algebraMap k[X] F X) = 5 ∧ pord p t = -2) ∨
      (pord p (algebraMap k[X] F X) = -5 ∧ pord p t = 2) ∨
      (pord p (algebraMap k[X] F X) = 0 ∧ (pord p t = 1 ∨ pord p t = -1 ∨
        (pord p t = 0 ∧ pord p (algebraMap k[X] F X + 1) = 0 ∧
          pord p (algebraMap k[X] F X - 1) = 0))) := by
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  have ho := fun p => model_orders (isNormVal_pord p) (pord_const' p) hm h2 hx hx₁ hx₂ ht
  obtain ⟨u, hu1, huu, hu⟩ := model_infinity hm hζ h2 h5
  have h0 := ho p
  rcases p with v | v
  · obtain ⟨v₀, -, hv₀, hv₀'⟩ := model_zero hm hζ h2 h5 hx (fun _ => rfl) fun v => by
      have h1 := pord_x_nonneg v
      have h2 := ho (Sum.inl v)
      omega
    obtain ⟨v₁, -, hv₁, hv₁'⟩ := model_zero hm hζ h2 h5 hx₂
      (fun v => by
        have h1 := pord_x_neg v
        have h2 := ho (Sum.inr v)
        omega)
      fun v => by
        have h1 := pord_x_nonneg v
        have h2 := ho (Sum.inl v)
        omega
    obtain ⟨v₂, -, hv₂, hv₂'⟩ := model_zero hm hζ h2 h5 hx₁
      (fun v => by
        have h1 := pord_x_neg v
        have h2 := ho (Sum.inr v)
        omega)
      fun v => by
        have h1 := pord_x_nonneg v
        have h2 := ho (Sum.inl v)
        omega
    have e0 : pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) = 5 ∨
        pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) = 0 := by
      by_cases h : v = v₀
      exacts [.inl (h ▸ hv₀), .inr (hv₀' v h)]
    have e1 : pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X - 1) = 5 ∨
        pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X - 1) = 0 := by
      by_cases h : v = v₁
      exacts [.inl (h ▸ hv₁), .inr (hv₁' v h)]
    have e2 : pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X + 1) = 5 ∨
        pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X + 1) = 0 := by
      by_cases h : v = v₂
      exacts [.inl (h ▸ hv₂), .inr (hv₂' v h)]
    omega
  · have e := dcoeff_pdiv (k := k) (algebraMap k[X] F X) (Sum.inr v)
    change (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X)).2 v = _ at e
    rw [huu v] at e h0 ⊢
    rw [hu, Finsupp.single_eq_same] at e
    omega

/-- The four functions have no common zero as sections of the canonical divisor. -/
theorem model_base_point {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    {v₀ v₁ : HeightOneSpectrum (chart₁ k F)} {u : HeightOneSpectrum (chart₂ k F)}
    (hv₀ : pord (Sum.inl v₀ : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) = 5)
    (hv₀' : ∀ w, w ≠ v₀ →
      pord (Sum.inl w : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) = 0)
    (hv₁ : pord (Sum.inl v₁ : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X - 1) = 5)
    (hv₁' : ∀ w, w ≠ v₁ →
      pord (Sum.inl w : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X - 1) = 0)
    (huu : ∀ w, w = u) (p : Place (chart₁ k F) (chart₂ k F)) :
    ∃ i, pord p (eig (algebraMap k[X] F X) t i) =
      -dcoeff ((Finsupp.single v₀ 2 + Finsupp.single v₁ 3, Finsupp.single u 1) :
        Divisor (chart₁ k F) (chart₂ k F)) p := by
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  have hν := isNormVal_pord p
  have b1 : pord p (eig (algebraMap k[X] F X) t 0) = 0 := hν.one
  have b2 : pord p (eig (algebraMap k[X] F X) t 1) = pord p t := rfl
  have b3 : pord p (eig (algebraMap k[X] F X) t 2) = pord p (algebraMap k[X] F X) + 2 *
      pord p t := by
    change pord p (algebraMap k[X] F X * t ^ 2) = _
    rw [hν.mul _ _ hx (pow_ne_zero _ ht), hν.pow ht]; rfl
  have b4 : pord p (eig (algebraMap k[X] F X) t 3) = pord p (algebraMap k[X] F X) + 3 *
      pord p t := by
    change pord p (algebraMap k[X] F X * t ^ 3) = _
    rw [hν.mul _ _ hx (pow_ne_zero _ ht), hν.pow ht]; rfl
  have ho := fun p => model_orders (isNormVal_pord p) (pord_const' p) hm h2 hx hx₁ hx₂ ht
  have h5' := model_table hm hζ h2 h5 p
  rcases p with v | v
  · change ∃ i, _ = -(Finsupp.single v₀ 2 v + Finsupp.single v₁ 3 v : ℤ)
    have hne : v₀ ≠ v₁ := fun h => by
      rw [h] at hv₀
      have e := ho (Sum.inl v₁)
      omega
    by_cases h : v = v₀
    · subst h
      refine ⟨1, ?_⟩
      rw [b2, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne]
      omega
    rw [Finsupp.single_eq_of_ne h]
    have hxv := hv₀' v h
    by_cases h' : v = v₁
    · subst h'
      refine ⟨3, ?_⟩
      rw [b4, Finsupp.single_eq_same]
      have h0 := ho (Sum.inl v)
      omega
    · refine ⟨0, ?_⟩
      rw [b1, Finsupp.single_eq_of_ne h']
      norm_num
  · change ∃ i, _ = -(Finsupp.single u 1 v : ℤ)
    refine ⟨2, ?_⟩
    rw [b3, huu v, Finsupp.single_eq_same]
    rw [huu v] at h5'
    have := pord_x_neg u
    omega

/-- **The canonical divisor of Bring's curve.** `2 P₀ + 3 P₁ + P_∞` is canonical, and its functions
are the combinations of `1, t, x t², x t³`. -/
theorem model_canonical {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ W : Divisor (chart₁ k F) (chart₂ k F),
      (∀ D : Divisor (chart₁ k F) (chart₂ k F),
        (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
          deg k D + 1 - genus k F) ∧
      deg k W = 2 * genus k F - 2 ∧ Module.finrank k (L k F W) = genus k F ∧
      L k F W = Submodule.span k (Set.range (eig (algebraMap k[X] F X) t)) ∧
      ∀ p, ∃ i, pord p (eig (algebraMap k[X] F X) t i) = -dcoeff W p := by
  obtain ⟨hg, hcd⟩ := model_genus hm hζ h2 h5
  have hcl := closed_of_constDeg (F := F) hcd
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  have ho := fun p => model_orders (isNormVal_pord p) (pord_const' p) hm h2 hx hx₁ hx₂ ht
  obtain ⟨u, hu1, huu, hu⟩ := model_infinity hm hζ h2 h5
  obtain ⟨v₀, hv₀1, hv₀, hv₀'⟩ := model_zero hm hζ h2 h5 hx (fun _ => rfl) fun v => by
    have h1 := pord_x_nonneg v
    have h2 := ho (Sum.inl v)
    omega
  obtain ⟨v₁, hv₁1, hv₁, hv₁'⟩ := model_zero hm hζ h2 h5 hx₂
    (fun v => by
      have h1 := pord_x_neg v
      have h2 := ho (Sum.inr v)
      omega)
    fun v => by
      have h1 := pord_x_nonneg v
      have h2 := ho (Sum.inl v)
      omega
  have hxu : ∀ v, pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) = -5 :=
    fun v => by
      have e := dcoeff_pdiv (k := k) (algebraMap k[X] F X) (Sum.inr v)
      change (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X)).2 v = _ at e
      rw [huu v] at e ⊢
      rw [hu, Finsupp.single_eq_same] at e
      omega
  let D : Divisor (chart₁ k F) (chart₂ k F) :=
    (Finsupp.single v₀ 2 + Finsupp.single v₁ 3, Finsupp.single u 1)
  have hD : deg k D = 2 * genus k F - 2 := by
    have e1 : D.1.sum (fun v n => n * (primeDeg k v : ℤ)) = 5 := by
      rw [Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _),
        Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp), hv₀1, hv₁1]
      norm_num
    have e2 : D.2.sum (fun v n => n * (primeDeg k v : ℤ)) = 1 := by
      rw [Finsupp.sum_single_index (by simp), hu1]; norm_num
    rw [deg, e1, e2, hg]; norm_num
  have hnn : ∀ v w : HeightOneSpectrum (chart₁ k F), ∀ n : ℤ, 0 ≤ n →
      0 ≤ Finsupp.single v n w := fun v w n hn => by
    by_cases h : w = v
    · subst h; simpa using hn
    · rw [Finsupp.single_eq_of_ne h]
  -- the four functions have poles at most `D`
  have hmem : ∀ a b : ℕ, (a : ℤ) ≤ 1 → (b : ℤ) ≤ 3 → (2 * a ≤ b) → ((a : ℤ) = 0 → (b : ℤ) ≤ 1) →
      algebraMap k[X] F X ^ a * t ^ b ∈ L k F D := by
    intro a b ha hb hab hb'
    rw [mem_L_iff_pord (mul_ne_zero (pow_ne_zero _ hx) (pow_ne_zero _ ht))]
    intro p
    have hν := isNormVal_pord p
    rw [hν.mul _ _ (pow_ne_zero _ hx) (pow_ne_zero _ ht), hν.pow hx, hν.pow ht]
    have h0 := ho p
    have hab' : (2 : ℤ) * a ≤ b := by exact_mod_cast hab
    have ha' : (a : ℤ) = 0 ∨ (a : ℤ) = 1 := by omega
    rcases p with v | v
    · change -(Finsupp.single v₀ 2 v + Finsupp.single v₁ 3 v : ℤ) ≤ _
      by_cases h : v = v₀
      · subst h
        rw [hv₀, Finsupp.single_eq_same]
        have hb2 : pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) t = -2 := by omega
        rw [hb2]
        have := hnn v₁ v 3 (by norm_num)
        rcases ha' with ha' | ha' <;> rw [ha'] <;> omega
      have hxv := hv₀' v h
      rw [hxv, Finsupp.single_eq_of_ne h]
      by_cases h' : v = v₁
      · subst h'
        have hb2 : pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) t = -1 := by omega
        rw [hb2, Finsupp.single_eq_same]
        omega
      · have hx₂v := hv₁' v h'
        have hb2 : 0 ≤ pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) t := by omega
        rw [Finsupp.single_eq_of_ne h']
        have := mul_nonneg (Int.natCast_nonneg b) hb2
        omega
    · change -(Finsupp.single u 1 v : ℤ) ≤ _
      rw [huu v, Finsupp.single_eq_same]
      rw [huu v] at h0
      have hb2 : pord (Sum.inr u : Place (chart₁ k F) (chart₂ k F)) t = 2 := by
        have := hxu u; omega
      rw [hb2, hxu]
      rcases ha' with ha' | ha' <;> rw [ha'] at hab' ⊢ <;> omega
  have hle : Submodule.span k (Set.range (eig (algebraMap k[X] F X) t)) ≤ L k F D := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    have e0 := hmem 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have e1 := hmem 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have e2 := hmem 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have e3 := hmem 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    simp only [pow_zero, pow_one, one_mul, mul_one] at e0 e1 e2 e3
    fin_cases i
    exacts [e0, e1, e2, e3]
  have hfin : Module.finrank k (Submodule.span k (Set.range (eig (algebraMap k[X] F X) t)))
      = 4 := by
    rw [finrank_span_eq_card (eig_independent hm), Fintype.card_fin]
  obtain ⟨_, _, -⟩ := riemann k F D
  have h4 : genus k F ≤ Module.finrank k (L k F D) := by
    rw [hg, ← hfin]; exact Submodule.finrank_mono hle
  obtain ⟨W, hRR, -, -, hW⟩ := canonical_class k F hcl
  obtain ⟨h, h0, hDW, hlD⟩ := hW D hD h4
  refine ⟨D, fun E => ?_, hD, hlD, (Submodule.eq_of_le_of_finrank_eq hle ?_).symm, fun p => ?_⟩
  · rw [← hRR E, ← hDW]
    have e : D + pdiv (chart₁ k F) (chart₂ k F) h - E =
        D - E + pdiv (chart₁ k F) (chart₂ k F) h := by abel
    rw [e, finrank_L_pdiv _ h0]
  · rw [hfin, hlD, hg]
  · exact model_base_point hm hζ h2 h5 hv₀ hv₀' hv₁ hv₁' huu p

/-- **Automorphisms act linearly on the canonical coordinates**, up to a common factor. -/
theorem aut_span {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) (σ : F ≃ₐ[k] F) :
    ∃ (f : F) (A : Fin 4 → Fin 4 → k), f ≠ 0 ∧ ∀ i, f * σ (eig (algebraMap k[X] F X) t i) =
      ∑ j, algebraMap k F (A i j) * eig (algebraMap k[X] F X) t j := by
  obtain ⟨W, hRR, hW, hlW, hL, -⟩ := model_canonical hm hζ h2 h5
  obtain ⟨f, hf, hσ⟩ := map_L_canonical σ hRR hW hlW
  have h : ∀ i, ∃ c : Fin 4 → k, ∑ j, c j • eig (algebraMap k[X] F X) t j =
      f * σ (eig (algebraMap k[X] F X) t i) := fun i => by
    refine (Submodule.mem_span_range_iff_exists_fun k).1 ?_
    rw [← hL]
    exact hσ _ (hL ▸ Submodule.subset_span ⟨i, rfl⟩)
  obtain ⟨A, hA⟩ := fin_choice h
  refine ⟨f, A, hf, fun i => ?_⟩
  rw [← hA i]
  exact Finset.sum_congr rfl fun j _ => Algebra.smul_def _ _

end RiemannRoch
