import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.SubalgebraEqVal

/-!
# The KZ monodromy stays in any closed subalgebra containing the residues

If a closed subalgebra `S` contains every residue `Ω_ab` and every `P(π)`, then `θ_κ(b)` and
`θ_κ(b)⁻¹` lie in `S` for every braid `b` (`kzBraidRepOf_eq_val`). For `S` the algebra generated
by the `P_ab` and `K_ab`, which is finite-dimensional and hence closed, this is the statement that
the KZ monodromy of type B, C, D takes values in it.

Archimedean step: T2 kzBraidRepOf_mem
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open _root_.KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] {m : ℕ}
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}
  {S : Subalgebra ℂ A}

/-- **The monodromy and its inverse lie in `S`.** -/
theorem kzBraidRepOf_mem (hS : IsClosed (S : Set A)) (hΩS : ∀ a b, Ω a b ∈ S)
    (hPS : ∀ π, P π ∈ S) (hΩ : FourT Ω) (hP : Equivariant P Ω) (κ : ℂ) (b : BraidGroup m) :
    ((kzBraidRepOf hΩ κ hP b : Aˣ) : A) ∈ S ∧ (((kzBraidRepOf hΩ κ hP b)⁻¹ : Aˣ) : A) ∈ S := by
  refine ⟨?_, ?_⟩
  · rw [kzBraidRepOf_eq_val hS hΩS hPS hΩ hP κ b]; exact Subtype.property _
  · rw [← map_inv, kzBraidRepOf_eq_val hS hΩS hPS hΩ hP κ b⁻¹]; exact Subtype.property _

end KZHolonomy.LocalMonodromyOf
