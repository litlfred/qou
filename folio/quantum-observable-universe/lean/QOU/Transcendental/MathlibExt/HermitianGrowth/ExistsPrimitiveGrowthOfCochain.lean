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
coboundary is its cocycle.  The function `H` is the weight, the set `S` is a set of units, and `T` a
finite set that contains the elements of `Γ` whose translate of the cutoff function is not zero
near some `g g*`, with `g ∈ S`. -/
theorem exists_primitive_growth_of_cochain (hA : ∀ r, 0 ≤ r → Convex ℝ (bounded A r))
    (hcone : Convex ℝ (squares A)) (c : Cutoff ((action A).comap f)) (S : Set Aˣ)
    {H : Aˣ → ℝ} (hH : ∀ g ∈ S, 1 ≤ H g) (hS : ∀ g ∈ S, ‖((g⁻¹ : Aˣ) : A)‖ ≤ H g) (T : Finset Γ)
    (hT : ∀ g ∈ S, ∀ᶠ y in 𝓝 ((action A).act g 1), ∀ γ ∉ T,
      c.χ ((action A).act (f γ⁻¹) y) = 0)
    (hχ : ∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S,
      ‖iteratedFDeriv ℝ j (fun y => c.χ ((action A).act (f γ⁻¹) ((action A).act g y))) 1‖ ≤
        C * H g ^ j)
    (q : ℕ) {p : ℕ} (hp : ∀ g ∈ S, ∀ j, ‖(g : A)‖ ^ (2 * (q + 1 + j)) ≤ H g ^ (p + j))
        {η : smoothForms F (cone A) (q + 1)}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) (q + 1)).invariants)
    (b : (Fin (q + 1) → Γ) → F) (hbΓ : ∀ g γ, b (fun i => g * γ i) = b γ)
    (hb : ∀ γ : Fin (q + 2) → Γ, simplexIntegral hcone (q + 1)
      (fun i => ⟨(action A).act (f (γ i)) 1, (action A).mapsTo _ one_mem_squares⟩) η =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • b (i.removeNth γ)) :
    ∃ ξ ∈ (((action A).comap f).formsρ ((1 : Aˣ →* (F →L[ℝ] F)).comp f) q).invariants,
      η = SmoothForms.d ξ ∧ ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S,
        ‖iteratedFDeriv ℝ j (pull (sandwich (g : A) (star (g : A)))
          (ContinuousLinearMap.contDiff _).contDiffOn ((action A).mapsTo g) ξ).1 1‖ ≤
            C * H g ^ (p + (3 * q + 2) + j) := by
  let y (g : Aˣ) : cone A := ⟨(action A).act g 1, (action A).mapsTo _ one_mem_squares⟩
  have hy (g h : Aˣ) : (y (g * h) : Herm A) = (action A).act g (y h) :=
    (action A).mul_act g h 1 one_mem_squares
  have hy₁ (g : Aˣ) : ((y g : Herm A) : A) = g * star (g : A) := sandwich_one (g : A)
  have hyS (g h : Aˣ) : (y h : Herm A) = (action A).act g (y (g⁻¹ * h)) := by
    rw [← hy, mul_inv_cancel_left]
  have hdist (γ : Γ) : ∃ C, ∀ g : S,
      ‖(y ((g : Aˣ)⁻¹ * f γ) : Herm A) - 1‖ ≤ C * H g ^ 2 := by
    refine ⟨‖(f γ : A)‖ ^ 2 + 1, fun g => ?_⟩
    change ‖((y ((g : Aˣ)⁻¹ * f γ) : Herm A) : A) - ((1 : Herm A) : A)‖ ≤ _
    rw [hy₁, coe_one]
    refine (norm_sub_le _ _).trans ?_
    rw [norm_one, add_mul, one_mul, ← mul_pow]
    refine add_le_add ((norm_mul_le _ _).trans ?_) (one_le_pow₀ (hH g g.2))
    rw [norm_star, ← pow_two, Units.val_mul, mul_comm ‖(f γ : A)‖]
    exact pow_le_pow_left₀ (norm_nonneg _) ((norm_mul_le _ _).trans
      (mul_le_mul_of_nonneg_right (hS g g.2) (norm_nonneg _))) 2
  have hp' (g : Aˣ) (hg : g ∈ S) (j : ℕ) :
      max 1 ‖(g : A)‖ ^ (2 * (q + 1 + j)) ≤ H g ^ (p + j) := by
    rcases max_choice 1 ‖(g : A)‖ with h | h
    · rw [h, one_pow]
      exact one_le_pow₀ (hH g hg)
    · rw [h]
      exact hp g hg j
  have hbd (r : ℝ) (j : ℕ) : ∃ M, 0 ≤ M ∧ ∀ g ∈ S, ∀ a ∈ bounded A (r * max 1 ‖(g : A)‖),
      ‖iteratedFDeriv ℝ j η.1 a‖ ≤ M * H g ^ (p + j) := by
    refine ⟨r ^ (2 * (q + 1 + j)) * ‖iteratedFDeriv ℝ j η.1 1‖, mul_nonneg
      ((even_two_mul _).pow_nonneg r) (norm_nonneg _), fun g hg a ha => ?_⟩
    refine (norm_iteratedFDeriv_le_of_invariant hη ha j).trans ?_
    rw [← pow_mul, ← pow_mul, ← pow_add, ← mul_add, mul_pow, mul_right_comm]
    exact mul_le_mul_of_nonneg_left (hp' g hg j) (mul_nonneg ((even_two_mul _).pow_nonneg r)
      (norm_nonneg _))
  have hK (s : Finset Γ) : ∃ K : S → Set (Herm A), (∀ g, K g ⊆ cone A) ∧
      (∀ g, Convex ℝ (K g)) ∧ (∀ g, 1 ∈ K g) ∧
      (∀ g : S, ∀ γ ∈ s, (y ((g : Aˣ)⁻¹ * f γ) : Herm A) ∈ K g) ∧
      ∀ j, ∃ M, ∀ g : S, ∀ z ∈ K g, ‖iteratedFDeriv ℝ j η.1 z‖ ≤ M * H g ^ (p + j) := by
    let r : ℝ := 1 + ∑ γ ∈ s, ‖((f γ)⁻¹ : Aˣ).1‖
    have hr : 1 ≤ r := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => norm_nonneg _)
    have hr₀ : 0 ≤ r := zero_le_one.trans hr
    refine ⟨fun g => bounded A (r * max 1 ‖((g : Aˣ) : A)‖), fun g a ⟨h, hg, _⟩ => ⟨h, hg⟩,
      fun g => hA _ (mul_nonneg hr₀ (zero_le_one.trans (le_max_left _ _))),
      fun g => ⟨1, ?_, ?_⟩, fun g γ hγ => ⟨(g : Aˣ)⁻¹ * f γ, hy₁ _, ?_⟩,
      fun j => have ⟨M, _, h⟩ := hbd r j; ⟨M, fun g => h g g.2⟩⟩
    · rw [coe_one, Units.val_one, star_one, mul_one]
    · rw [inv_one, Units.val_one, norm_one]
      exact one_le_mul_of_one_le_of_one_le hr (le_max_left _ _)
    · rw [mul_inv_rev, inv_inv, Units.val_mul]
      refine (norm_mul_le _ _).trans (mul_le_mul ?_ (le_max_right _ _) (norm_nonneg _) hr₀)
      exact (Finset.single_le_sum (f := fun γ => ‖((f γ)⁻¹ : Aˣ).1‖) (fun _ _ => norm_nonneg _)
        hγ).trans (le_add_of_nonneg_left zero_le_one)
  obtain ⟨ξ, hξ, hξ', hg⟩ := c.exists_invariant_primitive_growth (X := S)
    (a := fun g => sandwich ((g : Aˣ) : A) (star ((g : Aˣ) : A)))
    (ha := fun g => (action A).mapsTo (g : Aˣ)) (o := 1) (H := fun g => H g)
    ((1 : Aˣ →* (F →L[ℝ] F)).comp f) hcone (fun g => hH g g.2) T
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
