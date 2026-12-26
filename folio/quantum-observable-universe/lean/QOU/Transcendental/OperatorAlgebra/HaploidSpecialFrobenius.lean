import QOU.Transcendental.OperatorAlgebra.HaploidStrictPositivity

/-!
# A special haploid algebra satisfies the Frobenius relation

Let `X` be a haploid algebra with a non-degenerate Frobenius form in a C*-tensor category, with
`μ μ* = γ` for some `γ > 0`. Then `μ` and `μ*` satisfy the Frobenius relation.

Why it holds. Let `b : X ⟶ X ⊗ X` be the multiplication with one leg bent by the coevaluation, and
let `z = b b*`, a positive endomorphism. The Frobenius relation is equivalent to the vanishing of a
morphism `D`, and associativity gives `D D* = z ⋆ 1 - γ z` (`bend_defect`). So `z ⋆ 1 ≥ γ z`. Let
`t` be the least scalar with `z ≤ t`. If `z ≠ t` then strict positivity of the double convolution
with the identity gives `γ² z ≤ γ² t - c` with `c > 0`, against the choice of `t`. So `z = t`,
`z ⋆ 1 = γ z` and `D = 0`.

The statement is Lemma 2.11 of S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790,
due to R. Longo and J. E. Roberts (1997), in the haploid case.

Archimedean step: T3 `haploid_frobenius_of_special`
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C]

