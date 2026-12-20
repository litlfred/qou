import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.KzHasDerivAt
import Mathlib.Analysis.ODE.Gronwall

/-!
# `AssociatorKZ`, step 1 of 13: `isKZSol_G₀`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `isKZSol_G₀`
-/

set_option autoImplicit false



namespace QOU.KZ.AssociatorKZ

open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- The KZ connection coefficient `Ω(t) = t⁻¹ A + (t − 1)⁻¹ B`. -/
noncomputable def kzΩ (A B : R) (t : ℝ) : R := t⁻¹ • A + (t - 1)⁻¹ • B

/-- `G` solves the three-point KZ equation `G' = Ω G` on `(0, 1)`. -/
def IsKZSol (A B : R) (G : ℝ → R) : Prop :=
  ∀ t ∈ Ioo (0 : ℝ) 1, HasDerivAt G (kzΩ A B t * G t) t

/-- The solution normalised at `0`: `G₀(t) = H₀(t) t^A`. -/
noncomputable def G₀ (A : R) (H₀ : ℕ → R) (t : ℝ) : R := series H₀ t * tpow A t

/-- The solution normalised at `1`: `G₁(t) = H₁(1 − t) (1 − t)^B`. -/
noncomputable def G₁ (B : R) (H₁ : ℕ → R) (t : ℝ) : R := series H₁ (1 - t) * tpow B (1 - t)

theorem isKZSol_G₀ (A B : R) (H₀ : ℕ → R) (h0 : H₀ 0 = 1)
    (hH : IsFormalGauge (kzM0 A B) H₀) : IsKZSol A B (G₀ A H₀) :=
  fun _ ht => kz_hasDerivAt A B H₀ h0 hH ht.1 ht.2

end QOU.KZ.AssociatorKZ
