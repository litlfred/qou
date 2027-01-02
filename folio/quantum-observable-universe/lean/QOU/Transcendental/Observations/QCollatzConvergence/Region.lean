import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

/-!
# The `q`-Collatz map at a complex point: two regions

Write `[2]_q = q + 1` and `[3]_q = q² + q + 1`. Evaluated at a complex number `q`, an even step
divides by `[2]_q` and an odd step multiplies by `[3]_q`, adds a fixed term and divides by `[2]_q`.

* If `|[2]_q| > 1` and `|[2]_q| > |[3]_q|`, both steps contract, and the orbit stays bounded
  (`forward`).
* The opposite region `U`, where `|[2]_q| < 1` and `|[2]_q| < |[3]_q|`, is open and star-shaped
  about `q = -1` (`star_U`). There the steps contract when they are read backwards.

Archimedean step: T3 `forward`.
-/

open Complex

namespace QOU.Transcendental.Observations.QCollatz

/-- **Forward contraction.** Where `|[2]_q|` exceeds `1` and `|[3]_q|`, a step multiplies by a
factor of modulus at most `1 - κ` and adds a bounded term, so the whole orbit is bounded. -/
lemma forward (F : ℕ → ℂ) (w : ℕ → Bool) (q S : ℂ) (κ : ℝ) (hκ : 0 < κ) (hκ1 : κ ≤ 1)
    (h1 : 1 ≤ ‖q + 1‖) (hr : 1 ≤ (1 - κ) * ‖q + 1‖)
    (hs : ‖q ^ 2 + q + 1‖ ≤ (1 - κ) * ‖q + 1‖)
    (h : ∀ j, if w j then (q + 1) * F (j + 1) = (q ^ 2 + q + 1) * F j + S
      else (q + 1) * F (j + 1) = F j) (j : ℕ) : κ * ‖F j‖ ≤ κ * ‖F 0‖ + ‖S‖ := by
  induction j with
  | zero => linarith [norm_nonneg S]
  | succ j ih =>
    have key : ‖F (j + 1)‖ ≤ (1 - κ) * ‖F j‖ + ‖S‖ := by
      have h2 : ‖q + 1‖ * ‖F (j + 1)‖ ≤ (1 - κ) * ‖q + 1‖ * ‖F j‖ + ‖S‖ := by
        have := h j
        cases hw : w j <;> simp only [hw, ite_true, ite_false, Bool.false_eq_true] at this
        · rw [← norm_mul, this]; nlinarith [norm_nonneg (F j), norm_nonneg S]
        · rw [← norm_mul, this]
          refine (norm_add_le _ _).trans ?_
          rw [norm_mul]; nlinarith [norm_nonneg (F j)]
      have h3 : ‖q + 1‖ * ‖F (j + 1)‖ ≤ ‖q + 1‖ * ((1 - κ) * ‖F j‖ + ‖S‖) := by
        nlinarith [norm_nonneg S]
      exact le_of_mul_le_mul_left h3 (by linarith)
    have k1 := mul_le_mul_of_nonneg_left key hκ.le
    have k2 := mul_le_mul_of_nonneg_left ih (sub_nonneg.2 hκ1)
    have k3 : 0 ≤ κ * (κ * ‖F 0‖) := by positivity
    linarith

/-- The inner region: `|[2]_q| < 1` and `|[2]_q| < |[3]_q|`. -/
def U : Set ℂ := {q | ‖q + 1‖ < 1 ∧ ‖q + 1‖ < ‖q ^ 2 + q + 1‖}

/-- The inner region is open. -/
lemma isOpen_U : IsOpen U :=
  (isOpen_lt (f := fun q : ℂ => ‖q + 1‖) (g := fun _ => (1 : ℝ)) (by fun_prop) (by fun_prop)).inter
    (isOpen_lt (f := fun q : ℂ => ‖q + 1‖) (g := fun q => ‖q ^ 2 + q + 1‖)
      (by fun_prop) (by fun_prop))

/-- The inner region contains `q = -1`, where `[2]_q = 0`. -/
lemma neg_one_mem_U : (-1 : ℂ) ∈ U := by simp [U]

/-- Norms compare as their squares do. -/
lemma nsq_lt {a b : ℂ} : ‖a‖ < ‖b‖ ↔ normSq a < normSq b := by
  rw [normSq_eq_norm_sq, normSq_eq_norm_sq]
  exact (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).symm

/-- The inner region is star-shaped about `q = -1`. -/
lemma star_U : StarConvex ℝ (-1 : ℂ) U := by
  intro z hz a l ha hl hal
  obtain ⟨h1, h2⟩ := hz
  have h1' : normSq (z + 1) < 1 := by
    have := (nsq_lt (a := z + 1) (b := 1)).1 (by simpa using h1); simpa using this
  have h2' := nsq_lt.1 h2
  have ha' : a = 1 - l := by linarith
  have hl1 : l ≤ 1 := by linarith
  obtain ⟨x, hx⟩ : ∃ x, x = z.re + 1 := ⟨_, rfl⟩
  have hzr : z.re = x - 1 := by linarith
  have hy : ∀ n : ℝ, n = x ^ 2 + z.im ^ 2 → n < 1 →
      0 < (1 - n) ^ 2 - 2 * (n + 1) * x + 4 * x ^ 2 →
      0 < (1 - l ^ 2 * n) ^ 2 - 2 * (l ^ 2 * n + 1) * (l * x) + 4 * (l * x) ^ 2 := by
    intro n hn hn1 hD
    have hn0 : 0 ≤ n := by rw [hn]; positivity
    have e : (1 - l ^ 2 * n) ^ 2 - 2 * (l ^ 2 * n + 1) * (l * x) + 4 * (l * x) ^ 2
        = l ^ 2 * ((1 - n) ^ 2 - 2 * (n + 1) * x + 4 * x ^ 2)
          + ((1 - l) * (1 - l * n)) * ((1 + l ^ 2 * n) + l * (1 + n - 2 * x)) := by ring
    have hx2 : 0 ≤ 1 + n - 2 * x := by rw [hn]; nlinarith [sq_nonneg (x - 1), sq_nonneg z.im]
    have h3 : 0 ≤ (1 - l) * (1 - l * n) :=
      mul_nonneg (by linarith) (by nlinarith)
    rw [e]
    rcases hl.eq_or_lt with h0 | h0
    · subst h0; norm_num
    · have := mul_pos (pow_pos h0 2) hD
      have h4 : 0 ≤ (1 + l ^ 2 * n) + l * (1 + n - 2 * x) := by positivity
      have := mul_nonneg h3 h4
      linarith
  have hD := hy _ rfl (by
    have := h1'; rw [normSq_apply] at this; simp at this; rw [hzr] at this; nlinarith) (by
    have := h2'; simp only [normSq_apply, pow_two] at this
    simp at this; rw [hzr] at this; nlinarith)
  constructor
  · have e : a • (-1 : ℂ) + l • z + 1 = l * (z + 1) := by
      rw [ha']; simp; ring
    show ‖_‖ < _
    rw [e, norm_mul, norm_real, Real.norm_of_nonneg hl]
    nlinarith [norm_nonneg (z + 1)]
  · show ‖_‖ < ‖_‖
    rw [nsq_lt]
    simp only [normSq_apply, pow_two, ha']
    simp
    rw [hzr]
    nlinarith

end QOU.Transcendental.Observations.QCollatz
