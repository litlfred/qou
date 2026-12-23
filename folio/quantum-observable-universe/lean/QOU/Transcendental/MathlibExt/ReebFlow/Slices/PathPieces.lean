import QOU.Transcendental.MathlibExt.ReebFlow.Slices.ExistsPerturbation

/-!
# Slices, step 2 of 5: `Path.pieces`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Slices.ExistsPerturbation`.

Archimedean step: T3 Path.pieces
-/

set_option autoImplicit false

open Set Complex Topology

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.TimeSlots MathlibExt.ReebSphere

variable (n : ℕ) (h : ℕ → ℝ × ℝ → ℝ)

variable {n h}

/-- The pieces of a path. -/
theorem Path.pieces {M : ℝ} {L : List (ℝ × ℝ → ℝ)} {p q : ℝ × ℝ} (H : Path M L p q) (hp : ‖p‖ ≤ M) :
    ∃ (P : ℕ → ℝ × ℝ) (γ : ℕ → ℝ → ℝ × ℝ), P 0 = p ∧ P L.length = q ∧ (∀ j, ‖P j‖ ≤ M) ∧
      ∀ j < L.length, γ j 0 = P j ∧ γ j 1 = P (j + 1) ∧
        ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (γ j) (field (L.getD j 0) (γ j t)) t ∧ ‖γ j t‖ ≤ M := by
  induction L generalizing p with
  | nil => exact ⟨fun _ => p, fun _ _ => p, rfl, H, fun _ => hp, fun j hj => absurd hj (by simp)⟩
  | cons a L ih =>
    obtain ⟨s, ⟨c, h0, h1, h2⟩, h3⟩ := H
    obtain ⟨P, γ, k0, k1, k2, k3⟩ := ih h3 (h1 ▸ (h2 1 (by simp)).2)
    refine ⟨fun j => Nat.casesOn (motive := fun _ => ℝ × ℝ) j p P,
      fun j => Nat.casesOn (motive := fun _ => ℝ → ℝ × ℝ) j c γ, rfl, k1, fun j => ?_, fun j hj => ?_⟩
    · cases j with
      | zero => exact hp
      | succ j => exact k2 j
    · cases j with
      | zero => exact ⟨h0, h1.trans k0.symm, fun t ht => by simpa using h2 t ht⟩
      | succ j => simpa using k3 j (by simpa using hj)

end MathlibExt.SliceFlow

end
