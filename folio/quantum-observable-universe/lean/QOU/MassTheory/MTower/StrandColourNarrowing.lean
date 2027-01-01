import QOU.MassTheory.MTower.StrandBindingCostGeneral
import QOU.MassTheory.MTower.StrandWeightBound

/-!
# What narrows the choice of colours

**Human statement.** Two rules for the colours of a strand are tested.

* `idle_total_weight`, `idle_colours_unit`: a strand that the word does not use must not change the
  cost. If one cost can be cancelled, the total weight of the colours of such a strand is `1`. In an
  ordered ring, where every weight is positive and the unit colour has weight one, only the unit
  colour is left. So an idle strand is not summed over.
* `repeated_total_ge`: count each colour of a degree-two strand as often as its dimension, as in the
  functions on the whole group. If `q + 1 ≤ q²`, every term is at least `1` and the first `N` terms
  add up to at least `N`. So this rule has no finite total for such `q`, while counting each colour
  once has one for every real `q > 1`.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep

section Idle

variable {R : Type*} [CommRing R]

/-- **An idle strand has total weight one**, if its colours do not change a cost that cancels. -/
theorem idle_total_weight (J K : Finset ℕ) (w v : ℕ → R) (f : R → R) (x : ℕ → R)
    (hc : IsRightRegular (strandCost J w f x))
    (h : ∑ j ∈ J ×ˢ K, w j.1 * v j.2 * (f (x j.1 * 1) - f 1) = strandCost J w f x) :
    ∑ k ∈ K, v k = 1 := by
  rw [cost_spectator] at h
  exact hc (by simpa using h)

end Idle

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi : R}

/-- **Only the unit colour is left.** -/
theorem idle_colours_unit {ι : Type*} [DecidableEq ι] {K : Finset ι} {o : ι} {v : ι → R}
    (ho : o ∈ K) (h1 : v o = 1) (hv : ∀ k ∈ K, 0 < v k) (h : ∑ k ∈ K, v k = 1) : K = {o} := by
  rw [← add_sum_erase K v ho, h1, add_eq_left] at h
  have e : K.erase o = ∅ := by
    by_contra hne
    exact (sum_pos (fun k hk => hv k (mem_of_mem_erase hk)) (nonempty_iff_ne_empty.2 hne)).ne' h
  rw [← insert_erase ho, e, insert_empty_eq]

theorem pow_le_qIntSym (hqq : q * qi = 1) (hq : 1 < q) (j : ℕ) :
    q ^ j ≤ qIntSym q qi (j + 1) := by
  have hi := qi_pos hqq hq
  have h1 := qi_lt_one hqq hq
  refine le_of_mul_le_mul_left ?_ (show 0 < q - qi by linarith)
  rw [sub_mul_qIntSym]
  have a : qi ^ j ≤ q ^ j := pow_le_pow_left₀ hi.le (by linarith) j
  nlinarith [mul_le_mul_of_nonneg_left a hi.le, pow_succ q j, pow_succ qi j]

/-- **Counting a colour as often as its dimension.** With `w j · [2]^j = [j+1]`, each term
`w j · [j+1]` is at least `1`, so the first `N` terms add up to at least `N`. -/
theorem repeated_total_ge (hqq : q * qi = 1) (hq : 1 < q) (hq2 : q + 1 ≤ q ^ 2) {w : ℕ → R}
    (hw : ∀ j, w j * qIntSym q qi 2 ^ j = qIntSym q qi (j + 1)) (N : ℕ) :
    (N : R) ≤ ∑ j ∈ range N, w j * qIntSym q qi (j + 1) := by
  have hb : 0 < qIntSym q qi 2 := qIntSym_pos hqq hq two_pos
  have hb2 : qIntSym q qi 2 ≤ q ^ 2 := by
    have e : qIntSym q qi 2 = q + qi := by
      have hh : 0 < q - qi := by linarith [qi_lt_one hqq hq]
      refine mul_left_cancel₀ hh.ne' ?_
      rw [sub_mul_qIntSym]; ring
    rw [e]; linarith [qi_lt_one hqq hq]
  have hq0 : 0 < q := by linarith
  have t : ∀ j, 1 ≤ w j * qIntSym q qi (j + 1) := fun j => by
    refine le_of_mul_le_mul_right ?_ (pow_pos hb j)
    have a := pow_le_qIntSym hqq hq j
    have b : qIntSym q qi 2 ^ j ≤ q ^ j * q ^ j := by
      calc qIntSym q qi 2 ^ j ≤ (q ^ 2) ^ j := pow_le_pow_left₀ hb.le hb2 j
        _ = q ^ j * q ^ j := by ring
    calc 1 * qIntSym q qi 2 ^ j ≤ q ^ j * q ^ j := by rw [one_mul]; exact b
      _ ≤ qIntSym q qi (j + 1) * qIntSym q qi (j + 1) :=
          mul_le_mul a a (pow_pos hq0 j).le ((pow_pos hq0 j).le.trans a)
      _ = w j * qIntSym q qi (j + 1) * qIntSym q qi 2 ^ j := by rw [← hw j]; ring
  calc (N : R) = ∑ _j ∈ range N, (1 : R) := by simp
    _ ≤ _ := sum_le_sum fun j _ => t j

end QOU.MTower.StrandBindingCost
