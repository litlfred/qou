import QOU.Transcendental.MathlibExt.ExactFormGrowth.GrowthPullNormalise

/-!
# An invariant form that is exact for a discrete group is zero

Let `ω` be a form on the cone that is invariant under all units and vanishes on the direction of the
scalars.  If `ω` is the differential of a form that is invariant under a discrete group and of
controlled growth on a set of representatives, then `ω = 0`.

* `SquareIntegrableForms.growth_pullNormalise`: the growth of the pullback along the normalisation.
* `SquareIntegrableForms.eq_zero_of_eq_d_of_growth`: the vanishing.

Archimedean step: T3 `SquareIntegrableForms.eq_zero_of_eq_d_of_growth`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  HomogeneousFunction TopologicalSpace
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A] {Γ : Type} [Group Γ]
  {E : Type} [NormedAddCommGroup E]

variable [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] [InnerProductSpace ℝ E] [CompleteSpace E]

/-- **An invariant form without a component along the scalars that is the differential of a
`Γ`-invariant form is zero**, if the cutoff function has controlled growth on a set `S` of
representatives and a power of the weight is square-integrable. -/
theorem eq_zero_of_eq_d_of_growth (hν : ν ≠ 0) (N : HomogeneousFunction A)
    (hA : ∀ r, 0 ≤ r → Convex ℝ (bounded A r)) (hcone : Convex ℝ (squares A))
    (f : Γ →* Aˣ) (hN : ∀ γ, N.toFun ((action A).act (f γ) 1) = 1)
    (c : Cutoff ((action A).comap f))
    (hΛ : Λ ≤ Subgroup.closure (range f ∪ {z | ∃ r hr, z = scalarUnit r hr}))
    {S : Set Aˣ} (hS : ∀ g : Aˣ, ∃ b ∈ Λ, ∃ s ∈ S, g = b * s) {H : Aˣ → ℝ}
    (hH : ∀ g ∈ S, 1 ≤ H g) (hHN : ∀ g ∈ S, H (N.unit g) = H g)
    (hH' : ∀ g ∈ S, ‖(((N.unit g)⁻¹ : Aˣ) : A)‖ ≤ H g) (T : Finset Γ)
    (hT : ∀ g ∈ S, ∀ᶠ y in 𝓝 ((action A).act (N.unit g) 1), ∀ γ ∉ T,
      c.χ ((action A).act (f γ⁻¹) y) = 0)
    (hχ : ∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ S, ‖iteratedFDeriv ℝ j (fun y =>
      c.χ ((action A).act (f γ⁻¹) ((action A).act (N.unit g) y))) 1‖ ≤ C * H g ^ j)
    {q p : ℕ} (hp : ∀ g ∈ S, ∀ j, ‖((N.unit g : Aˣ) : A)‖ ^ (2 * (q + 1 + j)) ≤ H g ^ (p + j))
    {B : Aˣ ⧸ Λ → ℝ} (hB : MemLp B 2 ν)
    (hBH : ∀ s ∈ S, H s ^ (p + (3 * q + 2) + 1) ≤ B ((s⁻¹ : Aˣ) : Aˣ ⧸ Λ))
    {η : smoothForms E (cone A) (q + 1)}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (E →L[ℝ] E)) (q + 1)).invariants)
    (hη₁ : ∀ w, η.1 1 (Fin.cons 1 w) = 0) {ζ : smoothForms E (cone A) q}
    (hζ : ζ ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) q).invariants)
    (hηζ : η = d ζ) : η = 0 := by
  obtain ⟨ξ, hξ, hηξ, hg⟩ := exists_primitive_growth hA hcone c (N.unit '' S) (H := H)
    (by rintro _ ⟨g, hg, rfl⟩; rw [hHN g hg]; exact hH g hg)
    (by rintro _ ⟨g, hg, rfl⟩; rw [hHN g hg]; exact hH' g hg) T
    (by rintro _ ⟨g, hg, rfl⟩; exact hT g hg)
    (fun γ hγ j => have ⟨C, hC, h⟩ := hχ γ hγ j; ⟨C, hC, by
      rintro _ ⟨g, hg, rfl⟩
      rw [hHN g hg]
      exact h g hg⟩) q
    (by rintro _ ⟨g, hg, rfl⟩ j; rw [hHN g hg]; exact hp g hg j) hη hζ hηζ
  have hgr : Growth _ (fun g : S => (action A).mapsTo g) 1 (fun g : S => H g) (p + (3 * q + 2))
      (N.pullNormalise ξ) := growth_pullNormalise N (fun g => hH g g.2) fun j =>
    have ⟨C, hC, h⟩ := hg j
    ⟨C, hC, fun g => by
      have h₁ := h _ (mem_image_of_mem N.unit g.2)
      rwa [hHN g g.2] at h₁⟩
  have hinv : ∀ b ∈ Λ, ∀ (g : Aˣ) v,
      translate (N.pullNormalise ξ).1 v (b * g) = translate (N.pullNormalise ξ).1 v g := by
    have hpi (b : Aˣ) (hb : pullAct b (N.pullNormalise ξ) = N.pullNormalise ξ) (g : Aˣ) (v) :
        translate (N.pullNormalise ξ).1 v (b * g) = translate (N.pullNormalise ξ).1 v g := by
      rw [← translate_pullUnit, pullUnit, hb]
    intro b hb
    replace hb := hΛ hb
    induction hb using Subgroup.closure_induction with
    | mem b hbZ =>
      rcases hbZ with ⟨γ, rfl⟩ | ⟨r, hr, rfl⟩
      · refine hpi _ ?_
        have h₂ : N.unit (f γ) = f γ := by
          refine mul_eq_right.2 (Units.ext ?_)
          change algebraMap ℝ A √_ = 1
          rw [hN, inv_one, Real.sqrt_one, map_one]
        rw [N.pull_normalise_act, h₂]
        refine congrArg _ (ext fun a ha => ?_)
        have h₁ := ((action A).comap f).formsρ_apply (1 : Γ →* (E →L[ℝ] E)) γ⁻¹ ξ ha
        rw [show ((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) q γ⁻¹ ξ = ξ from hξ γ⁻¹] at h₁
        refine (pull_apply _ _ _ ha).trans (Eq.trans ?_ h₁.symm)
        simp only [inv_inv]
        rfl
      · exact hpi _ (N.pull_normalise_scalar hr ξ)
    | one => exact fun g v => by rw [Units.val_one, one_mul]
    | mul b b' hb₁ hb₂ h₁ h₂ =>
      intro g v
      rw [Units.val_mul, mul_assoc, ← Units.val_mul b' g, h₁, Units.val_mul, h₂]
    | inv b hb₁ h₁ =>
      intro g v
      have h₂ := h₁ (b⁻¹ * g) v
      rw [← Units.val_mul, mul_inv_cancel_left, Units.val_mul] at h₂
      exact h₂.symm
  have hd : d (N.pullNormalise ξ) = η := by
    refine (d_pull _ _ _).trans ?_
    rw [← hηξ]
    exact N.pullNormalise_eq hη hη₁
  have hsq := isSquareIntegrable_of_growth hS (fun g => hH g g.2) hB (fun s => hBH s s.2) hinv hgr
  rw [← hd]
  exact hsq.d_eq_zero hν (hd ▸ hη)

end MathlibExt.SquareIntegrableForms
