import QOU.Core.SchurWeylCasimirContent
import QOU.PreTranscription.T3ThetaSeries

/-!
# Stage `T2`: the doubled `sl₂` Casimir `K(a) = a(a+2)` from content sums (no module)
(candidate, scope (a), nothing wired; no `sorry`)

The Schur–Weyl route to the Casimir value: the `su_N` Casimir of the irreducible with Young
diagram `λ` is a content sum (`QOU.Core.SchurWeylCasimirContent`), a statement about integers.
For `N = 2`:

* `suTwo_one_row` — the one-row diagram `(a)` has `2·Cas_su = a(a+2) = K(a)` (`T3ThetaSeries.K`);
* `suTwo_two_rows` — the two-row diagram `(λ₁, λ₂)` has `2·Cas_su = d(d+2)`, `d = λ₁ − λ₂`:
  the Casimir sees only the weight `d`, which is the `SU(2)` invariance of a two-row diagram;
* `suTwo_content` — the same value as `4·content + 4·size − size²`.

So `K(a)` is the content-sum Casimir for natural `a`, with no Verma module and no basis.
Generic (non-natural) weights are not covered: that is what the Verma module gave.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2SchurWeylK

open QOU.Core.SchurWeylCasimirContent
open QOU.PreTranscription.T3ThetaSeries

/-- The one-row diagram `(a)`. -/
def oneRow (a : ℕ) : ℕ → ℕ := fun i => if i = 0 then a else 0

/-- The two-row diagram `(l₁, l₂)`. -/
def twoRow (l₁ l₂ : ℕ) : ℕ → ℕ := fun i => if i = 0 then l₁ else if i = 1 then l₂ else 0

theorem suTwo_one_row (a : ℕ) : casSuTimesN 2 (oneRow a) 1 = (K a : ℤ) := by
  simp [casSuTimesN, casGl, size, oneRow, K]; ring

theorem suTwo_two_rows (l₁ l₂ : ℕ) :
    casSuTimesN 2 (twoRow l₁ l₂) 2
      = ((l₁ : ℤ) - l₂) * (((l₁ : ℤ) - l₂) + 2) := by
  simp [casSuTimesN, casGl, size, twoRow, Finset.sum_range_succ]; ring

theorem suTwo_content (lam : ℕ → ℕ) (r : ℕ) :
    casSuTimesN 2 lam r = 4 * content lam r + 4 * size lam r - size lam r ^ 2 := by
  unfold casSuTimesN
  rw [casimir_eq_two_content_add]; ring

end QOU.PreTranscription.T2SchurWeylK
