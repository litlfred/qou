import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenFundOfMemFin
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenFundOfSmul

/-!
# Residues in the ratio 2 give transports with couplings in the ratio 1/2

`genFundOf_double`: let `S` be a subalgebra of `A × B`, for finite-dimensional algebras `A` and `B`,
that contains the pairs `(Ω_ab, 2 Ω'_ab)` for `a ≠ b`. Then it contains the pairs of half-turn
transports for `Ω` with coupling `κ/2` and for `Ω'` with coupling `κ`.

Archimedean step: T3 `genFundOf_double`
-/

set_option autoImplicit false

namespace KZHolonomy

theorem genFundOf_double {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A]
    [CompleteSpace A] [FiniteDimensional ℂ A] [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]
    [FiniteDimensional ℂ B] (S : Subalgebra ℂ (A × B)) {Ω : Fin (m + 1) → Fin (m + 1) → A}
    {Ω' : Fin (m + 1) → Fin (m + 1) → B} (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω')
    (h : ∀ a b, a ≠ b → (Ω a b, (2 : ℂ) • Ω' a b) ∈ S) (κ : ℂ) (j : Fin m) :
    (genFundOf hΩ (κ / 2) j 1, genFundOf hΩ' κ j 1) ∈ S := by
  have h4 : General.FourT fun a b => (2 : ℂ) • Ω' a b :=
    ⟨fun a b => congrArg _ (hΩ'.symm a b), fun a b c d h1 h2 h3 h5 =>
      ((hΩ'.disj a b c d h1 h2 h3 h5).smul_left _).smul_right _, fun a b c h1 h2 h3 => by
        have := ((hΩ'.tri a b c h1 h2 h3).smul_left (2 : ℂ)).smul_right (2 : ℂ)
        rwa [smul_add] at this⟩
  have h1 := genFundOf_smul (c := 2) (fun _ _ _ => rfl) hΩ' h4 (κ / 2) j
  rw [mul_div_cancel₀ κ two_ne_zero] at h1
  rw [← h1]
  exact genFundOf_mem_fin S hΩ h4 h (κ / 2) j

end KZHolonomy
