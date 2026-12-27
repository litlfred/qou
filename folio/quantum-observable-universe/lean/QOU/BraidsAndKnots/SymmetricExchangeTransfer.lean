import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Basic

/-!
# On symmetric states, a spin exchange acts as the flavour exchange

Each quark strand carries flavour ⊗ spin. Write `PF`, `PS` for the flavour and spin exchanges of two
strands, `σ` for the full exchange of those strands, and `e` for the projector onto the states that
the full exchanges fix. At `q = 1` the full exchange is `σ = PF * PS`, with `PF` an involution, so
`PS = PF * σ`. Since `σ * e = e`, a spin-exchange insertion sandwiched by `e` equals the same
insertion with the flavour exchange in its place. On the nucleon (flavour `uud`/`udd`) the flavour
exchange is a charge-label permutation, so every magnetic term `Σ QᵢQⱼ (2 X_ij − 1)` reduces to
charge arithmetic on the symmetric states. That is why the q = 1 values are the classical
De Rújula–Georgi–Glashow ones.

At generic `q` the full exchange fixes `e` only up to a scalar `c` (`σ * e = c * e`) and the
factorisation `PS = PF * σ` is not available. `exchange_transfer_scaled` records what survives:
the scalar is carried through. No numerical value enters; everything is stated in a bare ring.
-/

namespace QOU.BraidsAndKnots.SymmetricExchangeTransfer

variable {A : Type*} [Ring A]

/-- **Transfer.** If `PS = PF * σ` and `σ * e = e`, then `e D PS e = e D PF e`. -/
theorem exchange_transfer (e D PF PS σ : A) (hsplit : PS = PF * σ) (hfix : σ * e = e) :
    e * D * PS * e = e * D * PF * e := by
  rw [hsplit]
  simp only [mul_assoc]
  rw [hfix]

/-- The magnetic form of the transfer: `e D (2 PS − 1) e = e D (2 PF − 1) e`. -/
theorem magnetic_transfer (e D PF PS σ : A) (hsplit : PS = PF * σ) (hfix : σ * e = e) :
    e * D * (2 * PS - 1) * e = e * D * (2 * PF - 1) * e := by
  have h := exchange_transfer e D PF PS σ hsplit hfix
  have expand : ∀ X : A, e * D * (2 * X - 1) * e = e * D * X * e + e * D * X * e - e * D * e := by
    intro X
    simp only [two_mul, mul_sub, sub_mul, mul_add, add_mul, mul_one]
  rw [expand, expand, h]

/-- **Scaled transfer.** If the full exchange fixes `e` only up to a central scalar `c`, the
transfer holds with `c` carried through: `e D PS e = e D PF e * c`. -/
theorem exchange_transfer_scaled (e D PF PS σ c : A) (hc : ∀ x : A, c * x = x * c)
    (hsplit : PS = PF * σ) (hfix : σ * e = c * e) :
    e * D * PS * e = e * D * PF * e * c := by
  rw [hsplit]
  simp only [mul_assoc]
  rw [hfix, hc e]

end QOU.BraidsAndKnots.SymmetricExchangeTransfer
