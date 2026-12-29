import QOU.Transcendental.MathlibExt.SingularModuli.Theta.SqrtPow

/-!
# Theta nullvalues: `isSer_serX`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_serX`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

/-- The series `∑ z ^ (n + 1)²`. -/
def serX (z : ℂ) : ℂ := ∑' n : ℕ, z ^ ((n + 1) ^ 2)
/-- The series `∑ z ^ (n (n + 1))`. -/
def serU (z : ℂ) : ℂ := ∑' n : ℕ, z ^ (n * (n + 1))
/-- The nullvalue `θ₃` as a series in the nome. -/
def ser3 (z : ℂ) : ℂ := 1 + 2 * serX z

variable {A : Subring ℂ}

theorem isSer_serX : IsSer A serX := isSer_sparse fun a b h => by
  have h' : (a + 1) ^ 2 = (b + 1) ^ 2 := h
  have := Nat.pow_left_injective two_ne_zero h'
  omega

end

end MathlibExt.SingularModuli
