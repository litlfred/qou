/-
  Surreal squeeze — `δ² · ε⁻¹ > ε³`.

  Ref: [leitner2026] §Algebraic substrate / Surreal squeeze, lem:surreal-squeeze

  ## Rewritten 2026-08-10 — the previous version was a tautology, and it did
  ## not state the `.md`'s claim

  What stood here was

      theorem surreal_squeeze_conditional
          [QAubinLions] [NSCounterexample] [CriticalExponent]
          [BlowupYekutieli] [RegularityBreakdown]
          (ε : ℝ) (h_pos : 0 < ε) (h_inf : ε < 1) : 0 < ε ∧ ε < 1 :=
        ⟨h_pos, h_inf⟩

  Three defects, all now fixed:

  1. **Tautology.** The conclusion re-packaged the two hypotheses (`⟨h_pos,
     h_inf⟩`). Per AGENTS.md §"Strict Lean Discipline" item 5 that is a review
     failure: the statement said nothing falsifiable about the objects.
  2. **Wrong statement.** The `.md` asserts `δ² · ε⁻¹ > ε³` in the ordered field
     `ℝ(ε) ⊂ No` with `ε` a *Reeb infinitesimal*. The Lean instead took
     `ε : ℝ` — a plain real — where the `.md`'s inequality is simply **false**
     (take `δ = 1/10`, `ε = 1`: `δ²·ε⁻¹ = 1/100 > 1 = ε³` fails). So the Lean
     was not a weak form of the `.md` claim; it was a different, unrelated
     proposition. A `proof-statement-integrity` failure.
  3. **Fake conditionality.** Five `[...]` hypothesis classes for the q-NS cone
     were carried, whose fields were content-free — `CriticalExponent` was
     literally `alpha_three_eq_four : (3 * 4 : ℕ) = 12`, and
     `QAubinLions`'s `∃ K, 0 ≤ K ∧ K ≤ 2 * E` is discharged by `K = 0`. The
     squeeze inequality does not depend on the q-NS conjectures at all: it is
     ordered-field arithmetic. Dressing an unconditional fact in conjectural
     classes inverts AGENTS.md §"Conditional-proved ≠ premise-established" — it
     makes something established look conditional, and it made five vacuous
     carriers look load-bearing.

  The conditionality is real, but it attaches to the *application* to
  Navier–Stokes (`rem:ns-surreal-bound`), not to this lemma.

  ## What is proved now

  `surreal_squeeze` — the `.md`'s inequality, over an arbitrary
  ordered commutative ring in which `ε` is a unit, from the two hypotheses that carry its actual content:
  `ε` is a positive infinitesimal (`0 < ε < 1`) and `ε` is dominated by the
  standard-scale deviation (`ε < δ²`). Both are exactly what "ε is the Reeb
  infinitesimal and δ is a standard real" supplies, and the conclusion fails
  without them, so the statement is falsifiable.

  The algebraic content behind it — grade separation, with no ordered field —
  is `QOU.AlgebraicSubstrate.Domination.val_add_eq_of_lt`; see
  `QOU/AlgebraicSubstrate/DominationSqueeze.lean` for why that form is the one
  to build on and this one is the special case that
  `QOU.Archimedean.SurrealGradingPrune` shows is blind inside `ℝ`.
-/

import MathlibExt.RingInversePos
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

namespace QOU.AlgebraicSubstrate

