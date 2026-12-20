import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The Reeb mass gap: the lattice mass term `|Q|` is the gap of the Reeb second difference

Named choice N64 takes the mass term of the lattice field to be the bulk quantum-pressure gap
`|Q| = q + q⁻¹ − 2 = (q − 1)²/q`. In the Reeb grading `A = ⊕ₙ Aₙ` of
`QOU.Core.ReebWeightGrading`, the Reeb step `φ_u` acts on weight `n` by `uⁿ`
(`stepMap_of_mem`), so the symmetrised second difference `φ_u + φ_{u⁻¹} − 2` acts on weight `n`
by the scalar `uⁿ + u⁻ⁿ − 2`. This is the lattice form of the Kaluza–Klein tower (Kaluza 1921,
Klein 1926): momentum `n` along the fibre gives a mass term that grows with `|n|`. This file proves
the two facts about that scalar, with `q · u = 1` standing for `u = q⁻¹`:

* `secondDiff_one`: at unit weight it is `(q − 1)² u = |Q|`, over any commutative ring.
* `secondDiff_sub_unit`: `qⁿ + uⁿ − (q + u) = (qⁿ − q)(1 − u^{n+1})`, over any commutative ring.
* `unit_lt_secondDiff`: for `1 < q` in an ordered commutative ring and `n ≥ 2`, the weight-`n`
  scalar is strictly larger than the unit-weight one.

Weight `0` gives `0`, so the unit weight carries the smallest nonzero value: `|Q|` is the gap of
the Reeb second difference. The clause "the mass term is `|Q|`" is therefore equivalent to "the
lattice field has Reeb weight `±1` and the Reeb direction contributes its second difference".
That narrows N64; it does not derive it, since the weight of the field is still an input.
Nothing measured enters.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2ReebMassGap

section Ring

variable {R : Type*} [CommRing R]

/-- **Unit weight is the quantum-pressure gap.** For `q · u = 1`: `q + u − 2 = (q − 1)² u`. -/
theorem secondDiff_one (q u : R) (h : q * u = 1) : q + u - 2 = (q - 1) ^ 2 * u := by
  linear_combination (-q + 2) * h

/-- **The step above unit weight factors.** For `q · u = 1`:
`qⁿ + uⁿ − (q + u) = (qⁿ − q)(1 − u^{n+1})`. -/
theorem secondDiff_sub_unit (q u : R) (h : q * u = 1) (n : ℕ) :
    (q ^ n + u ^ n) - (q + u) = (q ^ n - q) * (1 - u ^ (n + 1)) := by
  have hn : q ^ n * u ^ n = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination u * hn - u ^ n * h

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Unit weight carries the smallest nonzero value.** For `1 < q`, `q · u = 1` and `n ≥ 2`,
`q + u < qⁿ + uⁿ`. -/
theorem unit_lt_secondDiff (q u : K) (hq : 1 < q) (h : q * u = 1) {n : ℕ} (hn : 2 ≤ n) :
    q + u < q ^ n + u ^ n := by
  have hq0 : 0 ≤ q := le_of_lt (lt_trans zero_lt_one hq)
  have hu0 : 0 < u := by
    have : 0 < q * u := by rw [h]; exact zero_lt_one
    exact pos_of_mul_pos_right this hq0
  have hu1 : u < 1 := by
    by_contra hc
    have hc' : 1 ≤ u := le_of_not_gt hc
    have : q * 1 ≤ q * u := mul_le_mul_of_nonneg_left hc' hq0
    linarith
  have hqn : q < q ^ n := by
    calc q = q ^ 1 := (pow_one q).symm
      _ < q ^ n := pow_lt_pow_right₀ hq (by omega)
  have hun : u ^ (n + 1) < 1 := pow_lt_one₀ hu0.le hu1 (by omega)
  have key := secondDiff_sub_unit q u h n
  have : 0 < (q ^ n - q) * (1 - u ^ (n + 1)) := mul_pos (by linarith) (by linarith)
  linarith

end Ordered

end QOU.PreTranscription.T2ReebMassGap