/-- A special haploid algebra with a non-degenerate form satisfies the Frobenius relation. -/
theorem haploid_frobenius_of_special [CStarCategory C] {X : C} [MonObj X]
    [FiniteDimensional ℂ (X ⟶ X)] (hX : IsHaploid ℂ X) {ε : X ⟶ 𝟙_ C} (hε : IsFrobeniusForm ε)
    {γ : ℝ} (hγ : 0 < γ) (h1 : dag (μ : X ⊗ X ⟶ X) ≫ μ = (γ : ℂ) • 𝟙 X) :
    X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ μ ▷ X = μ ≫ dag (μ : X ⊗ X ⟶ X) := by
  set φ := CStarCategory.endModel X
  have hz : ∀ {Y Z : C} (f : Y ⟶ Z), f ≫ dag f = 0 → f = 0 := by
    intro Y Z f h
    have h1 := CStarCategory.norm_comp_dag f
    have h2 := CStarCategory.norm_smul (0 : ℂ) (0 : Y ⟶ Y)
    rw [zero_smul, norm_zero, zero_mul] at h2
    rw [h, h2] at h1
    exact CStarCategory.eq_zero_of_norm f (mul_self_eq_zero.1 h1.symm)
  obtain ⟨i, hi⟩ := hε
  refine frobenius_of_bend hi (sub_eq_zero.1 (hz _ ?_))
  have hd := bend_defect (R := ℂ) (by simp) h1 i
  rw [hd]
  have hnn := φ.nonneg_comp_dag (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom -
    bend i ≫ X ◁ dag (μ : X ⊗ X ⟶ X))
  rw [hd] at hnn
  set z : X ⟶ X := bend i ≫ dag (bend i) with hzz
  have hz1 : 0 ≤ φ.equiv z := φ.nonneg_comp_dag _
  have hid : conv (𝟙 X) (𝟙 X) = (γ : ℂ) • 𝟙 X := by simp [conv, h1]
  -- the largest `t` is the norm
  set t : ℝ := ‖φ.equiv z‖ with ht
  have hle : φ.equiv z ≤ t • (1 : EndAlg X) := by
    have := IsSelfAdjoint.le_algebraMap_norm_self (a := φ.equiv z) hz1.isSelfAdjoint
    rwa [Algebra.algebraMap_eq_smul_one] at this
  have hw : z = (t : ℂ) • 𝟙 X := by
    by_contra hne
    have hw0 : 0 ≤ φ.equiv ((t : ℂ) • 𝟙 X - z) := by
      rw [map_sub, φ.map_smul, φ.map_id, sub_nonneg]; simpa using hle
    obtain ⟨c, hc, hcw⟩ := haploid_strictly_positive hX ⟨i, hi⟩ hw0 (fun h => hne (sub_eq_zero.1 h).symm)
    have h2 := φ.conv_nonneg hnn (by rw [φ.map_id]; exact zero_le_one : (0 : EndAlg X) ≤ φ.equiv (𝟙 X))
    have e1 : conv (conv z (𝟙 X) - (γ : ℂ) • z) (𝟙 X) =
        conv (conv z (𝟙 X)) (𝟙 X) - (γ : ℂ) • conv z (𝟙 X) := by
      rw [sub_eq_add_neg, ← neg_smul, conv_add, conv_smul, neg_smul, ← sub_eq_add_neg]
    have e2 : conv (conv ((t : ℂ) • 𝟙 X - z) (𝟙 X)) (𝟙 X) =
        ((t : ℂ) * γ * γ) • 𝟙 X - conv (conv z (𝟙 X)) (𝟙 X) := by
      rw [show (t : ℂ) • 𝟙 X - z = (t : ℂ) • 𝟙 X + (-1 : ℂ) • z by module, conv_add, conv_add,
        conv_smul, conv_smul, conv_smul, conv_smul, hid, conv_smul, hid]
      module
    rw [e1, map_sub, sub_nonneg, φ.map_smul] at h2
    rw [map_sub, sub_nonneg, φ.map_smul] at hnn
    rw [e2, map_sub, φ.map_smul, φ.map_id] at hcw
    have h3 : (γ * γ) • φ.equiv z ≤ (γ * γ) • ((t - c / (γ * γ)) • (1 : EndAlg X)) := by
      calc (γ * γ) • φ.equiv z = γ • (γ : ℂ) • φ.equiv z := by simp [mul_smul]
        _ ≤ γ • φ.equiv (conv z (𝟙 X)) := smul_le_smul_of_nonneg_left hnn hγ.le
        _ = (γ : ℂ) • φ.equiv (conv z (𝟙 X)) := by simp
        _ ≤ φ.equiv (conv (conv z (𝟙 X)) (𝟙 X)) := h2
        _ ≤ ((t : ℂ) * γ * γ) • (1 : EndAlg X) - c • 1 := by
          rw [le_sub_iff_add_le, add_comm]; exact le_sub_iff_add_le.1 hcw
        _ = _ := by
          rw [show ((t : ℂ) * γ * γ) • (1 : EndAlg X) = (t * γ * γ) • (1 : EndAlg X) by
            rw [← Complex.coe_smul]; push_cast; rfl, ← sub_smul, smul_smul]
          congr 1; field_simp
    have h4 := (smul_le_smul_iff_of_pos_left (by positivity : 0 < γ * γ)).1 h3
    have hX1 : (1 : EndAlg X) ≠ 0 := by
      intro h; rw [h, smul_zero] at hle
      exact hne (by
        have h5 : ∀ x : EndAlg X, x = 0 := fun x => by rw [← _root_.mul_one x, h, mul_zero]
        exact φ.equiv.injective ((h5 _).trans (h5 _).symm))
    have : Nontrivial (EndAlg X) := ⟨1, 0, hX1⟩
    have h0 : (0 : EndAlg X) ≤ (t - c / (γ * γ)) • (1 : EndAlg X) := hz1.trans h4
    have hs : 0 ≤ t - c / (γ * γ) := by
      by_contra hs
      have h6 : (0 : EndAlg X) ≤ (-(t - c / (γ * γ))) • (1 : EndAlg X) := smul_nonneg (by linarith) zero_le_one
      rw [neg_smul] at h6
      rcases eq_zero_or_eq_zero_of_smul_eq_zero (le_antisymm (neg_nonneg.1 h6) h0) with h7 | h7
      · exact hs h7.ge
      · exact hX1 h7
    have h5 := CStarAlgebra.norm_le_norm_of_le_of_nonneg h4 hz1
    rw [norm_smul, CStarRing.norm_one, _root_.mul_one, Real.norm_of_nonneg hs, ← ht] at h5
    have : 0 < c / (γ * γ) := by positivity
    linarith
  rw [hw, conv_smul, hid, smul_comm, sub_self]

end QOU.OperatorAlgebra
