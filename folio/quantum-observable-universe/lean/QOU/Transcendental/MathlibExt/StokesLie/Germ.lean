import QOU.Transcendental.MathlibExt.StokesLie.Germ.SolvesExistsExtension

/-!
# Germs of solutions extend to the full preimage of the horizon

A solution on a sector `U` is carried by the equation to every point whose half spiral enters `U`.

-- Ref: [sauloy2004] https://arxiv.org/abs/math/0409393 (section 2.2)

Archimedean step: T2 isOpen_sat
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem isOpen_sat (q : ℂˣ) {U : Set ℂˣ} (hUo : IsOpen U) : IsOpen (sat q U) := by
  have : sat q U = ⋃ m : ℕ, back q m ⁻¹' U := by ext; simp [sat]
  rw [this]
  exact isOpen_iUnion fun m => hUo.preimage (continuous_back q m)

end MathlibExt.StokesLie
