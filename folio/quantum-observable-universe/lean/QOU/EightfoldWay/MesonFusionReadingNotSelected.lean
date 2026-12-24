/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The `sl₂` fusion reading of `m_K²/m_π² = [3]_q[4]_q` does not select itself

Bean `qou-mk34`. The kaon/pion strong core `[3]_q[4]_q` can be read as an `sl₂`
fusion: the meson label half-sums are `3` (pion, labels `(3,3)`) and `4` (kaon,
labels `(3,5)`), and `dim_q(V₃ ⊗ V₄) = [3]_q[4]_q`, where `V_d` is the
`d`-dimensional irreducible representation of `U_q(sl₂)`.

This file shows that the fusion reading is a **selection**, not a derivation,
by exhibiting two `sl₂` fusion rules that both read the kaon as `[3]_q[4]_q` and
then disagree on the next meson:

* `fuseWithPion h = [3]_q[h]_q` fuses a meson of half-sum `h` with the pion's `V₃`;
* `fuseWithPredecessor h = [h]_q[h-1]_q` fuses `V_h` with `V_{h-1}` and never
  mentions the pion.

Both give `[3]_q[4]_q` at `h = 4` (`fusion_rules_agree_on_kaon`). At the next
half-sum `h = 5` (labels `(3,7)` or `(5,5)`) they differ
(`fusion_rules_differ_at_five`): the difference is `[5]_q([3]_q - [4]_q)`, which is
a nonzero polynomial in `t = q + q⁻¹`, witnessed by its value `15 - 20` at `t = 2`
(the classical point `q = 1`).

This complements `QOU.BraidsAndKnots.MesonFusionIndexSelection`, which proves
the `q`-Clebsch–Gordan identity for every pair `(m, m+d)`, so the identity
itself carries no selection. Here the half-sum labels are fixed and the
question is whether the fusion *rule* is forced; it is not.

So the single kaon data point cannot choose between fusion rules; reading
`[3]_q[4]_q` as a fusion is consistent but chosen. The `m_K/m_π` row stays
labelled **Selected**.

The `q`-integers are written as polynomials in `t = q + q⁻¹`, via the
Chebyshev-type recursion `[n+2] = t·[n+1] - [n]`, so everything holds over any
commutative ring and no division or archimedean structure is used (`AGENTS.md` §7c).

-- Ref: [leitner2026] docs/audits/2026-12-05-mk-mpi-fusion-and-gmor-routes.md
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonFusionReadingNotSelected

variable {R : Type*} [CommRing R]

/-- Balanced `q`-integer `[n]_q` as a polynomial in `t = q + q⁻¹`:
`[0] = 0`, `[1] = 1`, `[n+2] = t·[n+1] - [n]`. -/
def qn (t : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => t * qn t (n + 1) - qn t n

/-- Fuse a meson of half-sum `h` with the pion's `V₃`: `[3]_q[h]_q`. -/
def fuseWithPion (t : R) (h : ℕ) : R := qn t 3 * qn t h

/-- Fuse `V_h` with `V_{h-1}`: `[h]_q[h-1]_q`. No pion input. -/
def fuseWithPredecessor (t : R) (h : ℕ) : R := qn t h * qn t (h - 1)

/-- Both fusion rules read the kaon (half-sum `4`) as `[3]_q[4]_q`. -/
theorem fusion_rules_agree_on_kaon (t : R) :
    fuseWithPion t 4 = qn t 3 * qn t 4 ∧
      fuseWithPredecessor t 4 = qn t 3 * qn t 4 := by
  refine ⟨rfl, ?_⟩
  simp only [fuseWithPredecessor]
  exact mul_comm _ _

/-- The two rules differ at half-sum `5` by `[5]_q([3]_q - [4]_q)`. -/
theorem fusion_rules_gap_at_five (t : R) :
    fuseWithPion t 5 - fuseWithPredecessor t 5 = qn t 5 * (qn t 3 - qn t 4) := by
  simp only [fuseWithPion, fuseWithPredecessor]
  ring

/-- At the classical point `t = 2` (`q = 1`), `[n] = n`, so the two rules give
`15` and `20` at half-sum `5`. -/
theorem fusion_rules_classical_at_five :
    fuseWithPion (2 : ℤ) 5 = 15 ∧ fuseWithPredecessor (2 : ℤ) 5 = 20 := by
  refine ⟨?_, ?_⟩ <;> simp [fuseWithPion, fuseWithPredecessor, qn]

/-- **The fusion reading does not select itself.** As polynomials in
`t = q + q⁻¹` over `ℤ`, the two fusion rules agree on the kaon and differ at the
next half-sum. -/
theorem fusion_rules_differ_at_five :
    fuseWithPion (Polynomial.X : Polynomial ℤ) 4 =
        fuseWithPredecessor (Polynomial.X : Polynomial ℤ) 4 ∧
      fuseWithPion (Polynomial.X : Polynomial ℤ) 5 ≠
        fuseWithPredecessor (Polynomial.X : Polynomial ℤ) 5 := by
  refine ⟨?_, ?_⟩
  · rw [(fusion_rules_agree_on_kaon _).1, (fusion_rules_agree_on_kaon _).2]
  · intro h
    have h2 := congrArg (Polynomial.eval (2 : ℤ)) h
    simp [fuseWithPion, fuseWithPredecessor, qn] at h2

end QOU.EightfoldWay.MesonFusionReadingNotSelected