open MathlibExt.RingInversePos

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Non-Archimedean squeeze.**  Given a strictly monotone ring
embedding `ι : ℝ →+* F` of the standard reals into an ordered commutative ring
`F` and a positive infinitesimal unit `ε : F` (`0 < ε` and `∀ r : ℝ, 0 < r → ε < ι r`),
for every standard real `δ > 0`, the size domination `ε < (ι δ)²` and `ε < 1`
are **derived** from infinitesimality (`δ² > 0` in `ℝ`), yielding
`ε³ < (ι δ)² · ε⁻¹`. The inverse is `Ring.inverse`, which is `ε⁻¹` when `F` is a field. -/
theorem surreal_squeeze_nonarchimedean
    {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (ι : ℝ →+* F) (hι : StrictMono ι) {ε : F}
    (hε_pos : 0 < ε) (hu : IsUnit ε) (hε_inf : ∀ r : ℝ, 0 < r → ε < ι r)
    (δ : ℝ) (hδ : 0 < δ) :
    ε ^ 3 < (ι δ) ^ 2 * Ring.inverse ε := by
  have hι_pos : 0 < ι δ := by simpa only [map_zero] using hι hδ
  have hε1 : ε < 1 := by simpa only [map_one] using hε_inf 1 zero_lt_one
  have hεδ : ε < (ι δ) ^ 2 := by
    have hδ2 : 0 < δ ^ 2 := sq_pos_of_pos hδ
    have h := hε_inf (δ ^ 2) hδ2
    rwa [map_pow] at h
  have _ : 0 < (ι δ) ^ 2 := sq_pos_of_pos hι_pos
  rw [lt_mul_ringInverse_iff hε_pos hu, ← pow_succ]
  exact (pow_le_of_le_one hε_pos.le hε1.le (by norm_num)).trans_lt hεδ

/-- Canonical ordered-field embedding `ℝ →+* ℝ*` into Mathlib's hyperreals. -/
noncomputable def hyperrealStandardEmbedding : ℝ →+* ℝ* where
  toFun r := (r : ℝ*)
  map_one' := Hyperreal.coe_one
  map_mul' := Hyperreal.coe_mul
  map_zero' := Hyperreal.coe_zero
  map_add' := Hyperreal.coe_add

theorem hyperrealStandardEmbedding_strictMono : StrictMono hyperrealStandardEmbedding := by
  intro a b hab
  exact Hyperreal.coe_lt_coe.mpr hab

/-- Concrete non-vacuous instantiation on `ℝ*` with `ε = Hyperreal.epsilon`:
for every standard real `δ > 0`, `Hyperreal.epsilon ^ 3 < (δ : ℝ*) ^ 2 * Hyperreal.epsilon⁻¹`. -/
theorem surreal_squeeze_hyperreal (δ : ℝ) (hδ : 0 < δ) :
    Hyperreal.epsilon ^ 3 < (hyperrealStandardEmbedding δ) ^ 2 * Hyperreal.epsilon⁻¹ := by
  simpa only [Ring.inverse_eq_inv'] using surreal_squeeze_nonarchimedean
    hyperrealStandardEmbedding hyperrealStandardEmbedding_strictMono Hyperreal.epsilon_pos
    Hyperreal.epsilon_pos.ne'.isUnit (fun r hr => Hyperreal.epsilon_lt_of_pos hr) δ hδ

/-- **Surreal squeeze.**  In any ordered commutative ring, if `ε` is a unit and a
positive infinitesimal (`0 < ε < 1`) dominated by the standard-scale deviation
(`ε < δ²`), then the cost `δ²·Ring.inverse ε` strictly exceeds the budget `ε³`.

This is `lem:surreal-squeeze` as stated in the `.md`, and it is the step every
millennium-bound remark in the appendix invokes. It holds over `ℝ(ε) ⊂ No`,
which is where the `.md` places it — **not** over `ℝ`, where it is false.

Falsifiability check (AGENTS.md §"Strict Lean Discipline" item 8): drop
`hεδ` and take `δ² = ε/2`; then `δ²·ε⁻¹ = 1/2` while `ε³` can exceed `1/2`.
The hypothesis is doing work. -/
theorem surreal_squeeze (ε δ : K)
    (hε : 0 < ε) (hu : IsUnit ε) (hε1 : ε < 1) (hεδ : ε < δ ^ 2) :
    ε ^ 3 < δ ^ 2 * Ring.inverse ε := by
  rw [lt_mul_ringInverse_iff hε hu, ← pow_succ]
  exact (pow_le_of_le_one hε.le hε1.le (by norm_num)).trans_lt hεδ

/-- The same statement as the strict positivity of the gap, which is the form
the millennium-bound remarks consume ("the cost strictly exceeds the budget"). -/
theorem surreal_squeeze_gap_pos (ε δ : K)
    (hε : 0 < ε) (hu : IsUnit ε) (hε1 : ε < 1) (hεδ : ε < δ ^ 2) :
    0 < δ ^ 2 * Ring.inverse ε - ε ^ 3 :=
  sub_pos.mpr (surreal_squeeze ε δ hε hu hε1 hεδ)

/-- **The domination hypothesis is load-bearing.**  Drop `ε < δ²` and the lemma
is false: at `ε = 9/10`, `δ = 1/10` we get `δ²·ε⁻¹ = 1/90 ≈ 0.011` while
`ε³ = 729/1000 = 0.729`, so the cost does *not* exceed the budget.

Recorded as a theorem rather than a comment so the falsifiability check of
AGENTS.md §"Strict Lean Discipline" item 8 is machine-checked, not asserted.
It is also what distinguishes this from the tautology it replaces. -/
theorem surreal_squeeze_needs_domination :
    ∃ ε δ : ℚ, 0 < ε ∧ ε < 1 ∧ ¬ (ε ^ 3 < δ ^ 2 * ε⁻¹) := by
  refine ⟨9 / 10, 1 / 10, by norm_num, by norm_num, by norm_num⟩

/-! ### The sharp criterion, and what it excludes

`surreal_squeeze` above gives a *sufficient* condition (`ε < δ²`). The
inequality has an exact criterion, and pinning it down settles three questions
`rem:yang-mills-surreal-bound` answers wrongly. Added 2026-08-15, bean `msc1`
item 4; the Python probe this replaces is
`docs/audits/scripts/yang_mills_squeeze_threshold.py`.
-/

/-- **The squeeze, exactly.**  Clearing `ε⁻¹` reduces the inequality to a
comparison of `ε⁴` against `δ²` — no infinitesimality or domination hypothesis
needed, only `0 < ε` so the multiplication preserves the order. -/
theorem surreal_squeeze_iff (ε δ : K) (hε : 0 < ε) (hu : IsUnit ε) :
    ε ^ 3 < δ ^ 2 * Ring.inverse ε ↔ ε ^ 4 < δ ^ 2 := by
  rw [lt_mul_ringInverse_iff hε hu, ← pow_succ]

/-- **The threshold is `ε²`.**  The squeeze holds precisely for `|δ| > ε²`.

This is the fact that matters downstream: the millennium-bound remarks read the
squeeze as certifying a gap, and the gap they assert is `ε³`, which is *below*
this threshold. See `surreal_squeeze_fails_at_eps_cubed`. -/
theorem surreal_squeeze_threshold (ε δ : K) (hε : 0 < ε) (hu : IsUnit ε) :
    ε ^ 3 < δ ^ 2 * Ring.inverse ε ↔ ε ^ 2 < |δ| := by
  rw [surreal_squeeze_iff ε δ hε hu]
  have h1 : ε ^ 4 = (ε ^ 2) ^ 2 := by ring
  have h2 : δ ^ 2 = |δ| ^ 2 := (sq_abs δ).symm
  rw [h1, h2]
  exact pow_lt_pow_iff_left₀ (by positivity) (abs_nonneg δ) (by norm_num)

/-- **At `δ = 0` the squeeze FAILS; it does not degenerate to an equality.**

`rem:yang-mills-surreal-bound` said it "degenerates to the marginal equality at
`δ = 0`". The left side is `0` and the right side is `ε³ > 0`, so the inequality
is false there, with no equality anywhere near it. The block's conclusion —
that the only zero-cost excitation is the trivial one — survives, but by this
failure rather than by a degeneracy. -/
theorem surreal_squeeze_fails_at_zero (ε : K) (hε : 0 < ε) (hu : IsUnit ε) :
    ¬ (ε ^ 3 < (0 : K) ^ 2 * Ring.inverse ε) := by
  rw [surreal_squeeze_iff ε 0 hε hu]
  simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, not_lt]
  positivity

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **The marginal case is real, and it sits at `δ = ε²`** — an exact equality,
which is what `δ = 0` was mistakenly credited with. -/
theorem surreal_squeeze_marginal_at_eps_sq (ε : K) (hu : IsUnit ε) :
    (ε ^ 2) ^ 2 * Ring.inverse ε = ε ^ 3 := by
  linear_combination ε ^ 3 * Ring.mul_inverse_cancel _ hu

/-- **The asserted mass gap `Δ_q ≍ ε³` does not clear the squeeze.**

At `δ = ε³` the cost is `ε⁵`, strictly *below* the budget `ε³` — the opposite of
what the squeeze is invoked to show. So "every non-trivial excitation has
`δ ≥ Δ_q`" does not follow from this inequality.

Scope-(a) (AGENTS.md §"Before declaring refuted"): this refutes the *inference*,
not the gap. `Δ_q ≍ ε³ > 0` is established in that block by a separate route and
is untouched here, and nothing excludes a squeeze whose threshold is `ε³`. -/
theorem surreal_squeeze_fails_at_eps_cubed (ε : K) (hε : 0 < ε) (hu : IsUnit ε) (hε1 : ε < 1) :
    (ε ^ 3) ^ 2 * Ring.inverse ε < ε ^ 3 := by
  have h : (ε ^ 3) ^ 2 * Ring.inverse ε = ε ^ 5 := by
    linear_combination ε ^ 5 * Ring.mul_inverse_cancel _ hu
  rw [h]
  exact pow_lt_pow_right_of_lt_one₀ hε hε1 (by norm_num)

/-- **`surreal_squeeze`'s hypothesis is sufficient but not necessary**, so the
sharp criterion is a genuine strengthening rather than a restatement. At
`ε = δ = 1/2` the criterion `ε⁴ < δ²` holds while `ε < δ²` fails, so the
original lemma misses a case the squeeze actually covers. -/
theorem surreal_squeeze_hypothesis_not_necessary :
    ∃ ε δ : ℚ, 0 < ε ∧ ε < 1 ∧ ε ^ 4 < δ ^ 2 ∧ ¬ (ε < δ ^ 2) := by
  refine ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by norm_num⟩

end QOU.AlgebraicSubstrate
