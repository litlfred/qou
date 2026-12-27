import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle

/-!
# `Bd.add`

Archimedean step: T1 Bd.add
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

/-- Bounded on `K` outside the axis. -/
def Bd (K : Set (Fin 3 → ℝ)) (f : (Fin 3 → ℝ) → E) : Prop := ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ K, axisSq y ≠ 0 → ‖f y‖ ≤ C

/-- At most a multiple of `1/ρ` on `K` outside the axis. -/
def Po (K : Set (Fin 3 → ℝ)) (f : (Fin 3 → ℝ) → E) : Prop := ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ K, axisSq y ≠ 0 → ‖f y‖ ≤ C * (√(axisSq y))⁻¹

theorem Bd.add (hf : Bd K f) (hg : Bd K g) : Bd K fun y => f y + g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C + C', add_nonneg h0 h0', fun y hy h1 => (norm_add_le _ _).trans (add_le_add (h y hy h1) (h' y hy h1))⟩

end QOU.HyperbolicVolume.Neumann
