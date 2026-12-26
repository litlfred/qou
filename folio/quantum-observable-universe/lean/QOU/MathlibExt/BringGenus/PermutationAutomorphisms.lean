import QOU.MathlibExt.BringGenus.Genus

/-!
# Every permutation of Bring's coordinates is an automorphism

For `IsBring k z` with `2 ≠ 0` and `5 ≠ 0` in `k`:

* `IsBring.perm`: `z ∘ π` is again `IsBring` for every `π ∈ S₅` (Bring's equations and the field
  of ratios are symmetric);
* `IsBring.existsUnique_aut`: for every `π` there is exactly one `σ ∈ Aut(F/k)` with
  `σ (zᵢ / zⱼ) = z_{π i} / z_{π j}`, by uniqueness of the field over `k` (`IsBring.exists_equiv'`)
  and `IsBring.hom_ext`;
* `IsBring.permHom`: these form a group homomorphism `S₅ →* Aut(F/k)`, and it is injective
  (`IsBring.permHom_injective`): every ratio `zᵢ / zⱼ` with `i ≠ j` is transcendental, while
  `σ_π = 1` with `π i ≠ i` would make `z_{π i} / zᵢ` a root of unity.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch

namespace Hyperelliptic

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] {z : Fin 5 → F}

theorem bringE2_swap (z : Fin 5 → F) (a b : Fin 5) :
    bringE2 (z ∘ Equiv.swap a b) = bringE2 z := by
  fin_cases a <;> fin_cases b <;>
    simp [bringE2, Equiv.swap_apply_def, Function.comp] <;> ring

theorem bringE3_swap (z : Fin 5 → F) (a b : Fin 5) :
    bringE3 (z ∘ Equiv.swap a b) = bringE3 z := by
  fin_cases a <;> fin_cases b <;>
    simp [bringE3, Equiv.swap_apply_def, Function.comp] <;> ring

theorem bringE2_perm (π : Equiv.Perm (Fin 5)) : ∀ z : Fin 5 → F, bringE2 (z ∘ π) = bringE2 z := by
  induction π using Equiv.Perm.swap_induction_on with
  | one => intro z; rfl
  | swap_mul f x y _ ih =>
    intro z
    have : z ∘ ⇑(Equiv.swap x y * f) = (z ∘ Equiv.swap x y) ∘ f := rfl
    rw [this, ih, bringE2_swap]

theorem bringE3_perm (π : Equiv.Perm (Fin 5)) : ∀ z : Fin 5 → F, bringE3 (z ∘ π) = bringE3 z := by
  induction π using Equiv.Perm.swap_induction_on with
  | one => intro z; rfl
  | swap_mul f x y _ ih =>
    intro z
    have : z ∘ ⇑(Equiv.swap x y * f) = (z ∘ Equiv.swap x y) ∘ f := rfl
    rw [this, ih, bringE3_swap]

/-- Permuting the coordinates keeps `IsBring`. -/
theorem IsBring.perm (h : IsBring k z) (π : Equiv.Perm (Fin 5)) : IsBring k (z ∘ π) where
  eqs := ⟨by rw [← h.eqs.e1]; exact Equiv.sum_comp π z, by rw [bringE2_perm, h.eqs.e2],
    by rw [bringE3_perm, h.eqs.e3]⟩
  gen := by
    rw [← h.gen]
    congr 1
    ext f
    constructor
    · rintro ⟨⟨i, j⟩, rfl⟩; exact ⟨⟨π i, π j⟩, rfl⟩
    · rintro ⟨⟨i, j⟩, rfl⟩
      exact ⟨⟨π.symm i, π.symm j⟩, by simp⟩
  trans := by
    obtain ⟨i, j, hij⟩ := h.trans
    exact ⟨π.symm i, π.symm j, by simpa using hij⟩

