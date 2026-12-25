import QOU.Core.KZLocalMonodromyAlgebra
import MathlibExt.KZHolonomy.EquivariantResidues
import MathlibExt.KZHolonomy.FlatnessGeneral

/-!
# The exchange symmetry of the KZ local monodromy, for any residues

`QOU.Core.KZLocalMonodromyAlgebra` for the permutation residues `ρ(s_ab) − c`, restated for any
residue family `Ω` that is symmetric (`Ω_ab = Ω_ba`) and permuted by a representation `P` of
`S_{m+2}` (`General.Equivariant P Ω`). Only those two properties of `ρ(s_ab) − c` are used.

* `P(s₀₁)` is an involution and conjugation by it permutes the residues (`conjOf`);
* `McGenOf Ω κ b` are the power-series coefficients of the KZ coefficient near `z₀ = z₁`, and
  they satisfy the **exchange symmetry** `Mₙ = (−1)ⁿ P Mₙ P` (`McGenOf_sym`).

The formal solution then has the same symmetry by `LocalMonodromy.formalSol_sym`, which is
already stated for any involution. No norm, no limit, no field.
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.LocalMonodromyOf

open KZHolonomy.LocalMonodromy (spec spec_ne_zero spec_ne_one neg_one_pow_mul_self)

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {m : ℕ}

/-- `P = P(s₀₁)`. -/
abbrev PmOf (P : Equiv.Perm (Fin (m + 2)) →* A) : A := P (Equiv.swap 0 1)

variable {P : Equiv.Perm (Fin (m + 2)) →* A} {Ω : Fin (m + 2) → Fin (m + 2) → A}

lemma PmOf_sq (P : Equiv.Perm (Fin (m + 2)) →* A) : PmOf P * PmOf P = 1 := by
  rw [PmOf, ← map_mul, Equiv.swap_mul_self, map_one]

lemma conjOf (hP : General.Equivariant P Ω) (a b : Fin (m + 2)) :
    PmOf P * Ω a b * PmOf P = Ω (Equiv.swap 0 1 a) (Equiv.swap 0 1 b) := by
  rw [PmOf, hP.comm, mul_assoc, ← PmOf, PmOf_sq, mul_one]

lemma conjOf01 (hΩ : ∀ a b, Ω a b = Ω b a) (hP : General.Equivariant P Ω) :
    PmOf P * Ω 0 1 * PmOf P = Ω 0 1 := by
  rw [conjOf hP, Equiv.swap_apply_left, Equiv.swap_apply_right, hΩ]

lemma conjOf0 (hP : General.Equivariant P Ω) (k : Fin m) :
    PmOf P * Ω 0 (spec k) * PmOf P = Ω 1 (spec k) := by
  rw [conjOf hP, Equiv.swap_apply_left,
    Equiv.swap_apply_of_ne_of_ne (spec_ne_zero k) (spec_ne_one k)]

lemma conjOf1 (hP : General.Equivariant P Ω) (k : Fin m) :
    PmOf P * Ω 1 (spec k) * PmOf P = Ω 0 (spec k) := by
  rw [conjOf hP, Equiv.swap_apply_right,
    Equiv.swap_apply_of_ne_of_ne (spec_ne_zero k) (spec_ne_one k)]

variable (Ω) in
/-- The power-series coefficients of
`M(u) = 2κ Ω₀₁ + 2κ Σ_k (u/(u+a_k) Ω₀ₖ + u/(u−a_k) Ω₁ₖ)`, with `b k = a_k⁻¹` a ring element. -/
def McGenOf (κ : K) (b : Fin m → K) : ℕ → A
  | 0 => (2 * κ) • Ω 0 1
  | n + 1 => ∑ k : Fin m, (2 * κ) •
      (((-1) ^ n * b k ^ (n + 1)) • Ω 0 (spec k) - (b k ^ (n + 1)) • Ω 1 (spec k))

/-- **Exchange symmetry of the coefficients**: `Mₙ = (−1)ⁿ P Mₙ P`. -/
lemma McGenOf_sym (hΩ : ∀ a b, Ω a b = Ω b a) (hP : General.Equivariant P Ω) (κ : K)
    (b : Fin m → K) (n : ℕ) :
    ((-1 : K) ^ n) • (PmOf P * McGenOf Ω κ b n * PmOf P) = McGenOf Ω κ b n := by
  rcases n with _ | n
  · simp only [McGenOf, pow_zero, one_smul, mul_smul_comm, smul_mul_assoc, conjOf01 hΩ hP]
  · simp only [McGenOf, Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm,
      smul_mul_assoc, mul_sub, sub_mul, conjOf0 hP, conjOf1 hP]
    refine Finset.sum_congr rfl fun k _ => ?_
    have h := neg_one_pow_mul_self (K := K) n
    rw [pow_succ]
    generalize (-1 : K) ^ n = σ at h ⊢
    simp only [smul_sub, smul_smul]
    match_scalars <;> first
      | ring1
      | linear_combination (-(2 * κ * b k ^ (n + 1))) * h

end KZHolonomy.LocalMonodromyOf
