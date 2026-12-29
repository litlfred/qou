import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# Group-like Laurent polynomials and the endomorphisms of the multiplicative group

`R` is a commutative ring and `R[T;T⁻¹]` carries the coproduct `T ↦ T ⊗ T`.

* `coeff_mul_coeff`: the coefficients of an element `p` with `Δ p = p ⊗ p` are orthogonal
  idempotents.
* `eq_T_of_comul_eq`: if `0` and `1` are the only idempotents of `R`, then such a `p ≠ 0` is `T k`.
* `comul_twist`: if `e` is an idempotent, then `(1 - e) + e T` has `Δ p = p ⊗ p`. So the hypothesis on `R`
  is needed.
* `gm_endomorphisms`: over such an `R`, the endomorphisms of the multiplicative group are `T ↦ T k`,
  one for each integer `k`, and the surjective ones are `T ↦ T` and `T ↦ T⁻¹`.
-/

set_option autoImplicit false

namespace MathlibExt.LaurentGroupLike

open LaurentPolynomial TensorProduct

variable {R : Type*} [CommRing R]

/-- The coproduct of `R[T;T⁻¹]`. -/
noncomputable abbrev Δ : R[T;T⁻¹] →ₗ[R] R[T;T⁻¹] ⊗[R] R[T;T⁻¹] := Coalgebra.comul

/-- The coefficient of `T a`, as a linear map. -/
noncomputable def coeffAt (a : ℤ) : R[T;T⁻¹] →ₗ[R] R :=
  Finsupp.lapply a ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv R).toLinearMap

/-- The coefficient of `T a ⊗ T b`. -/
noncomputable def coeff₂ (a b : ℤ) : R[T;T⁻¹] ⊗[R] R[T;T⁻¹] →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map (coeffAt a) (coeffAt b)

theorem coeff₂_tmul (a b : ℤ) (p r : R[T;T⁻¹]) : coeff₂ a b (p ⊗ₜ r) = p.coeff a * r.coeff b := rfl

theorem T_apply (n a : ℤ) : (T n : R[T;T⁻¹]).coeff a = if n = a then 1 else 0 :=
  Finsupp.single_apply

