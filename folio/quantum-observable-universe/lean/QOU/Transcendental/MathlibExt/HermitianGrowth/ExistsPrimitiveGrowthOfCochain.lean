import QOU.Transcendental.MathlibExt.HermitianGrowth.OneLeNormInv

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 10 of 11: `exists_primitive_growth_of_cochain`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.exists_primitive_growth_of_cochain`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable [NormOneClass A] [CompleteSpace F] {Γ : Type} [Group Γ] {f : Γ →* Aˣ}

/-- The growth of the invariant primitive on the cone, for a form with an equivariant cochain whose
coboundary is its cocycle.  The set `S` is a set of units, and `T` a
finite set that contains the elements of `Γ` whose translate of the cutoff function is not zero
near some `g g*`, with `g ∈ S`. -/
theorem exists_primitive_growth_of_cochain (hA : ∀ r, 0 ≤ r → Convex ℝ (bounded A r))
    (hcone : Convex ℝ (squares A)) (c : Cutoff ((action A).comap f)) (S : Set Aˣ)
    (hS : ∀ g ∈ S, ‖(g : A)‖ ≤ 1) (T : Finset Γ)
    (hT : ∀ g ∈ S, ∀ᶠ y in 𝓝 ((action A).act g 1), ∀ γ ∉ T,
      c.χ ((action A).act (f γ⁻¹) y) = 0)
    (hχ : ∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S,
      ‖iteratedFDeriv ℝ j (fun y => c.χ ((action A).act (f γ⁻¹) ((action A).act g y))) 1‖ ≤
        C * ‖((g⁻¹ : Aˣ) : A)‖ ^ j)
    (q : ℕ) {η : smoothForms F (cone A) (q + 1)}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) (q + 1)).invariants)
    (b : (Fin (q + 1) → Γ) → F) (hbΓ : ∀ g γ, b (fun i => g * γ i) = b γ)
    (hb : ∀ γ : Fin (q + 2) → Γ, simplexIntegral hcone (q + 1)
      (fun i => ⟨(action A).act (f (γ i)) 1, (action A).mapsTo _ one_mem_squares⟩) η =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • b (i.removeNth γ)) :
    ∃ ξ ∈ (((action A).comap f).formsρ ((1 : Aˣ →* (F →L[ℝ] F)).comp f) q).invariants,
      η = SmoothForms.d ξ ∧ ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S,
        ‖iteratedFDeriv ℝ j (pull (sandwich (g : A) (star (g : A)))
          (ContinuousLinearMap.contDiff _).contDiffOn ((action A).mapsTo g) ξ).1 1‖ ≤
            C * ‖((g⁻¹ : Aˣ) : A)‖ ^ (3 * q + 2 + j) := by
  let y (g : Aˣ) : cone A := ⟨(action A).act g 1, (action A).mapsTo _ one_mem_squares⟩
  have hy (g h : Aˣ) : (y (g * h) : Herm A) = (action A).act g (y h) :=
    (action A).mul_act g h 1 one_mem_squares
  have hy₁ (g : Aˣ) : ((y g : Herm A) : A) = g * star (g : A) := sandwich_one (g : A)
  have hyS (g h : Aˣ) : (y h : Herm A) = (action A).act g (y (g⁻¹ * h)) := by
    rw [← hy, mul_inv_cancel_left]
  have hdist (γ : Γ) : ∃ C, ∀ g : S,
      ‖(y ((g : Aˣ)⁻¹ * f γ) : Herm A) - 1‖ ≤ C * ‖(((g : Aˣ)⁻¹ : Aˣ) : A)‖ ^ 2 := by
    refine ⟨‖(f γ : A)‖ ^ 2 + 1, fun g => ?_⟩
    have h₁ := one_le_norm_inv (hS g g.2)
    change ‖((y ((g : Aˣ)⁻¹ * f γ) : Herm A) : A) - ((1 : Herm A) : A)‖ ≤ _
    rw [hy₁, coe_one]
    refine (norm_sub_le _ _).trans ?_
    rw [norm_one, add_mul, one_mul, ← mul_pow]
    refine add_le_add ((norm_mul_le _ _).trans ?_) (one_le_pow₀ h₁)
    rw [norm_star, ← pow_two, Units.val_mul, mul_comm ‖(f γ : A)‖]
    exact pow_le_pow_left₀ (norm_nonneg _) (norm_mul_le _ _) 2
  have hK (s : Finset Γ) : ∃ K ⊆ (cone A : Set (Herm A)), Convex ℝ K ∧ 1 ∈ K ∧
      (∀ g : S, ∀ γ ∈ s, (y ((g : Aˣ)⁻¹ * f γ) : Herm A) ∈ K) ∧
      ∀ j, ∃ M, ∀ z ∈ K, ‖iteratedFDeriv ℝ j η.1 z‖ ≤ M := by
    let r : ℝ := 1 + ∑ γ ∈ s, ‖((f γ)⁻¹ : Aˣ).1‖
    have hr : 1 ≤ r := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => norm_nonneg _)
    refine ⟨bounded A r, fun a ⟨g, hg, _⟩ => ⟨g, hg⟩, hA r (zero_le_one.trans hr),
      ⟨1, ?_, ?_⟩, fun g γ hγ => ⟨(g : Aˣ)⁻¹ * f γ, hy₁ _, ?_⟩, exists_bound_of_invariant hη r⟩
    · rw [coe_one, Units.val_one, star_one, mul_one]
    · rwa [inv_one, Units.val_one, norm_one]
    · rw [mul_inv_rev, inv_inv, Units.val_mul]
      refine (norm_mul_le _ _).trans ((mul_le_of_le_one_right (norm_nonneg _) (hS g g.2)).trans ?_)
      exact (Finset.single_le_sum (f := fun γ => ‖((f γ)⁻¹ : Aˣ).1‖) (fun _ _ => norm_nonneg _)
        hγ).trans (le_add_of_nonneg_left zero_le_one)
  obtain ⟨ξ, hξ, hξ', hg⟩ := c.exists_invariant_primitive_growth (X := S)
    (a := fun g => sandwich ((g : Aˣ) : A) (star ((g : Aˣ) : A)))
    (ha := fun g => (action A).mapsTo (g : Aˣ)) (o := 1) (H := fun g => ‖((g⁻¹ : Aˣ) : A)‖)
    ((1 : Aˣ →* (F →L[ℝ] F)).comp f) hcone (fun g => one_le_norm_inv (hS g g.2)) T
    (fun g => hT g g.2)
    (fun γ hγ j => have ⟨C, hC, h⟩ := hχ γ hγ j; ⟨C, hC, fun g => h g g.2⟩)
    one_mem_squares (fun γ => sandwich (f γ : A) (star (f γ : A))) (fun _ => rfl)
    (fun γ => y (f γ))
    (fun g γ => (congrArg (fun h => (y h : Herm A)) (map_mul f g γ)).trans (hy _ _))
    (fun g γ => y ((g : Aˣ)⁻¹ * f γ)) (fun g γ => hyS g (f γ)) hdist q η
    (d_eq_zero_of_invariant hη)
    (fun γ => ((action A).formsρ_comap 1 f γ η).trans (hη (f γ)))
    (fun g => pull_eq_of_invariant hη g) hK b hbΓ hb
  exact ⟨ξ, hξ, hξ', fun j => have ⟨C, hC, h⟩ := hg j; ⟨C, hC, fun g hg => h ⟨g, hg⟩⟩⟩

end MathlibExt.HermitianSquares
