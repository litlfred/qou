import QOU.StandardModel.RhoMassUndetermined

/-!
# The chiral sum rules leave the mass of the rho free: every item in one theorem

`rho_mass_every_item` states together the four items of the page and the first-moment condition
before them, for `ChiralRelations`, the five relations of the page.
-/

namespace QOU.StandardModel.RhoMassUndetermined

/-- **The chiral sum rules leave the mass of the rho free.** -/
theorem rho_mass_every_item :
    (∀ {R : Type*} [CommRing R],
      (∀ f V A M N G : R, ChiralRelations f V A M N G ↔
        V = A + f ∧ M * V = N * A ∧ N = 2 * M ∧ G * V = M ∧ M = 2 * G * f) ∧
      (∀ f G : R, ChiralRelations f (2 * f) f (2 * G * f) (4 * G * f) G) ∧
      (∀ f V S p : R, V = 2 * f → 2 * p * V = 4 * S → 4 * (S - p * f) = 0) ∧
      ∀ f V A M N G S p Y : R, ChiralRelations f V A M N G → A = f → S = p * f →
        6 * p * V * M ^ 2 - 4 * S ^ 3 = -28 * Y → 6 * p * A * N ^ 2 - 4 * S ^ 3 = 44 * Y →
          48 * S * (25 * M ^ 2 - 6 * S ^ 2) = 0 ∧ (N = S → 12 * S ^ 3 = 0)) ∧
    (∀ {R : Type*} [CommRing R] [PartialOrder R] [IsStrictOrderedRing R],
      ¬ ∃ φ : R → R, ∀ f V A M N G : R, 0 < f → 0 < G → ChiralRelations f V A M N G → M = φ f) :=
  ⟨⟨fun _ _ _ _ _ _ => ⟨fun h => ⟨h.wsr1, h.wsr2, h.split, h.vmd, h.ksrf⟩,
        fun h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩⟩, ChiralRelations.family,
      fun _ _ _ _ hV h1 => onset_eq_of_first_moment hV h1,
      fun _ _ _ _ _ _ _ _ _ h hA hS hV hA3 => ⟨duality_fixes_rho_mass h hA hS hV hA3,
        scale_lock_incompatible_with_duality h hA hS hV hA3⟩⟩,
    rho_mass_not_function_of_decay_constant⟩

end QOU.StandardModel.RhoMassUndetermined
