import QOU.Transcendental.MassTheory.BridgeAP2Regular.NbodyFormResidueUnique
import QOU.Transcendental.MassTheory.BridgeAStokesNBody

/-!
# `BridgeAP2Regular`, step 4 of 5: `kz_of_regular_singular`

Split from `QOU.Transcendental.MassTheory.BridgeAP2Regular` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kz_of_regular_singular
-/

namespace QOU.Mass.BridgeAP2
open QOU.Mass.BridgeAStokes _root_.KZHolonomy
section Vector
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **P2 (from regularity) + P3 ⇒ KZ.** If every scalar component of `Ω` is in an
Arnold-span class (the cited regularity input) and the off-diagonal residues are
`α + β·ρ(s_ab)` (P3), then `Ω` is the KZ form with `κ = β/2`, `c = −α/β` on `Conf_n`. -/
theorem kz_of_regular_singular [FiniteDimensional ℂ A] (ρ : Equiv.Perm (Fin n) →* A)
    {α β : ℂ} (hβ : β ≠ 0) {L : Set ((Fin n → ℂ) → (Fin n → ℂ) → ℂ)} (hL : ArnoldSpan L)
    (Ω : (Fin n → ℂ) → (Fin n → ℂ) → A)
    (hΩ : ∀ φ : Module.Dual ℂ A, (fun z u => φ (Ω z u)) ∈ L)
    (hP3 : ∀ M : Fin n → Fin n → A,
      (∀ z, Function.Injective z → ∀ u, Ω z u = nbodyForm M z u) →
        ∀ a b, a ≠ b → M a b = pairResid ρ α β a b) :
    ∀ z, Function.Injective z → ∀ u, Ω z u = kzForm ρ (β / 2) (-α / β) z u := by
  obtain ⟨M, hM⟩ := nbody_of_components hL Ω hΩ
  intro z hz u
  rw [hM z hz u, nbodyForm_congr_offDiag (hP3 M hM) z u, nbodyForm_eq_kzForm ρ hβ]
end Vector
end QOU.Mass.BridgeAP2
