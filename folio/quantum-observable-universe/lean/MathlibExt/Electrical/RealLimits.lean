import MathlibExt.Electrical.Exhaustion
import Mathlib.Data.Real.Archimedean

/-!
# The ℚ-cut limits agree with the real limits (archimedean stratum)

`Exhaustion.lean` keeps the free and wired limit resistances on the algebraic side, as Dedekind
cuts in `ℚ` (`cutUp`, `cutDown`). This file, kept separate because it uses the completeness of
`ℝ`, checks that these cuts are exactly the real supremum and infimum:

* `mem_cutUp_iff_lt_iSup`: for a bounded monotone `r`, `q ∈ cutUp r ↔ q < ⨆ n, r n`.
* `mem_cutDown_iff_lt_iInf`: for a sequence bounded below, `q ∈ cutDown r ↔ q < ⨅ n, r n`.
* `wiredLimit_le_freeLimit_real`: `⨆ n, R^W_n ≤ ⨅ n, R^F_n` in `ℝ`.

So nothing is lost by working with the cuts, and the real numbers are needed only to *name* the
limit, not to prove anything about it.
-/

namespace MathlibExt.Electrical

open Set

/-- For a bounded sequence, the cut from below is the real supremum. -/
theorem mem_cutUp_iff_lt_iSup (r : ℕ → ℚ) (hB : BddAbove (range fun n => (r n : ℝ))) (q : ℚ) :
    q ∈ cutUp r ↔ (q : ℝ) < ⨆ n, (r n : ℝ) := by
  constructor
  · rintro ⟨n, hn⟩
    exact lt_of_lt_of_le (by exact_mod_cast hn) (le_ciSup hB n)
  · intro h
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hB).1 h
    exact ⟨n, by exact_mod_cast hn⟩

/-- For a sequence bounded below, the cut from above is the real infimum. -/
theorem mem_cutDown_iff_lt_iInf (r : ℕ → ℚ) (hB : BddBelow (range fun n => (r n : ℝ))) (q : ℚ) :
    q ∈ cutDown r ↔ (q : ℝ) < ⨅ n, (r n : ℝ) := by
  constructor
  · rintro ⟨q', hq, h⟩
    have : (q' : ℝ) ≤ ⨅ n, (r n : ℝ) := le_ciInf fun n => by exact_mod_cast h n
    exact lt_of_lt_of_le (by exact_mod_cast hq) this
  · intro h
    obtain ⟨q', h1, h2⟩ := exists_rat_btwn h
    refine ⟨q', by exact_mod_cast h1, fun n => ?_⟩
    have := (ciInf_le hB n)
    exact_mod_cast (le_of_lt (lt_of_lt_of_le h2 this))

namespace Exhaustion

variable {W : Type*} [DecidableEq W] {G : InfNetwork W ℚ} (E : Exhaustion G)
variable {a b : W} (ha : a ∈ E.F 0) (hb : b ∈ E.F 0)
variable (hF : ∀ n, (E.free n).Liouville) (hW : ∀ n, (E.wired n).Liouville)
include hF hW

/-- **`R^W_∞ ≤ R^F_∞` in `ℝ`.** -/
theorem wiredLimit_le_freeLimit_real :
    (⨆ n, (E.RW ha hb n : ℝ)) ≤ ⨅ n, (E.RF ha hb n : ℝ) := by
  have hB : BddAbove (range fun n => (E.RW ha hb n : ℝ)) :=
    ⟨E.RF ha hb 0, by
      rintro _ ⟨n, rfl⟩
      show (E.RW ha hb n : ℝ) ≤ _
      exact_mod_cast E.RW_le_RF_all ha hb hF hW n 0⟩
  refine ciSup_le fun n => le_ciInf fun m => ?_
  exact_mod_cast E.RW_le_RF_all ha hb hF hW n m

end Exhaustion

end MathlibExt.Electrical
