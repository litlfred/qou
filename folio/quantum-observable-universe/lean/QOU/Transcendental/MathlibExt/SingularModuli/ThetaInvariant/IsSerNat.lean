import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsInvJInv

/-!
# The modular invariant in theta nullvalues: `isSer_nat`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_nat`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

/-- The polynomial `((1 + 2 x)⁸ - 1) / 2`. -/
def oct (x : ℂ) : ℂ := x * (8 + 56 * x + 224 * x ^ 2 + 560 * x ^ 3 + 896 * x ^ 4 + 896 * x ^ 5 +
  512 * x ^ 6 + 128 * x ^ 7)

/-- The series of `(θ₂⁸ + θ₃⁸ + θ₄⁸) / 2`. -/
def serW (z : ℂ) : ℂ := 1 + oct (serX z) + oct (serX (-z)) + 128 * z ^ 2 * serU z ^ 8
/-- The series of `(θ₂ θ₃ θ₄)⁸ / (256 p²)`. -/
def serD (z : ℂ) : ℂ := (serU z * ser3 z * ser3 (-z)) ^ 8
/-- The series of `p² j` in the nome `p`. -/
def serJ (z : ℂ) : ℂ := serW z ^ 3 * (serD z)⁻¹

variable {A : Subring ℂ}

theorem isSer_nat (n : ℕ) : IsSer A fun _ => (n : ℂ) := isSer_const (natCast_mem A n)

end

end MathlibExt.SingularModuli
