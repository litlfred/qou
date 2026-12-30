import Mathlib.Analysis.Convex.Extreme
import QOU.Transcendental.MathlibExt.BostConnes.LowTemperature

/-!
# The extreme scaling states for `β > 1` are the multiplicative ones

A state that scales with exponent `β > 1` is an extreme point of the convex set of such states exactly when
its unit state is multiplicative (`mem_extremePoints_iff`). If `τ` is extreme and `0 ≤ k ≤ 1` with
`0 < τ k < 1`, then `τ` is the convex combination of `h ↦ τ (h k)/τ k` and `h ↦ τ (h (1 - k))/(1 - τ k)`, so
`τ (h k) = τ h · τ k`. A multiplicative state takes the values `0` and `1` on indicators, so it is extreme.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per
open scoped ComplexOrder

/-- The states that scale with exponent `β`. -/
def scalingStates (β : ℝ) : Set (Per →ₗ[ℂ] ℂ) := {F | IsState F ∧ Scales β F}

variable {β : ℝ} {τ τ₁ τ₂ : Per →ₗ[ℂ] ℂ}

theorem gibbs_add_smul (hβ : 1 < β) (h : IsState τ) (h₁ : IsState τ₁) (h₂ : IsState τ₂) {a b : ℝ}
    (e : τ = a • τ₁ + b • τ₂) : gibbs hβ τ h = a • gibbs hβ τ₁ h₁ + b • gibbs hβ τ₂ h₂ := by
  ext k
  have e' : ∀ n, (pw β n : ℂ) * τ (dil n k) =
      a * ((pw β n : ℂ) * τ₁ (dil n k)) + b * ((pw β n : ℂ) * τ₂ (dil n k)) := fun n => by
    rw [e]
    simp only [LinearMap.add_apply, LinearMap.smul_apply, Complex.real_smul]
    ring
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Complex.real_smul, gibbs_apply]
  rw [tsum_congr e', ((summable_gibbs hβ h₁ k).mul_left _).tsum_add ((summable_gibbs hβ h₂ k).mul_left _),
    tsum_mul_left, tsum_mul_left]
  ring

