import BraidKnotOctonion.ColourRelabel

/-!
# Exchanging two colours and the quantum singlet: every item in one theorem

`relabel_singlet_every_item`: the exchange of the colours `0` and `1` maps the quantum singlet `ε_q` to a
multiple of itself exactly when `q² = 1`, and the multiple is then `-q⁻¹`.
-/

set_option autoImplicit false

namespace QOU.Braiding.ColourRelabel

open QOU.Braiding.JimboGl3Singlet

variable {K : Type*} [CommRing K]

/-- **Every item of the proposition on relabelled colours**, over a commutative ring in which `q` is a
unit: `s · ε_q` is a scalar multiple of `ε_q` exactly when `q² = 1`; every such scalar is `-q⁻¹`; and at
`q² = 1` the multiple `-q⁻¹` does occur. -/
theorem relabel_singlet_every_item (q : K) (hq : IsUnit q) :
    eps q 0 1 2 = 1 ∧
    ((∃ c : K, swapT (eps q) = fun a b d => c * eps q a b d) ↔ q ^ 2 = 1) ∧
    (∀ c : K, (swapT (eps q) = fun a b d => c * eps q a b d) → c = -Ring.inverse q) ∧
    (q ^ 2 = 1 → swapT (eps q) = fun a b d => -Ring.inverse q * eps q a b d) := by
  have e1 : eps q 0 1 2 = 1 := by simp [eps]
  refine ⟨e1, swap01_eps_proportional_iff q hq, fun c H => ?_, swap01_eps_of_sq_eq_one q⟩
  have h : eps q 1 0 2 = c * eps q 0 1 2 := by simpa [swapT, sw] using congrFun (congrFun (congrFun H 0) 1) 2
  rw [e1, mul_one] at h
  rw [← h]; simp [eps]

end QOU.Braiding.ColourRelabel
