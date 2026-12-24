import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# `c₂` of the γγ bond vanishes on every two-nucleon word (the `q = 1` shadow)

Bean `qou-qqm4`, PR #10976. By `GammaGammaBondTraceDifference.trace_diff_bond`, the
`ε²` coefficient of `tr(Y) − tr(Y·V(2)³)` is `4·(tr₁(Y₀·s₃s₂) − tr₁(Y₀·s₂s₃))`,
where `Y₀ ∈ S₆` is `Y` at `q = 1` and `tr₁` is the Markov trace at `q = 1`. At `q = 1`
convention D gives `z = 1³/(1² + 1) = 1/2`, and the Markov trace of a permutation is
`z^(n − #cycles)` (Jones 1987, Ocneanu). That identification is cited, not formalised:
here `tr₁` is a definition.

Two-nucleon words act on strands `{0,1,2}` and `{3,4,5}` separately, so at `q = 1`
they are the 36 permutations `split i j` (`S₃ × S₃`). The theorems:

* `s3_complete`: the six listed maps are all of `Equiv.Perm (Fin 3)`;
* `cyc_split_symm`: for all 36, `#cycles(Y₀·s₂s₃) = #cycles(Y₀·s₃s₂)`;
* `shadow_c2_split`: so `4·(tr₁(Y₀·s₃s₂) − tr₁(Y₀·s₂s₃)) = 0`, i.e. `c₂ = 0`;
* `shadow_c2_cross_*`: words with the cross letter `σ₂` give `3`, `−3`, `3/2`,
  the values the exact H₆ computation found independently
  (`computations/probes/qqm4_gg_c2/run3.out.txt`).

Everything is decided by kernel `decide` on `Fin 6`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.MassTheory.GammaGammaSplitWordShadow

/-- The six permutations of `Fin 3`. -/
def s3 : Fin 6 → Fin 3 → Fin 3 :=
  ![![0, 1, 2], ![1, 0, 2], ![0, 2, 1], ![1, 2, 0], ![2, 0, 1], ![2, 1, 0]]

/-- `s3` lists all of `S₃`. -/
theorem s3_complete (p : Equiv.Perm (Fin 3)) : ∃ i, ⇑p = s3 i := by
  have key : ∀ f : Fin 3 → Fin 3, (∀ x y, f x = f y → x = y) → ∃ i, f = s3 i := by
    decide
  exact key p (fun _ _ h => p.injective h)

/-- A two-nucleon permutation: `s3 i` on strands `0,1,2`, `s3 j` on strands `3,4,5`. -/
def split (i j : Fin 6) : Fin 6 → Fin 6 := fun x =>
  if hx : x.val < 3 then ⟨(s3 i ⟨x.val, hx⟩).val, by omega⟩
  else ⟨(s3 j ⟨x.val - 3, by omega⟩).val + 3, by omega⟩

/-- `s₂ = (2 3)`, `s₃ = (3 4)`: the bond letters at `q = 1`. -/
def t2 : Fin 6 → Fin 6 := ![0, 1, 3, 2, 4, 5]
def t3 : Fin 6 → Fin 6 := ![0, 1, 2, 4, 3, 5]

/-- Number of cycles of a permutation of `Fin 6`, as the number of orbit minima. -/
def cyc (f : Fin 6 → Fin 6) : ℕ :=
  (Finset.univ.filter (fun i : Fin 6 => ∀ k : Fin 7, i ≤ f^[k.val] i)).card

/-- The `q = 1` Markov trace at `z = 1/2`: `tr₁(π) = (1/2)^(6 − #cycles π)`. -/
def tr1 (f : Fin 6 → Fin 6) : ℚ := (1 / 2 : ℚ) ^ (6 - cyc f)

theorem cyc_id : cyc id = 6 := by decide

/-- **Cycle-count symmetry on two-nucleon words.** -/
theorem cyc_split_symm :
    ∀ i j : Fin 6, cyc (split i j ∘ t2 ∘ t3) = cyc (split i j ∘ t3 ∘ t2) := by
  decide

/-- The `q = 1` shadow of `c₂`: `4·(tr₁(Y₀·s₃s₂) − tr₁(Y₀·s₂s₃))`. -/
def shadowC2 (f : Fin 6 → Fin 6) : ℚ := 4 * (tr1 (f ∘ t3 ∘ t2) - tr1 (f ∘ t2 ∘ t3))

/-- **`c₂ = 0` on every two-nucleon word.** -/
theorem shadow_c2_split (i j : Fin 6) : shadowC2 (split i j) = 0 := by
  simp [shadowC2, tr1, cyc_split_symm i j]

/-- By linearity, also on every `ℚ`-combination of two-nucleon permutations. -/
theorem shadow_c2_split_comb (c : Fin 6 → Fin 6 → ℚ) :
    (∑ i, ∑ j, c i j * shadowC2 (split i j)) = 0 := by
  simp [shadow_c2_split]

/-- Cross-letter word `σ₂σ₃`: `c₂ = 3` (exact H₆ run: `3`). -/
theorem shadow_c2_cross_23 : shadowC2 (t2 ∘ t3) = 3 := by
  have h1 : cyc (t2 ∘ t3 ∘ t3 ∘ t2) = 6 := by decide
  have h2 : cyc (t2 ∘ t3 ∘ t2 ∘ t3) = 4 := by decide
  simp only [shadowC2, tr1, Function.comp_assoc] at *
  rw [h1, h2]; norm_num

/-- Cross-letter word `σ₃σ₂`: `c₂ = −3` (exact H₆ run: `−3`). -/
theorem shadow_c2_cross_32 : shadowC2 (t3 ∘ t2) = -3 := by
  have h1 : cyc (t3 ∘ t2 ∘ t3 ∘ t2) = 4 := by decide
  have h2 : cyc (t3 ∘ t2 ∘ t2 ∘ t3) = 6 := by decide
  simp only [shadowC2, tr1, Function.comp_assoc] at *
  rw [h1, h2]; norm_num

/-- `s₁ = (1 2)`. -/
def t1 : Fin 6 → Fin 6 := ![0, 2, 1, 3, 4, 5]

/-- Cross-letter word `σ₁σ₂σ₃`: `c₂ = 3/2` (exact H₆ run: `3/2`). -/
theorem shadow_c2_cross_123 : shadowC2 (t1 ∘ t2 ∘ t3) = 3 / 2 := by
  have h1 : cyc (t1 ∘ t2 ∘ t3 ∘ t3 ∘ t2) = 5 := by decide
  have h2 : cyc (t1 ∘ t2 ∘ t3 ∘ t2 ∘ t3) = 3 := by decide
  simp only [shadowC2, tr1, Function.comp_assoc] at *
  rw [h1, h2]; norm_num

end QOU.MassTheory.GammaGammaSplitWordShadow
