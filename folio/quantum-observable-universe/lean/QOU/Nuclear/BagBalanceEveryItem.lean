import QOU.Nuclear.BagRadiusUndetermined

/-!
# The balance of a bag leaves its radius free: every item in one theorem

`bag_balance_every_item` states together the five items of the page.
-/

namespace QOU.Nuclear.BagRadiusUndetermined

/-- **The balance of a bag leaves its radius free.** -/
theorem bag_balance_every_item :
    (∀ {R : Type*} [CommRing R] (M r x Z v : R), M * r = 3 * x - Z + v * r ^ 4 →
      3 * x - Z = 3 * (v * r ^ 4) → 3 * (M * r) = 4 * (3 * x - Z)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R],
      (∀ M r x Z v : R, M * r = 3 * x - Z + v * r ^ 4 → 3 * x - Z = 3 * (v * r ^ 4) →
        (Z = 0 → ∀ g ≤ 1, (1 < x → M * r ≠ 4 * g) ∧
          ∀ ρ, 1 < ρ * x → M * (ρ * r) ≠ 4 * g) ∧
        (∀ g, M * r = 4 * g ↔ Z = 3 * x - 3 * g) ∧
        (0 < M → ∀ m, 4 * (m * r) ≤ 3 ↔ 16 * (m * (3 * x - Z)) ≤ 9 * M)) ∧
      ¬ ∃ φ : R → R → R, ∀ M r x Z v : R, 0 < r → 0 < v → 0 ≤ Z →
        M * r = 3 * x - Z + v * r ^ 4 → 3 * x - Z = 3 * (v * r ^ 4) → r = φ M x) := by
  refine ⟨fun M r x Z v h1 h2 => BagBalance.mass_mul_radius ⟨h1, h2⟩, fun {R} _ _ _ =>
    ⟨fun M r x Z v h1 h2 => ⟨?_, fun g => BagBalance.offset_of_radius ⟨h1, h2⟩ g,
      fun hM m => BagBalance.packing_iff ⟨h1, h2⟩ hM⟩, ?_⟩⟩
  · rintro rfl g hg
    exact ⟨fun hx => BagBalance.bare_radius_ne ⟨h1, h2⟩ hx hg,
      fun ρ hρ => BagBalance.bare_rms_ne ⟨h1, h2⟩ rfl hρ hg⟩
  · rintro ⟨φ, h⟩
    exact bag_radius_not_function ⟨φ, fun M r x Z v hr hv hZ hb =>
      h M r x Z v hr hv hZ hb.energy hb.stationary⟩

end QOU.Nuclear.BagRadiusUndetermined