theorem coeff₂_comul (a b : ℤ) (p : R[T;T⁻¹]) : coeff₂ a b (Δ p) = if a = b then p.coeff a else 0 := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add, map_add, hp, hq]
    split_ifs
    · rfl
    · exact add_zero 0
  | C_mul_T n c =>
    have h : (C c * T n : R[T;T⁻¹]) = c • T n := by rw [← smul_eq_C_mul]
    have h' : (c • T n : R[T;T⁻¹]).coeff a = c * (T n : R[T;T⁻¹]).coeff a := rfl
    rw [h, map_smul, map_smul, Δ, comul_T, coeff₂_tmul, h', T_apply, T_apply, smul_eq_mul]
    by_cases hab : a = b
    · subst hab
      by_cases hn : n = a <;> simp [hn]
    · rw [if_neg hab]
      by_cases hn : n = a
      · subst hn; simp [hab]
      · simp [hn]

/-- The coefficients of an element with `Δ p = p ⊗ p` are orthogonal idempotents. -/
theorem coeff_mul_coeff {p : R[T;T⁻¹]} (hp : Δ p = p ⊗ₜ p) (a b : ℤ) :
    p.coeff a * p.coeff b = if a = b then p.coeff a else 0 := by
  rw [← coeff₂_comul, hp, coeff₂_tmul]

theorem T_ne_zero [Nontrivial R] (k : ℤ) : (T k : R[T;T⁻¹]) ≠ 0 := fun h => by
  have := congrArg (fun f : R[T;T⁻¹] => f.coeff k) h
  simp only [T_apply, if_pos] at this
  exact one_ne_zero this

theorem T_injective [Nontrivial R] {k l : ℤ} (h : (T k : R[T;T⁻¹]) = T l) : k = l := by
  by_contra hkl
  have := congrArg (fun f : R[T;T⁻¹] => f.coeff k) h
  simp only [T_apply, if_pos, if_neg (Ne.symm hkl)] at this
  exact one_ne_zero this

/-- If `0` and `1` are the only idempotents of `R`, then the nonzero elements with `Δ p = p ⊗ p` are
the powers of `T`. -/
theorem eq_T_of_comul_eq (hR : ∀ e : R, e * e = e → e = 0 ∨ e = 1) {p : R[T;T⁻¹]} (h0 : p ≠ 0)
    (hp : Δ p = p ⊗ₜ p) : ∃ k, p = T k := by
  obtain ⟨k, hk⟩ : ∃ k, p.coeff k ≠ 0 := by
    by_contra h
    push_neg at h
    exact h0 (LaurentPolynomial.ext h)
  have hkk : p.coeff k = 1 := (hR _ (by simpa using coeff_mul_coeff hp k k)).resolve_left hk
  refine ⟨k, LaurentPolynomial.ext fun a => ?_⟩
  change p.coeff a = (T k : R[T;T⁻¹]).coeff a
  rw [T_apply]
  split_ifs with h
  · rw [← h, hkk]
  · have := coeff_mul_coeff hp k a
    rwa [if_neg h, hkk, one_mul] at this

/-- The element `(1 - e) + e T k`. -/
noncomputable def twist (e : R) (k : ℤ) : R[T;T⁻¹] := (1 - e) • 1 + e • T k

/-- For an idempotent `e` the element `(1 - e) + e T k` has `Δ p = p ⊗ p`. -/
theorem comul_twist {e : R} (he : e * e = e) (k : ℤ) : Δ (twist e k) = twist e k ⊗ₜ twist e k := by
  have h1 : Δ (1 : R[T;T⁻¹]) = 1 ⊗ₜ 1 := by rw [← T_zero, Δ, comul_T]
  have h3 : (1 - e) * (1 - e) = 1 - e := by linear_combination he
  have h4 : (1 - e) * e = 0 := by linear_combination -he
  have h5 : e * (1 - e) = 0 := by linear_combination -he
  rw [twist, map_add, map_smul, map_smul, h1, Δ, comul_T, add_tmul, tmul_add, tmul_add]
  simp only [smul_tmul_smul, h3, h4, h5, he, zero_smul, add_zero, zero_add]

theorem twist_mul_twist {e : R} (he : e * e = e) (k l : ℤ) :
    twist e k * twist e l = twist e (k + l) := by
  have h3 : (1 - e) * (1 - e) = 1 - e := by linear_combination he
  have h4 : (1 - e) * e = 0 := by linear_combination -he
  have h5 : e * (1 - e) = 0 := by linear_combination -he
  simp only [twist, add_mul, mul_add, smul_mul_smul_comm, h3, h4, h5, he, zero_smul, add_zero,
    zero_add, mul_one, T_add]

theorem twist_apply_zero (e : R) : (twist e 1).coeff 0 = 1 - e := by
  have h : (twist e 1).coeff 0 = (1 - e) * (T 0 : R[T;T⁻¹]).coeff 0 + e * (T 1 : R[T;T⁻¹]).coeff 0 := by
    rw [T_zero]; rfl
  rw [h, T_apply, T_apply]
  simp

/-- An endomorphism of the multiplicative group: an algebra map that respects the coproduct. -/
def IsEndo (φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]) : Prop :=
  ∀ p, Δ (φ p) = TensorProduct.map φ.toLinearMap φ.toLinearMap (Δ p)

/-- The algebra map `T ↦ u` for a unit `u`. -/
noncomputable def ofUnit (u : R[T;T⁻¹]ˣ) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹] :=
  AddMonoidAlgebra.lift R _ ℤ ((Units.coeHom _).comp (zpowersHom _ u))