theorem gibbs_congr (hβ : 1 < β) (h : IsState τ₁) (h' : IsState τ₂) (e : τ₁ = τ₂) :
    gibbs hβ τ₁ h = gibbs hβ τ₂ h' := by subst e; rfl

/-- Two unit states with a common convex combination equal to `τ`, for `Φ τ` extreme, are `τ`. -/
theorem eq_of_extreme (hβ : 1 < β) (hτ : IsUnitState τ) (h₁ : IsUnitState τ₁) (h₂ : IsUnitState τ₂)
    (hext : gibbs hβ τ hτ.toIsState ∈ (scalingStates β).extremePoints ℝ) {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hab : a + b = 1) (e : τ = a • τ₁ + b • τ₂) : τ₁ = τ := by
  refine gibbs_injective hβ h₁ hτ ?_
  refine (mem_extremePoints.1 hext).2 _ ⟨isState_gibbs hβ h₁.toIsState, scales_gibbs hβ h₁⟩ _
    ⟨isState_gibbs hβ h₂.toIsState, scales_gibbs hβ h₂⟩ ⟨a, b, ha, hb, hab, ?_⟩ |>.1
  exact (gibbs_add_smul hβ hτ.toIsState h₁.toIsState h₂.toIsState e).symm

/-- The state `h ↦ τ (h k) / τ k`. -/
noncomputable def restrict (τ : Per →ₗ[ℂ] ℂ) (k : Per) : Per →ₗ[ℂ] ℂ where
  toFun h := (τ k)⁻¹ * τ (h * k)
  map_add' h h' := by rw [add_mul, map_add, mul_add]
  map_smul' c h := by rw [smul_mul_eq, map_smul, smul_eq_mul, RingHom.id_apply, smul_eq_mul]; ring

theorem IsUnitState.restrict (hτ : IsUnitState τ) {k : Per} (hk : ∀ x, 0 ≤ k x) (h0 : 0 < τ k) :
    IsUnitState (restrict τ k) where
  one := by
    show (τ k)⁻¹ * τ (1 * k) = 1
    rw [one_mul, inv_mul_cancel₀ h0.ne']
  nonneg h hh := mul_nonneg (inv_nonneg.2 h0.le) (hτ.nonneg _ fun x => mul_nonneg (hh x) (hk x))
  mult_eq_zero p hp h := by
    show (τ k)⁻¹ * τ (mult p * h * k) = 0
    rw [mul_assoc, hτ.mult_eq_zero p hp, mul_zero]

/-- A state that vanishes on `k ≥ 0` vanishes on the multiples of `k`. -/
theorem IsUnitState.apply_mul_eq_zero (hτ : IsUnitState τ) {k : Per} (hk : ∀ x, 0 ≤ k x) (h0 : τ k = 0)
    (h : Per) : τ (h * k) = 0 := by
  obtain ⟨C, _, hC⟩ := Per.exists_bound h
  have := norm_le_of_le hτ.nonneg (h := h * k) (k := (C : ℂ) • k) fun x => by
    rw [mul_apply, PerR.smul_apply, norm_mul, Complex.ofReal_mul]
    have e : ((‖k x‖ : ℝ) : ℂ) = k x := Complex.norm_of_nonneg' (hk x)
    rw [e]
    exact mul_le_mul_of_nonneg_right (Complex.real_le_real.2 (hC x)) (hk x)
  rw [map_smul, h0, smul_zero, Complex.zero_re] at this
  exact norm_le_zero_iff.1 this

theorem eq_smul_restrict {k : Per} (h0 : τ k ≠ 0) (h1 : τ (1 - k) ≠ 0) {a b : ℝ} (ha : (a : ℂ) = τ k)
    (hb : (b : ℂ) = τ (1 - k)) : τ = a • restrict τ k + b • restrict τ (1 - k) := by
  ext h
  show τ h = (a : ℂ) * ((τ k)⁻¹ * τ (h * k)) + (b : ℂ) * ((τ (1 - k))⁻¹ * τ (h * (1 - k)))
  rw [hb, ha, mul_inv_cancel_left₀ h0, mul_inv_cancel_left₀ h1, ← map_add]
  congr 1
  ring

/-- **Extreme implies multiplicative**, for a factor with values in `[0, 1]`. -/
theorem apply_mul_of_extreme (hβ : 1 < β) (hτ : IsUnitState τ)
    (hext : gibbs hβ τ hτ.toIsState ∈ (scalingStates β).extremePoints ℝ) {k : Per} (hk : ∀ x, 0 ≤ k x)
    (hk1 : ∀ x, 0 ≤ (1 - k) x) (h : Per) : τ (h * k) = τ h * τ k := by
  have small := fun k hk => IsUnitState.apply_mul_eq_zero hτ (k := k) hk
  have hsum : τ (1 - k) = 1 - τ k := by rw [map_sub, hτ.one]
  rcases (hτ.nonneg k hk).eq_or_lt with h0 | h0
  · rw [small k hk h0.symm, ← h0, mul_zero]
  rcases (hτ.nonneg (1 - k) hk1).eq_or_lt with h1 | h1
  · have e1 : τ k = 1 := by rw [hsum] at h1; exact (sub_eq_zero.1 h1.symm).symm
    have e2 := small (1 - k) hk1 h1.symm h
    have e3 : h * (1 - k) = h - h * k := by ring
    rw [e3, map_sub] at e2
    rw [e1, mul_one, ← sub_eq_zero.1 e2]
  -- the convex combination
  obtain ⟨a, ha⟩ : ∃ a : ℝ, τ k = a :=
    ⟨(τ k).re, Complex.ext rfl (by simpa using (Complex.nonneg_iff.1 h0.le).2.symm)⟩
  have ha0 : 0 < a := by rw [ha] at h0; exact_mod_cast h0
  have ha1 : 0 < 1 - a := by rw [hsum, ha] at h1; exact_mod_cast h1
  have hc : ((1 - a : ℝ) : ℂ) = τ (1 - k) := by rw [hsum, ha]; push_cast; rfl
  have e := eq_smul_restrict (τ := τ) h0.ne' h1.ne' ha.symm hc
  have key := eq_of_extreme hβ hτ (hτ.restrict hk h0) (hτ.restrict hk1 h1) hext ha0 ha1
    (add_sub_cancel _ _) e
  have h2 : (τ k)⁻¹ * τ (h * k) = τ h := LinearMap.congr_fun key h
  rw [← h2, mul_right_comm, inv_mul_cancel₀ h0.ne', one_mul]

/-- The indicator of the residue class of `z` modulo `N`. -/
noncomputable def resInd (N : ℕ) (hN : 0 < N) (z : ZMod N) : Per := ofResidue N hN (Pi.single z 1)

theorem resInd_apply (N : ℕ) (hN : 0 < N) (z : ZMod N) (x : ℤ) :
    resInd N hN z x = if (x : ZMod N) = z then 1 else 0 := by
  rw [resInd, ofResidue_apply, Pi.single_apply]

theorem ofResidue_eq_sum {N : ℕ} [NeZero N] (hN : 0 < N) (g : ZMod N → ℂ) :
    ofResidue N hN g = ∑ z, g z • resInd N hN z := by
  ext x
  rw [PerR.sum_apply, ofResidue_apply]
  simp only [PerR.smul_apply, resInd_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]

/-- **An extreme scaling state has a multiplicative unit state.** -/
theorem map_mul_of_extreme (hβ : 1 < β) (hτ : IsUnitState τ)
    (hext : gibbs hβ τ hτ.toIsState ∈ (scalingStates β).extremePoints ℝ) (h k : Per) :
    τ (h * k) = τ h * τ k := by
  obtain ⟨N, hN, g, rfl⟩ := exists_eq_ofResidue k
  haveI : NeZero N := ⟨hN.ne'⟩
  rw [ofResidue_eq_sum, Finset.mul_sum, map_sum, map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun z _ => ?_
  have e : h * (g z • resInd N hN z) = g z • (h * resInd N hN z) := by
    rw [mul_comm, smul_mul_eq, mul_comm h]
  rw [e, map_smul, map_smul, apply_mul_of_extreme hβ hτ hext (fun x => ?_) (fun x => ?_), smul_eq_mul,
    smul_eq_mul]
  · ring
  · rw [resInd_apply]; split_ifs <;> simp
  · rw [PerR.sub_apply, one_apply, resInd_apply]; split_ifs <;> simp

/-- **A multiplicative unit state is evaluation at a residue**, for each modulus. -/
theorem exists_residue (hτ : IsState τ) (hm : ∀ h k, τ (h * k) = τ h * τ k) {N : ℕ} (hN : 0 < N) :
    ∃ z : ZMod N, ∀ g : ZMod N → ℂ, τ (ofResidue N hN g) = g z := by
  haveI : NeZero N := ⟨hN.ne'⟩
  have h1 : ∑ z, τ (resInd N hN z) = 1 := by
    rw [← map_sum, ← hτ.one]
    congr 1
    ext x
    rw [PerR.sum_apply]
    simp only [resInd_apply, Finset.sum_ite_eq, Finset.mem_univ, if_true, one_apply]
  obtain ⟨z, -, hz⟩ := Finset.exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
  refine ⟨z, fun g => mul_right_cancel₀ hz ?_⟩
  rw [← hm, ← smul_eq_mul (g z), ← map_smul]
  congr 1
  ext x
  rw [mul_apply, PerR.smul_apply, resInd_apply, ofResidue_apply]
  split_ifs with hx
  · rw [hx]
  · rw [mul_zero, mul_zero]

/-- **A multiplicative unit state gives an extreme scaling state.** -/
theorem extreme_of_map_mul (hβ : 1 < β) (hτ : IsUnitState τ) (hm : ∀ h k, τ (h * k) = τ h * τ k) :
    gibbs hβ τ hτ.toIsState ∈ (scalingStates β).extremePoints ℝ := by
  refine mem_extremePoints.2 ⟨⟨isState_gibbs hβ hτ.toIsState, scales_gibbs hβ hτ⟩, ?_⟩
  suffices H : ∀ F₁ ∈ scalingStates β, ∀ F₂ ∈ scalingStates β, ∀ a b : ℝ, 0 < a → 0 < b → a + b = 1 →
      a • F₁ + b • F₂ = gibbs hβ τ hτ.toIsState → F₁ = gibbs hβ τ hτ.toIsState by
    rintro F₁ h₁ F₂ h₂ ⟨a, b, ha, hb, hab, e⟩
    exact ⟨H F₁ h₁ F₂ h₂ a b ha hb hab e, H F₂ h₂ F₁ h₁ b a hb ha (by rw [add_comm, hab])
      (by rw [add_comm]; exact e)⟩
  rintro F₁ ⟨h₁, h₁'⟩ F₂ ⟨h₂, h₂'⟩ a b ha hb hab e
  obtain ⟨τ₁, hτ₁, rfl⟩ := exists_eq_gibbs hβ h₁ h₁'
  obtain ⟨τ₂, hτ₂, rfl⟩ := exists_eq_gibbs hβ h₂ h₂'
  -- the combination of the unit states is a unit state, so it is `τ`
  have hu : IsUnitState (a • τ₁ + b • τ₂) := by
    refine ⟨⟨?_, fun h hh => ?_⟩, fun p hp h => ?_⟩
    · show (a : ℂ) * τ₁ 1 + (b : ℂ) * τ₂ 1 = 1
      rw [hτ₁.one, hτ₂.one, mul_one, mul_one]; exact_mod_cast hab
    · exact add_nonneg (mul_nonneg (Complex.zero_le_real.2 ha.le) (hτ₁.nonneg h hh))
        (mul_nonneg (Complex.zero_le_real.2 hb.le) (hτ₂.nonneg h hh))
    · show (a : ℂ) * τ₁ _ + (b : ℂ) * τ₂ _ = 0
      rw [hτ₁.mult_eq_zero p hp, hτ₂.mult_eq_zero p hp, mul_zero, mul_zero, add_zero]
  have e' : a • τ₁ + b • τ₂ = τ := by
    refine gibbs_injective hβ hu hτ ?_
    rw [← e]
    exact gibbs_add_smul hβ hu.toIsState hτ₁.toIsState hτ₂.toIsState rfl
  refine gibbs_congr hβ _ _ ?_
  ext h
  obtain ⟨N, hN, g, rfl⟩ := exists_eq_ofResidue h
  haveI : NeZero N := ⟨hN.ne'⟩
  obtain ⟨z, hz⟩ := exists_residue hτ.toIsState hm hN
  -- on the indicators of the other residue classes `τ₁` vanishes
  have h0 : ∀ y, y ≠ z → τ₁ (resInd N hN y) = 0 := by
    intro y hy
    have hpos : ∀ σ : Per →ₗ[ℂ] ℂ, IsState σ → 0 ≤ σ (resInd N hN y) := fun σ hσ =>
      hσ.nonneg _ fun x => by rw [resInd_apply]; split_ifs <;> simp
    have h3 : (a : ℂ) * τ₁ (resInd N hN y) + (b : ℂ) * τ₂ (resInd N hN y) = 0 := by
      have := LinearMap.congr_fun e' (resInd N hN y)
      rw [resInd, hz, Pi.single_eq_of_ne hy.symm] at this
      exact this
    have h4 := (add_eq_zero_iff_of_nonneg (mul_nonneg (Complex.zero_le_real.2 ha.le) (hpos τ₁ hτ₁.toIsState))
      (mul_nonneg (Complex.zero_le_real.2 hb.le) (hpos τ₂ hτ₂.toIsState))).1 h3
    exact (mul_eq_zero.1 h4.1).resolve_left (by exact_mod_cast ha.ne')
  have h5 : τ₁ (resInd N hN z) = 1 := by
    rw [← hτ₁.one, ← Finset.sum_eq_single (f := fun y => τ₁ (resInd N hN y)) z (fun y _ hy => h0 y hy)
      (fun h => absurd (Finset.mem_univ z) h), ← map_sum]
    congr 1
    ext x
    rw [PerR.sum_apply]
    simp only [resInd_apply, Finset.sum_ite_eq, Finset.mem_univ, if_true, one_apply]
  rw [hz, ofResidue_eq_sum, map_sum, Finset.sum_eq_single z]
  · rw [map_smul, h5, smul_eq_mul, mul_one]
  · intro y _ hy
    rw [map_smul, h0 y hy, smul_zero]
  · exact fun h => absurd (Finset.mem_univ z) h

end BostConnes
