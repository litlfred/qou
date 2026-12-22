import MathlibExt.UqSl2TensorInvariants
import BraidKnotOctonion.TwoRowSYTBallot

/-!
# The Catalan count, read from the Hecke side

`UqSl2Mod.TensorInvariants.finrank_hom_trivial_eq_catalan` counts the invariants
`dim Hom_{U_q(sl₂)}(𝟙, V^{⊗2k}) = catalan k` on the module side. On the Hecke / Markov-trace
side the same number is the number of standard Young tableaux of the two-row shape `(k, k)`:
the block of `H_{2k}(q)` that pairs with the trivial `U_q(sl₂)`-module under quantum
Schur–Weyl duality. This file proves the two counts agree.

* `ballot_two_mul_self`: `ballot (2k) k = catalan k`.
* `numSYT_twoRow_self_eq_catalan`: `#SYT(k, k) = catalan k`.
* `finrank_hom_trivial_eq_numSYT`: `dim Hom(𝟙, V^{⊗2k}) = #SYT(k, k)`.

Under convention D the Markov weight of the `(k, k)` block is `[1]_q / [2]_q^{2k}`; the
identification of that weight with the Ocneanu weight is in PR 15917
(`ocneanuWeight_twoRow_eq_yw`), and is not used here.
-/

namespace QOU.BraidsAndKnots.TraceSideCatalan

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.TwoRowSYTBallot Module

/-- `ballot (2k) k = catalan k`: the middle ballot number is the Catalan number. -/
theorem ballot_two_mul_self (k : ℕ) : ballot (2 * k) k = (catalan k : ℤ) := by
  cases k with
  | zero => simp
  | succ j =>
      rw [ballot_succ, catalan_eq_choose_sub]
      have hsym : (2 * (j + 1)).choose (j + 1 + 1) = (2 * (j + 1)).choose j :=
        Nat.choose_symm_of_eq_add (by omega)
      rw [hsym]

/-- The two-row shape `(k, k)` has `catalan k` standard Young tableaux. -/
theorem numSYT_twoRow_self_eq_catalan (k : ℕ) :
    (numStandardYoungTableaux (twoRow k k le_rfl) : ℤ) = (catalan k : ℤ) := by
  rw [numSYT_twoRow_eq_ballot k k le_rfl, ← two_mul, ballot_two_mul_self]

/-- **Hecke side = module side.** The invariants of `V^{⊗2k}` have dimension the number of
standard Young tableaux of the `(k, k)` block, for real `q = t²`, `t > 0`, `t ≠ 1`. -/
theorem finrank_hom_trivial_eq_numSYT {t s : ℝ} (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1)
    (k : ℕ) :
    (finrank ℝ (UqSl2Mod.TensorInvariants.tpow hts ht (2 * k)).inv : ℤ) =
      numStandardYoungTableaux (twoRow k k le_rfl) := by
  rw [numSYT_twoRow_self_eq_catalan,
    (UqSl2Mod.TensorInvariants.finrank_hom_trivial_eq_catalan hts ht ht1 k).1]

end QOU.BraidsAndKnots.TraceSideCatalan