theorem ofUnit_T (u : R[T;T⁻¹]ˣ) (n : ℤ) : ofUnit u (T n) = ((u ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) := by
  change AddMonoidAlgebra.lift R _ ℤ _ (AddMonoidAlgebra.single n 1) = _
  rw [AddMonoidAlgebra.lift_single, one_smul]
  rfl

/-- An algebra map is determined by the images of the `T n`. -/
theorem linear_ext {M : Type*} [AddCommMonoid M] [Module R M] {f g : R[T;T⁻¹] →ₗ[R] M}
    (h : ∀ n, f (T n) = g (T n)) : f = g := by
  refine LinearMap.ext fun p => ?_
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n c => rw [← smul_eq_C_mul, map_smul, map_smul, h]

/-- If `Δ u = u ⊗ u` for a unit `u`, then `T ↦ u` is an endomorphism of the multiplicative group. -/
theorem isEndo_ofUnit (u : R[T;T⁻¹]ˣ) (hu : ∀ n : ℤ, Δ ((u ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) =
    ((u ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) ⊗ₜ ((u ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹])) : IsEndo (ofUnit u) := by
  intro p
  refine LinearMap.congr_fun (f := Δ ∘ₗ (ofUnit u).toLinearMap)
    (g := TensorProduct.map (ofUnit u).toLinearMap (ofUnit u).toLinearMap ∘ₗ Δ)
    (linear_ext fun n => ?_) p
  change Δ (ofUnit u (T n)) = TensorProduct.map _ _ (Δ (T n))
  rw [Δ, comul_T, map_tmul, AlgHom.toLinearMap_apply, ofUnit_T, hu]

/-- The unit `T k`. -/
noncomputable def unitT (k : ℤ) : R[T;T⁻¹]ˣ where
  val := T k
  inv := T (-k)
  val_inv := by rw [← T_add, add_neg_cancel, T_zero]
  inv_val := by rw [← T_add, neg_add_cancel, T_zero]

theorem unitT_zpow (k n : ℤ) : ((unitT k ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) = T (k * n) := by
  have h : ∀ m : ℕ, ((unitT k ^ m : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) = T (k * m) := fun m => by
    rw [Units.val_pow_eq_pow_val]
    change T k ^ m = _
    rw [T_pow, mul_comm]
  obtain ⟨m, rfl | rfl⟩ := Int.eq_nat_or_neg n
  · rw [zpow_natCast, h]
  · rw [zpow_neg, zpow_natCast]
    refine Units.inv_eq_of_mul_eq_one_right ?_
    rw [h, ← T_add]
    simp

theorem apply_T {φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]} {k : ℤ} (hk : φ (T 1) = T k) (n : ℤ) :
    φ (T n) = T (k * n) := by
  have h : Units.map (φ : R[T;T⁻¹] →* R[T;T⁻¹]) (unitT 1) = unitT k := Units.ext hk
  have h' := congrArg (fun u : R[T;T⁻¹]ˣ => ((u ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹])) h
  simp only [← map_zpow, unitT_zpow] at h'
  rw [← h', Units.coe_map, unitT_zpow, one_mul]
  rfl

/-- The coefficients of `φ p` vanish outside the multiples of `k`. -/
theorem coeff_eq_zero {φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]} {k : ℤ} (hk : φ (T 1) = T k) (p : R[T;T⁻¹])
    {a : ℤ} (ha : ¬ k ∣ a) : (φ p).coeff a = 0 := by
  have h : (coeffAt a ∘ₗ φ.toLinearMap : R[T;T⁻¹] →ₗ[R] R) = 0 := linear_ext fun n => by
    change (φ (T n)).coeff a = 0
    rw [apply_T hk, T_apply, if_neg]
    rintro rfl
    exact ha (dvd_mul_right k n)
  exact LinearMap.congr_fun h p

/-- **The endomorphisms of the multiplicative group.** Let `R` be a nontrivial commutative ring whose
only idempotents are `0` and `1`.

1. The nonzero `p` with `Δ p = p ⊗ p` are exactly the powers of `T`.
2. Every endomorphism is `T ↦ T k` for a unique integer `k`, and every `k` occurs. Composition
   multiplies the integers.
3. An endomorphism is surjective exactly when `k = 1` or `k = -1`, and then it is bijective.

If `R` has another idempotent, both 1 and 2 are false. -/
theorem gm_endomorphisms (R : Type*) [CommRing R] [Nontrivial R] :
    ((∀ e : R, e * e = e → e = 0 ∨ e = 1) →
      (∀ p : R[T;T⁻¹], (p ≠ 0 ∧ Δ p = p ⊗ₜ p) ↔ ∃ k, p = T k) ∧
      ((∀ φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], IsEndo φ → ∃! k, φ (T 1) = T k) ∧
        (∀ k : ℤ, ∃! φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], φ (T 1) = T k ∧ IsEndo φ) ∧
        ∀ (φ ψ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]) (k l : ℤ), φ (T 1) = T k → ψ (T 1) = T l →
          (φ.comp ψ) (T 1) = T (k * l)) ∧
      ∀ φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], IsEndo φ →
        (Function.Surjective φ ↔ φ (T 1) = T 1 ∨ φ (T 1) = T (-1)) ∧
        (Function.Surjective φ → Function.Bijective φ)) ∧
    ∀ e : R, e * e = e → e ≠ 0 → e ≠ 1 →
      ∃ φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], IsEndo φ ∧
        φ (T 1) = (1 - e) • (1 : R[T;T⁻¹]) + e • T 1 ∧ φ (T 1) ≠ 0 ∧
        Δ (φ (T 1)) = φ (T 1) ⊗ₜ φ (T 1) ∧ ∀ k, φ (T 1) ≠ T k := by
  have hgl : ∀ k : ℤ, Δ (T k : R[T;T⁻¹]) = T k ⊗ₜ T k := fun k => comul_T k
  have hendo : ∀ k : ℤ, IsEndo (ofUnit (unitT (R := R) k)) := fun k =>
    isEndo_ofUnit _ fun n => by rw [unitT_zpow, hgl]
  have hval : ∀ k : ℤ, ofUnit (unitT (R := R) k) (T 1) = T k := fun k => by
    rw [ofUnit_T, unitT_zpow, mul_one]
  have hext : ∀ {φ ψ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]} {k : ℤ}, φ (T 1) = T k → ψ (T 1) = T k → φ = ψ :=
    fun h h' => AlgHom.toLinearMap_injective (linear_ext fun n => by
      rw [AlgHom.toLinearMap_apply, AlgHom.toLinearMap_apply, apply_T h, apply_T h'])
  refine ⟨fun hR => ?_, fun e he h0 h1 => ?_⟩
  · have hex : ∀ φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], IsEndo φ → ∃ k, φ (T 1) = T k := fun φ hφ => by
      refine eq_T_of_comul_eq hR (fun h => ?_) ?_
      · have h1 : φ (T 1 * T (-1)) = 1 := by rw [← T_add, add_neg_cancel, T_zero, map_one]
        rw [map_mul, h, zero_mul] at h1
        exact T_ne_zero (R := R) 0 (by rw [T_zero, ← h1])
      · rw [hφ, hgl, map_tmul]; rfl
    refine ⟨fun p => ⟨fun h => eq_T_of_comul_eq hR h.1 h.2, ?_⟩, ⟨fun φ hφ => ?_, fun k => ?_, ?_⟩,
      fun φ hφ => ?_⟩
    · rintro ⟨k, rfl⟩
      exact ⟨T_ne_zero k, hgl k⟩
    · obtain ⟨k, hk⟩ := hex φ hφ
      exact ⟨k, hk, fun l hl => T_injective (hl.symm.trans hk)⟩
    · exact ⟨_, ⟨hval k, hendo k⟩, fun ψ hψ => hext hψ.1 (hval k)⟩
    · intro φ ψ k l hk hl
      rw [AlgHom.comp_apply, hl, apply_T hk]
    · have hs : ∀ φ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], φ (T 1) = T 1 ∨ φ (T 1) = T (-1) →
          Function.Bijective φ := fun φ h => by
        have hinv : φ.comp φ = AlgHom.id R _ := by
          rcases h with h | h
          · exact hext (k := 1) (by rw [AlgHom.comp_apply, h, h]) rfl
          · exact hext (k := 1) (by rw [AlgHom.comp_apply, h, apply_T h]; norm_num) rfl
        exact Function.Involutive.bijective fun p => DFunLike.congr_fun hinv p
      have key : Function.Surjective φ → φ (T 1) = T 1 ∨ φ (T 1) = T (-1) := fun hsurj => by
        obtain ⟨k, hk⟩ := hex φ hφ
        obtain ⟨p, hp⟩ := hsurj (T 1)
        have hdvd : k ∣ 1 := by
          by_contra h
          have := coeff_eq_zero hk p h
          rw [hp, T_apply, if_pos rfl] at this
          exact one_ne_zero this
        rcases Int.isUnit_iff.1 (isUnit_of_dvd_one hdvd) with rfl | rfl
        · exact Or.inl hk
        · exact Or.inr hk
      exact ⟨⟨key, fun h => (hs φ h).2⟩, fun h => hs φ (key h)⟩
  · let u : R[T;T⁻¹]ˣ := ⟨twist e 1, twist e (-1), by
        rw [twist_mul_twist he, add_neg_cancel, twist, T_zero, ← add_smul, sub_add_cancel, one_smul], by
        rw [twist_mul_twist he, neg_add_cancel, twist, T_zero, ← add_smul, sub_add_cancel, one_smul]⟩
    have hu : ∀ n : ℤ, ((u ^ n : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) = twist e n := by
      have h0 : twist e 0 = 1 := by rw [twist, T_zero, ← add_smul, sub_add_cancel, one_smul]
      have hn : ∀ m : ℕ, ((u ^ m : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) = twist e m := fun m => by
        induction m with
        | zero => rw [pow_zero, Units.val_one, Nat.cast_zero, h0]
        | succ m ih =>
          rw [pow_succ, Units.val_mul, ih]
          change twist e m * twist e 1 = _
          rw [twist_mul_twist he, Nat.cast_succ]
      intro n
      obtain ⟨m, rfl | rfl⟩ := Int.eq_nat_or_neg n
      · rw [zpow_natCast, hn]
      · rw [zpow_neg, zpow_natCast]
        refine Units.inv_eq_of_mul_eq_one_right ?_
        rw [hn, twist_mul_twist he, add_neg_cancel, h0]
    have hφ : ofUnit u (T 1) = twist e 1 := by rw [ofUnit_T, hu]
    refine ⟨ofUnit u, isEndo_ofUnit u fun n => by rw [hu, comul_twist he], ?_, fun h => ?_, ?_, fun k hk => ?_⟩
    · rw [hφ, twist]
    · have h2 : ofUnit u (T 1 * T (-1)) = 1 := by rw [← T_add, add_neg_cancel, T_zero, map_one]
      rw [map_mul, h, zero_mul] at h2
      exact T_ne_zero (R := R) 0 (by rw [T_zero, ← h2])
    · rw [hφ, comul_twist he]
    · have h := congrArg (fun f : R[T;T⁻¹] => f.coeff 0) (hφ.symm.trans hk)
      simp only [twist_apply_zero, T_apply] at h
      split_ifs at h
      · exact h0 (by linear_combination -h)
      · exact h1 (by linear_combination -h)

end MathlibExt.LaurentGroupLike
