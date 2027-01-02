import MathlibExt.Electrical.ElectricalBraidFamily

/-!
# Ohm's law and the local Yang–Baxter equation: both items in one theorem

An edge of resistance `r` carries potentials `u, u'` and currents `i, i'` at its two ends. With the
incoming pair `(x, y) = (u, i - u)` and the outgoing pair `(x', y') = (i' - u', u')` the sum
`x + y = i` is the current. Conservation `i = i'` and Ohm's law `u - u' = r i` say exactly that
`(x', y') = φ(r)(x, y)`.
-/

namespace MathlibExt.Electrical.BraidFamily

variable {R : Type*} [CommRing R]

/-- **Every item of the statement on Ohm's law.** The local Yang–Baxter equation holds when `x₂'` is a
unit, and `φ(r)` is Ohm's law with current conservation on one edge. -/
theorem ohm_every_item :
    (∀ (x1 x2 x3 : R) (S : Rˣ), (S : R) = x1 + x3 - x1 * x2 * x3 → ∀ v : R × R × R,
      phi12 x1 (phi13 x2 (phi23 x3 v))
        = phi23 (x3 * x2 * ↑S⁻¹) (phi13 (S : R) (phi12 (x1 * x2 * ↑S⁻¹) v))) ∧
    (∀ r x y z : R, phi12 r (x, y, z) = (r * x + (1 + r) * y, (1 - r) * x - r * y, z) ∧
      phi13 r (x, z, y) = (r * x + (1 + r) * y, z, (1 - r) * x - r * y) ∧
      phi23 r (z, x, y) = (z, r * x + (1 + r) * y, (1 - r) * x - r * y)) ∧
    ∀ r u i u' i' z : R, (i' = i ∧ u - u' = r * i) ↔
      phi12 r (u, i - u, z) = (i' - u', u', z) := by
  refine ⟨fun x1 x2 x3 S hS v => ?_, fun r x y z => ⟨rfl, rfl, rfl⟩, fun r u i u' i' z => ?_⟩
  · rw [hS]
    exact ohm_local_yang_baxter x1 x2 x3 _ (by rw [← hS, Units.mul_inv]) v
  · simp only [phi12, Prod.mk.injEq, and_true]
    constructor
    · rintro ⟨rfl, h⟩
      exact ⟨by linear_combination -h, by linear_combination h⟩
    · rintro ⟨h1, h2⟩
      exact ⟨by linear_combination -h1 - h2, by linear_combination h2⟩

end MathlibExt.Electrical.BraidFamily
