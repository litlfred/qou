import QOU.Transcendental.MathlibExt.FormsFromFunctions.EqOfTranslateEq

/-!
# Smooth forms on the cone of Hermitian squares from equivariant functions on the group of units, step 3 of 5: `exists_contDiffOn_squares`

The overview is in `QOU.Transcendental.MathlibExt.FormsFromFunctions`.

Archimedean step: T3 `HermitianSquares.exists_contDiffOn_squares`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms ManifoldForms
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [CompleteSpace A]

/-- **Descent of smooth functions**: a smooth function on the units that is invariant under right
translation by unitary elements is a smooth function of `g g*`. -/
theorem exists_contDiffOn_squares {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] {Ψ : A → X}
    (hΨ : ContDiffOn ℝ ∞ Ψ {x | IsUnit x})
    (hinv : ∀ g k : Aˣ, (k : A) * star (k : A) = 1 → Ψ (g * k) = Ψ g) :
    ∃ φ : Herm A → X, ContDiffOn ℝ ∞ φ (cone A) ∧
      ∀ g : Aˣ, φ (sandwich (g : A) (star (g : A)) 1) = Ψ g := by
  let s (g : Aˣ) : Herm A := sandwich (g : A) (star (g : A)) 1
  have hs : (fun g : Aˣ => Ψ g).FactorsThrough s := fun g h hgh => by
    have h₁ : (g : A) * star (g : A) = h * star (h : A) := by
      rw [← sandwich_one, ← sandwich_one]
      exact congrArg Subtype.val hgh
    have h₂ := hinv g (g⁻¹ * h) (by
      rw [Units.val_mul, star_mul, mul_assoc, ← mul_assoc (h : A), ← h₁, mul_assoc (g : A),
        ← star_mul, g.inv_mul, star_one, mul_one, g.inv_mul])
    rw [← Units.val_mul, mul_inv_cancel_left] at h₂
    exact h₂.symm
  let φ : Herm A → X := Function.extend s (fun g => Ψ g) 0
  have hφ (g : Aˣ) : φ (s g) = Ψ g := hs.extend_apply _ g
  refine ⟨φ, fun x₀ hx₀ => ?_, hφ⟩
  obtain ⟨g, rfl⟩ := action_transitive x₀ hx₀
  obtain ⟨r, V, hV, h1, hr, hr'⟩ := exists_sqrt (A := A)
  let q : Herm A →L[ℝ] Herm A := sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A))
  have hq : q (s g) ∈ V := by
    change sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (sandwich (g : A) (star (g : A)) 1) ∈ V
    rw [sandwich_inv_sandwich]
    exact h1
  have hW : IsOpen (q ⁻¹' V) := hV.preimage q.continuous
  have h₁ : ContDiffOn ℝ ∞ (fun x => Ψ (g * r (q x))) (q ⁻¹' V) :=
    hΨ.comp (contDiffOn_const.mul ((selfAdjoint.submodule ℝ A).subtypeL.contDiff.comp_contDiffOn
      (hr.comp q.contDiff.contDiffOn fun _ hx => hx))) fun x hx => g.isUnit.mul (hr' _ hx).2
  refine ((h₁.contDiffAt (hW.mem_nhds hq)).congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [hW.mem_nhds hq] with x hx
  obtain ⟨u, hu⟩ := (hr' _ hx).2
  have h₂ : s (g * u) = x := by
    have h₃ : sandwich (u : A) (star (u : A)) 1 = q x := by
      refine Subtype.ext ((sandwich_one (u : A)).trans ?_)
      rw [hu, show star (r (q x) : A) = r (q x) from (r (q x)).2, ← coe_sq, (hr' _ hx).1]
    change sandwich ((g : A) * u) (star ((g : A) * u)) 1 = x
    rw [sandwich_mul, h₃]
    have h₄ := sandwich_inv_sandwich g⁻¹ x
    rwa [inv_inv] at h₄
  rw [← hu, ← Units.val_mul, ← hφ, h₂]

end MathlibExt.HermitianSquares
