/-
F16n: the finite arithmetic behind the recursion-size bounds for the nucleon coloured Jones
(audit docs/audits/2026-12-01-mtower-f16n-recursion-bounds.md).

* `gl_order_bound_huge`  Garoufalidis–Lê Thm 5 order bound (4STB²)^r / r! with r = 11 and the
                         smallest admissible counts S = T = 11, B = 1 already exceeds 8·10²¹.
* `guesser_size_p`/`_n`  With order r ≥ 2 and z-degree D ≥ 22 (p) or ≥ 26 (n), the guesser's
                         system (r+1)(D+1) unknowns + r shifts + 10 held-out rows needs
                         ≥ 81 (p) and ≥ 93 (n) colours.
-/
import Mathlib.Tactic

namespace F16n

theorem gl_order_bound_huge : 8 * 10 ^ 21 ≤ (4 * 11 * 11 * 1 ^ 2) ^ 11 / Nat.factorial 11 := by
  decide

theorem guesser_size_p (r D : ℕ) (hr : 2 ≤ r) (hD : 22 ≤ D) : 81 ≤ (r + 1) * (D + 1) + r + 10 := by
  nlinarith

theorem guesser_size_n (r D : ℕ) (hr : 2 ≤ r) (hD : 26 ≤ D) : 93 ≤ (r + 1) * (D + 1) + r + 10 := by
  nlinarith

end F16n
