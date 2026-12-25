import QOU.Transcendental.OperatorAlgebra.CStarCategory

/-!
# The convolution with the identity is strictly positive on a haploid algebra

Let `X` be a haploid algebra with a non-degenerate Frobenius form in a C*-tensor category. For a
non-zero positive endomorphism `T`, the endomorphism `(T ⋆ 1) ⋆ 1` is bounded below by a positive
multiple of the identity.

Why it holds. Put `E = η* η`, a positive multiple of a projection, with `E ⋆ 1 = 1` by the unit
law. Since `Hom(1, X)` is spanned by `η`, the composite of `η` with `y = T ⋆ 1` is `t η`, so `E`
reduces `y` and `y` is the scalar `t` there. Non-degeneracy of the form gives `t ≠ 0`. Hence
`y ≥ c E` with `c > 0`, and a second convolution with the identity gives `y ⋆ 1 ≥ c`.

This is the irreducibility step in the proof of Theorem 3.2 of S. Carpi, T. Gaudio, L. Giorgetti
and R. Hillier, arXiv:2211.12790.

Archimedean step: T3 `haploid_strictly_positive`
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C]

/-- On a haploid algebra with a non-degenerate form, `(T ⋆ 1) ⋆ 1 ≥ c` with `c > 0` for every
non-zero positive `T`. -/
theorem haploid_strictly_positive [CStarCategory C] {X : C} [MonObj X]
    [FiniteDimensional ℂ (X ⟶ X)] (hX : IsHaploid ℂ X) {ε : X ⟶ 𝟙_ C} (hε : IsFrobeniusForm ε)
    {T : X ⟶ X} (hT : 0 ≤ (CStarCategory.endModel X).equiv T) (hT0 : T ≠ 0) :
    ∃ c : ℝ, 0 < c ∧
      c • (1 : EndAlg X) ≤ (CStarCategory.endModel X).equiv (conv (conv T (𝟙 X)) (𝟙 X)) := by
  set φ := CStarCategory.endModel X
  have hz : ∀ {Y Z : C} (f : Y ⟶ Z), f ≫ dag f = 0 → f = 0 := by
    intro Y Z f h
    have h1 := CStarCategory.norm_comp_dag f
    have h2 := CStarCategory.norm_smul (0 : ℂ) (0 : Y ⟶ Y)
    rw [zero_smul, norm_zero, zero_mul] at h2
    rw [h, h2] at h1
    exact CStarCategory.eq_zero_of_norm f (mul_self_eq_zero.1 h1.symm)
  -- a scalar that keeps a non-zero positive element positive is a non-negative real
  have hreal : ∀ {x : EndAlg X}, 0 ≤ x → x ≠ 0 → ∀ {r : ℂ}, 0 ≤ r • x → ∃ s : ℝ, 0 ≤ s ∧ r = s := by
    intro x hx hx0 r h
    have h1 : star r • x = r • x := by
      have := h.star_eq
      rwa [star_smul, hx.star_eq] at this
    have h2 : star r = r := smul_left_injective ℂ hx0 h1
    obtain ⟨s, rfl⟩ : ∃ s : ℝ, r = s := ⟨r.re, (Complex.conj_eq_iff_re.1 h2).symm⟩
    refine ⟨s, ?_, rfl⟩
    by_contra hs
    have h3 : (0 : EndAlg X) ≤ s • x := by simpa using h
    have h4 : 0 ≤ (-s) • x := smul_nonneg (by linarith) hx
    rw [neg_smul] at h4
    have h5 : s • x = 0 := le_antisymm (neg_nonneg.1 h4) h3
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h5 with h6 | h6
    · exact hs h6.ge
    · exact hx0 h6
  obtain ⟨g, rfl⟩ := φ.nonneg_iff.1 hT
  have hg : g ≠ 0 := by rintro rfl; simp at hT0
  have h1 : (0 : EndAlg X) ≤ φ.equiv (𝟙 X) := by rw [φ.map_id]; exact zero_le_one
  have hy := φ.conv_nonneg hT h1
  have hne := hX.unit_comp_conv_ne_zero hz hε hg
  obtain ⟨t, ht⟩ := hX.exists_smul (η ≫ conv (g ≫ dag g) (𝟙 X))
  obtain ⟨a, ha⟩ := hX.exists_smul ((η ≫ dag (η : 𝟙_ C ⟶ X)) ≫ η)
  have ht0 : t ≠ 0 := by rintro rfl; exact hne (by rw [ht, zero_smul])
  have he : 0 ≤ φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) := by
    simpa only [dag_dag] using φ.nonneg_comp_dag (dag (η : 𝟙_ C ⟶ X))
  have he0 : φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) ≠ 0 := by
    intro h
    have h2 := (AddEquiv.map_eq_zero_iff _).1 h
    have h3 := hz (dag (η : 𝟙_ C ⟶ X)) (by rwa [dag_dag])
    exact hX.unit_ne_zero (by rw [← dag_dag (η : 𝟙_ C ⟶ X), h3, dag_zero])
  have hee : φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) * φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) =
      a • φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) := by
    rw [← φ.map_comp, ← φ.map_smul]; congr 1
    rw [Category.assoc, ← Category.assoc η, ha, Linear.comp_smul]
  have hey : φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) * φ.equiv (conv (g ≫ dag g) (𝟙 X)) =
      t • φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) := by
    rw [← φ.map_comp, ← φ.map_smul]; congr 1
    rw [Category.assoc, ht, Linear.comp_smul]
  obtain ⟨c, hc, hcy⟩ : ∃ c : ℝ, 0 < c ∧ c • φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) ≤
      φ.equiv (conv (g ≫ dag g) (𝟙 X)) := by
    generalize φ.equiv (dag (η : 𝟙_ C ⟶ X) ≫ η) = e at he he0 hee hey
    generalize φ.equiv (conv (g ≫ dag g) (𝟙 X)) = y at hy hey
    have hee0 : e * e ≠ 0 := by
      intro h
      have : star e * e = 0 := by rwa [he.star_eq]
      exact he0 ((CStarRing.star_mul_self_eq_zero_iff e).1 this)
    have hee1 : 0 ≤ e * e := by simpa [he.star_eq] using star_mul_self_nonneg e
    obtain ⟨α, hα, rfl⟩ := hreal he he0 (hee ▸ hee1)
    have hα0 : α ≠ 0 := by rintro rfl; exact hee0 (by simp [hee])
    have h1 : 0 ≤ t • (e * e) := by
      have := star_right_conjugate_nonneg hy e
      rwa [he.star_eq, hey, smul_mul_assoc] at this
    obtain ⟨τ, hτ, rfl⟩ := hreal hee1 hee0 h1
    have hτ0 : τ ≠ 0 := by rintro rfl; simp at ht0
    have hye : y * e = (τ : ℂ) • e := by
      have := congrArg star hey
      rwa [star_mul, he.star_eq, hy.star_eq, star_smul, he.star_eq,
        show star (τ : ℂ) = τ from Complex.conj_ofReal τ] at this
    have h2 := smul_smul_le_of_corner hy he.star_eq (Complex.conj_ofReal α) hee hey hye
    have hα1 : 0 < α := lt_of_le_of_ne hα hα0.symm
    refine ⟨α⁻¹ * τ, by positivity, ?_⟩
    rw [Complex.coe_smul, Complex.coe_smul, Complex.coe_smul, Complex.coe_smul] at h2
    have h3 := (smul_le_smul_iff_of_pos_left hα1).1 h2
    rw [mul_smul]
    calc α⁻¹ • τ • e ≤ α⁻¹ • α • y := smul_le_smul_of_nonneg_left h3 (inv_nonneg.2 hα)
      _ = y := by rw [smul_smul, inv_mul_cancel₀ hα0, one_smul]
  refine ⟨c, hc, ?_⟩
  have h4 : 0 ≤ φ.equiv (conv (g ≫ dag g) (𝟙 X) - (c : ℂ) • (dag (η : 𝟙_ C ⟶ X) ≫ η)) := by
    rw [map_sub, φ.map_smul, sub_nonneg]; simpa using hcy
  have h5 := φ.conv_nonneg h4 h1
  have h6 : conv (conv (g ≫ dag g) (𝟙 X) - (c : ℂ) • (dag (η : 𝟙_ C ⟶ X) ≫ η)) (𝟙 X) =
      conv (conv (g ≫ dag g) (𝟙 X)) (𝟙 X) - (c : ℂ) • 𝟙 X := by
    rw [sub_eq_add_neg, ← neg_smul, conv_add, conv_smul, conv_unit_id, neg_smul, sub_eq_add_neg]
  rw [h6, map_sub, φ.map_smul, φ.map_id, sub_nonneg] at h5
  simpa using h5

end QOU.OperatorAlgebra
