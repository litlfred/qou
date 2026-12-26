import MathlibExt.TapeBlocks
import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnectedOfAreaEq

/-!
# A reversible local machine as a map between rectangles

A configuration `(c, T)` of a machine with finitely many control symbols and tape symbols is placed at the
point `pt (c, T)` of the plane: the first coordinate is `3 c` plus the number whose digits are the right half
of the tape, the second is the number whose digits are the left half. Each rule becomes an affine map from
one rectangle to another of the same area; the rectangles of the rules are disjoint, and so are their images
when the machine is `Separated`. `connected_of_area_eq` then gives finitely many Hamiltonian flows whose
composition is one step of the machine (`exists_flows`).

Step 1 of 8 of `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks`: one archimedean step per module.

Archimedean step: T3 hasSum_geom
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

section digits

variable {A : Type*} (d : A → ℕ) (m : ℕ)

/-- The number `0.(2 d(u 0))(2 d(u 1))…` in base `2 m`. -/
def code (u : ℕ → A) : ℝ := ∑' i, 2 * (d (u i) : ℝ) / (2 * m : ℝ) ^ (i + 1)

variable {d m} (hd : ∀ a, d a < m)

include hd

omit hd in
theorem hasSum_geom (hm : (1 : ℝ) ≤ m) :
    HasSum (fun i : ℕ => (2 * m - 1 : ℝ) / (2 * m : ℝ) ^ (i + 1)) 1 := by
  have h0 : (0 : ℝ) < 2 * m := by linarith
  have h := (hasSum_geometric_of_lt_one (r := (2 * m : ℝ)⁻¹) (by positivity)
    (inv_lt_one_of_one_lt₀ (by linarith))).mul_left ((2 * m - 1 : ℝ) / (2 * m))
  convert h using 1
  · funext i; rw [inv_pow, pow_succ]; field_simp
  · have : (2 * m - 1 : ℝ) ≠ 0 := by linarith
    field_simp

end digits

end MathlibExt.TapeBlocks

end
