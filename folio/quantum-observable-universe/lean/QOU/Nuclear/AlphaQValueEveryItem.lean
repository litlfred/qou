import QOU.Nuclear.AlphaQInheritance

/-! # The alpha decay energy does not see the isospin: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.AlphaQInheritance

/-- **The decay energy of an alpha step does not see `N - Z`, every item.** Let
`Q(Z, N) = B(Z - 2, N - 2) + Bα - B(Z, N)`. (a) If `B(Z, N) = c (Z + N) + g(N - Z)`, then
`Q(Z, N) = Bα - 4 c` everywhere. (b) Adding `g(N - Z)` to any `B` does not change `Q`. -/
theorem alpha_q_value_every_item {R : Type*} [CommRing R] (Bα : R) (g : ℤ → R) (Z N : ℤ) :
    (∀ c : R, Q (fun z n => c * ((z + n : ℤ) : R) + g (n - z)) Bα Z N = Bα - 4 * c) ∧
    ∀ B : ℤ → ℤ → R, Q (fun z n => B z n + g (n - z)) Bα Z N = Q B Bα Z N := by
  refine ⟨fun c => by rw [Q_eq, alphaSlope_affine_isospin], fun B => ?_⟩
  simp only [Q, show N - 2 - (Z - 2) = N - Z by ring]
  ring

end QOU.Nuclear.AlphaQInheritance
