import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
# A multiplication formula for factorials modulo `kl + 1`

In a commutative ring in which `kl + 1 = 0`,

  `l^{rl} · ∏_{m<l} (r + mk)! = (rl)! · ∏_{m<l} (mk)!`   for every `r`

(`pow_mul_prod_factorial`). It is the analogue modulo `p = kl + 1` of Gauss's multiplication
formula `Γ(lz) ∝ l^{lz} ∏_{m<l} Γ(z + m/l)`: in `ℤ/p`, `mk ≡ -m/l`, so `(r + mk)!` plays the part
of `Γ(r - m/l + 1)`. The step `r → r + 1` multiplies the left side by
`∏_{m<l} l(r + 1 + mk)`, and `l(r + 1 + mk) = l(r + 1) - m` because `lmk = -m`; the right side is
multiplied by `∏_{i<l} (rl + i + 1)`, the same factors in reverse order.

With `p` prime and `χ` a generator of the characters of `𝔽_p^×`, Stickelberger's congruence
`g(χ^{-i}) ≡ -π^i / i!` turns the Hasse–Davenport product relation for `ρ = χ^k` into this
identity at the level of leading terms; this is the factorial step of Jakubec's elementary proof
(Math. Slovaca 51 (2001), 175–178).
-/

namespace GaussFactorial

open Finset Nat

theorem pow_mul_prod_factorial {R : Type*} [CommRing R] (k l : ℕ)
    (h : ((k * l + 1 : ℕ) : R) = 0) (r : ℕ) :
    (l : R) ^ (r * l) * ∏ m ∈ range l, (((r + m * k) ! : ℕ) : R) =
      (((r * l) ! : ℕ) : R) * ∏ m ∈ range l, (((m * k) ! : ℕ) : R) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hstep : ∀ m ∈ range l, (l : R) * ((r + 1 + m * k : ℕ) : R) = ((r * l + (l - 1 - m) + 1 : ℕ) : R) := by
      intro m hm
      have hm' := mem_range.1 hm
      have h' : (l : R) * ((r + 1 + m * k : ℕ) : R) =
          ((r * l + (l - 1 - m) + 1 : ℕ) : R) + (m : R) * ((k * l + 1 : ℕ) : R) := by
        push_cast [Nat.sub_sub, Nat.cast_sub (show 1 + m ≤ l by omega)]
        ring
      rw [h', h, mul_zero, add_zero]
    have hfac : ∀ m, (((r + 1 + m * k) ! : ℕ) : R) = ((r + 1 + m * k : ℕ) : R) * (((r + m * k) ! : ℕ) : R) := by
      intro m
      rw [show r + 1 + m * k = (r + m * k) + 1 by ring, Nat.factorial_succ]
      push_cast; ring
    have hbig : ((((r + 1) * l) ! : ℕ) : R) = (((r * l) ! : ℕ) : R) * ∏ i ∈ range l, ((r * l + i + 1 : ℕ) : R) := by
      rw [show (r + 1) * l = r * l + l by ring, ← Nat.factorial_mul_ascFactorial,
        Nat.ascFactorial_eq_prod_range]
      push_cast
      congr 1
      refine prod_congr rfl fun i _ => by ring
    have hrefl : ∏ m ∈ range l, ((r * l + (l - 1 - m) + 1 : ℕ) : R) = ∏ i ∈ range l, ((r * l + i + 1 : ℕ) : R) :=
      prod_range_reflect (fun i => ((r * l + i + 1 : ℕ) : R)) l
    calc (l : R) ^ ((r + 1) * l) * ∏ m ∈ range l, (((r + 1 + m * k) ! : ℕ) : R)
        = (∏ m ∈ range l, ((l : R) * ((r + 1 + m * k : ℕ) : R))) *
            ((l : R) ^ (r * l) * ∏ m ∈ range l, (((r + m * k) ! : ℕ) : R)) := by
          rw [prod_mul_distrib, prod_const, card_range, prod_congr rfl fun m _ => hfac m,
            prod_mul_distrib, show (r + 1) * l = r * l + l by ring, pow_add]
          ring
      _ = _ := by
          rw [ih, prod_congr rfl hstep, hrefl, hbig]
          ring

end GaussFactorial
