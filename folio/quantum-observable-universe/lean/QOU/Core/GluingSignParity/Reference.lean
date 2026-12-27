import QOU.Core.GluingSignParity

/-!
# The parity of the signs for a solution of the gluing equations

Integers `p`, `q` have the parity of a system of signs `T` if `p i` and `q i` are the numbers of `T` at the first two pairs of edges, modulo two. Then
the numbers from each other system of signs, together with `p` and `q`, add up to a number that depends on `T` only.

**Why.** This is `QOU.Core.GluingSignParity.total`: there the systems `S` and `T` are paired by the area form of their numbers at the edges, and
the numbers of `T` are `p` and `q`.
-/

set_option autoImplicit false

namespace QOU.Core.GluingSignParity

open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags MathlibExt.PermFourWeight Finset

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed}

/-- **The number of a system of signs.** -/
def Signs.number (T : Signs h) : ZMod 2 := ∑ i, (T.s i 1 2 + T.s i 0 3) + ∑ p ∈ faceRep G, ∑ a ∈ univ.erase p.2, T.χ p.1 p.2 a

/-- **The parity for a solution with the parity of `T`.** -/
theorem Signs.sum_eq_number (T : Signs h) (S : Signs h) (U : Directions h) {p q : Fin n → ℤ} (hp : ∀ i, (p i : ZMod 2) = numA (T.s i))
    (hq : ∀ i, (q i : ZMod 2) = numB (T.s i)) :
    ∑ i, (numB (S.s i) * p i + numA (S.s i) * q i) + S.number = T.number := by
  have := total h S T U
  simp only [sum_add_distrib] at this
  unfold Signs.number
  simp only [hp, hq, sum_add_distrib]
  rw [← sub_eq_zero, CharTwo.sub_eq_add, ← this]
  ring

end QOU.Core.GluingSignParity
