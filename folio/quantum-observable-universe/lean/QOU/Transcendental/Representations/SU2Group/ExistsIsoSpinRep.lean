import QOU.Transcendental.Representations.SU2Group

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

`exists_iso_spinRep`

Part of `QOU.Transcendental.Representations.SU2Group`.

Archimedean step: T3 `exists_iso_spinRep`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- **The irreducible representations of `SU(2)`.** Every finite-dimensional irreducible continuous
complex representation of `SU(2)` is isomorphic to `V_{n/2}` for exactly one `n`. -/
theorem exists_iso_spinRep {W : Type*} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    [Nontrivial W] (π : Representation ℂ SU₂ W)
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun u => φ (π u w))
    (hirr : ∀ p : Submodule ℂ W, (∀ u, ∀ w ∈ p, π u w ∈ p) → p = ⊥ ∨ p = ⊤) :
    ∃! n, ∃ T : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W, ∀ u v, T (spinRep n u v) = π u (T v) :=
  isSU2.exists_iso_repV π hπ hirr

end QOU.SU2