/-- **Each permutation of the coordinates comes from exactly one automorphism.** -/
theorem IsBring.existsUnique_aut (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    (π : Equiv.Perm (Fin 5)) :
    ∃! σ : F ≃ₐ[k] F, ∀ i j, σ (z i / z j) = z (π i) / z (π j) := by
  obtain ⟨σ, hσ⟩ := h.exists_equiv' (IsBring.perm h π) h2 h5
  refine ⟨σ, hσ, fun τ hτ => AlgEquiv.ext fun f => ?_⟩
  refine h.hom_ext (τ : F →+* F) (σ : F →+* F) (fun c => ?_) (fun i j => ?_) f
  · change τ (algebraMap k F c) = σ (algebraMap k F c)
    rw [AlgEquiv.commutes, AlgEquiv.commutes]
  · change τ (z i / z j) = σ (z i / z j)
    rw [hτ, hσ]; simp

/-- A permutation taking `i₀ ↦ a`, `j₀ ↦ b`, for `i₀ ≠ j₀`, `a ≠ b`. -/
theorem exists_perm_pair {i₀ j₀ a b : Fin 5} (hij : i₀ ≠ j₀) (hab : a ≠ b) :
    ∃ π : Equiv.Perm (Fin 5), π i₀ = a ∧ π j₀ = b := by
  set j₁ := Equiv.swap i₀ a j₀ with hj₁
  have hj₁a : j₁ ≠ a := by
    intro h
    have : Equiv.swap i₀ a j₀ = Equiv.swap i₀ a i₀ := by rw [← hj₁, h, Equiv.swap_apply_left]
    exact hij (Equiv.injective _ this).symm
  refine ⟨Equiv.swap j₁ b * Equiv.swap i₀ a, ?_, ?_⟩
  · rw [Equiv.Perm.mul_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_of_ne_of_ne hj₁a.symm hab]
  · rw [Equiv.Perm.mul_apply, ← hj₁, Equiv.swap_apply_left]

/-- Every ratio `zᵢ / zⱼ` with `i ≠ j` is transcendental. -/
theorem IsBring.transcendental (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    {a b : Fin 5} (hab : a ≠ b) : Transcendental k (z a / z b) := by
  obtain ⟨i₀, j₀, ht⟩ := h.trans
  have hij : i₀ ≠ j₀ := by
    rintro rfl
    by_cases hz : z i₀ = 0
    · rw [hz, div_zero] at ht; exact ht isAlgebraic_zero
    · rw [div_self hz] at ht; exact ht isAlgebraic_one
  obtain ⟨π, hπa, hπb⟩ := exists_perm_pair hij hab
  obtain ⟨σ, hσ, -⟩ := IsBring.existsUnique_aut h h2 h5 π
  intro halg
  apply ht
  have := halg.algHom (σ.symm : F →ₐ[k] F)
  rw [← hπa, ← hπb, ← hσ] at this
  simpa using this

/-- A permutation that fixes every ratio is the identity. -/
theorem IsBring.perm_eq_one (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    {τ : Equiv.Perm (Fin 5)} (hτ : ∀ i j, z (τ i) / z (τ j) = z i / z j) : τ = 1 := by
  have hz : ∀ a, z a ≠ 0 := by
    intro a ha
    have : (1 : Fin 5) + a ≠ a := by
      intro h1; have := congrArg (· - a) h1; simp at this
    have ht := IsBring.transcendental h h2 h5 this
    rw [ha, div_zero] at ht
    exact ht isAlgebraic_zero
  by_contra hne
  obtain ⟨i, hi⟩ : ∃ i, τ i ≠ i := by
    by_contra hall
    push_neg at hall
    exact hne (Equiv.ext hall)
  set c := z (τ i) / z i with hc
  have hcj : ∀ j, z (τ j) = c * z j := by
    intro j
    have e := hτ i j
    rw [div_eq_div_iff (hz _) (hz _)] at e
    rw [hc, div_mul_eq_mul_div, eq_div_iff (hz i)]
    linear_combination -e
  have hpow : ∀ m j, z ((τ ^ m) j) = c ^ m * z j := by
    intro m
    induction m with
    | zero => intro j; simp
    | succ m ih => intro j; rw [pow_succ, Equiv.Perm.mul_apply, ih, hcj, pow_succ, mul_assoc]
  have hm := pow_orderOf_eq_one τ
  have hm0 := orderOf_pos τ
  have h1 := hpow (orderOf τ) i
  rw [hm, Equiv.Perm.one_apply] at h1
  have hc1 : c ^ orderOf τ = 1 := by
    have := mul_right_cancel₀ (hz i) (h1.symm.trans (one_mul _).symm)
    exact this
  apply IsBring.transcendental h h2 h5 hi
  refine ⟨Polynomial.X ^ orderOf τ - Polynomial.C 1,
    Polynomial.X_pow_sub_C_ne_zero hm0 1, ?_⟩
  rw [← hc]; simp [hc1]

/-- **`Aut(F/k) ≅ S₅`**, given that every automorphism permutes the coordinates
(`IsBring.automorphism`, which needs a fifth root of unity and `30 ≠ 0`). -/
theorem IsBring.exists_mulEquiv (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    (hsurj : ∀ σ : F ≃ₐ[k] F, ∃ π : Equiv.Perm (Fin 5), ∀ i j,
      σ (z i / z j) = z (π i) / z (π j)) :
    ∃ φ : Equiv.Perm (Fin 5) ≃* (F ≃ₐ[k] F), ∀ π i j, φ π (z i / z j) = z (π i) / z (π j) := by
  choose σ hσ huniq using fun π => IsBring.existsUnique_aut h h2 h5 π
  have hmul : ∀ π ρ, σ (π * ρ) = σ π * σ ρ := fun π ρ => (huniq (π * ρ) _ fun i j => by
    rw [AlgEquiv.mul_apply, hσ, hσ]; rfl).symm
  have hinj : Function.Injective σ := by
    intro π ρ hπρ
    have e : ∀ i j, z ((π * ρ⁻¹) i) / z ((π * ρ⁻¹) j) = z i / z j := by
      intro i j
      have h1 := hσ π (ρ⁻¹ i) (ρ⁻¹ j)
      rw [hπρ, hσ ρ] at h1
      simpa using h1.symm
    have := IsBring.perm_eq_one h h2 h5 e
    rw [mul_inv_eq_one] at this
    exact this
  have hsj : Function.Surjective σ := by
    intro τ
    obtain ⟨π, hπ⟩ := hsurj τ
    exact ⟨π, (huniq π τ hπ).symm⟩
  exact ⟨MulEquiv.ofBijective (MonoidHom.mk' σ hmul) ⟨hinj, hsj⟩, hσ⟩

end Hyperelliptic

end RiemannRoch
