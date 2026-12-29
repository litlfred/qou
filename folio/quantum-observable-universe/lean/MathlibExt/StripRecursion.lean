import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.Linear

/-!
# Extension from a strip by a three-term recurrence

A function `F(ζ, b)`, analytic for `|Re ζ| < W(b)`, with `F(ζ + β) + F(ζ − β) = c(ζ) F(ζ)` wherever
the three points lie in the strip, extends to an analytic function of all `ζ`, provided the step
`β(b)` satisfies `0 < Re β(b) < W(b)`.

*Why.* Solving the recurrence for the outermost value defines `F` on a strip wider by `Re β`. The new
formula agrees with the old function where both make sense, so the result is analytic across the old
edge, and the recurrence holds on the new strip. Each point is reached after finitely many steps,
uniformly near a given `(ζ, b)`.
-/

set_option autoImplicit false

namespace Complex.StripRecursion

open Set Filter Topology

noncomputable section

/-- One widening of the strip `|Re ζ| < W`. -/
def widen (β : ℂ → ℂ) (c : ℂ → ℂ → ℂ) (W : ℂ → ℝ) (F : ℂ → ℂ → ℂ) (ζ b : ℂ) : ℂ :=
  if |ζ.re| < W b then F ζ b
  else if 0 < ζ.re then c (ζ - β b) b * F (ζ - β b) b - F (ζ - 2 * β b) b
  else c (ζ + β b) b * F (ζ + β b) b - F (ζ + 2 * β b) b

/-- The data of the recurrence on the strip `|Re ζ| < W`. -/
structure Good (B : Set ℂ) (β : ℂ → ℂ) (c : ℂ → ℂ → ℂ) (W : ℂ → ℝ) (F : ℂ → ℂ → ℂ) : Prop where
  cont : ∀ b ∈ B, ContinuousAt W b
  wide : ∀ b ∈ B, (β b).re < W b
  an : ∀ ζ, ∀ b ∈ B, |ζ.re| < W b → AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2) (ζ, b)
  step : ∀ ζ, ∀ b ∈ B, |ζ.re| + (β b).re < W b →
    F (ζ + β b) b + F (ζ - β b) b = c ζ b * F ζ b

variable {B : Set ℂ} {β : ℂ → ℂ} {c : ℂ → ℂ → ℂ} {W : ℂ → ℝ} {F : ℂ → ℂ → ℂ}

theorem good_widen (hB : IsOpen B) (hβ : ∀ b ∈ B, AnalyticAt ℂ β b)
    (pos : ∀ b ∈ B, 0 < (β b).re)
    (hc : ∀ ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => c p.1 p.2) (ζ, b)) (h : Good B β c W F) :
    Good B β c (fun b => W b + (β b).re) (widen β c W F) := by
  have right : ∀ ζ, ∀ b ∈ B, (β b).re ≤ ζ.re →
      widen β c W F ζ b = c (ζ - β b) b * F (ζ - β b) b - F (ζ - 2 * β b) b := by
    intro ζ b hb h1
    have hp := pos b hb
    unfold widen
    split_ifs with h2 h3
    · have := h.step (ζ - β b) b hb (by
        rw [sub_re, abs_of_nonneg (by linarith)]
        linarith [(abs_lt.1 h2).2])
      rw [sub_add_cancel, sub_sub, ← two_mul] at this
      linear_combination this
    · rfl
    · exact absurd (hp.trans_le h1) h3
  have left : ∀ ζ, ∀ b ∈ B, ζ.re ≤ -(β b).re →
      widen β c W F ζ b = c (ζ + β b) b * F (ζ + β b) b - F (ζ + 2 * β b) b := by
    intro ζ b hb h1
    have hp := pos b hb
    unfold widen
    split_ifs with h2 h3
    · have := h.step (ζ + β b) b hb (by
        rw [add_re, abs_of_nonpos (by linarith)]
        linarith [(abs_lt.1 h2).1])
      rw [add_sub_cancel_right, add_assoc, ← two_mul] at this
      linear_combination this
    · linarith
    · rfl
  have inner : ∀ ζ b, |ζ.re| < W b → widen β c W F ζ b = F ζ b := fun ζ b h1 => if_pos h1
  have cβ : ∀ b ∈ B, ContinuousAt (fun b => (β b).re) b := fun b hb =>
    continuous_re.continuousAt.comp (hβ b hb).continuousAt
  have evB : ∀ ζ, ∀ b ∈ B, ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ, b), p.2 ∈ B := fun ζ b hb =>
    continuousAt_snd.eventually (hB.mem_nhds hb)
  refine ⟨fun b hb => (h.cont b hb).add (cβ b hb), fun b hb => ?_, ?_, ?_⟩
  · have := h.wide b hb; have := pos b hb; show _ < W b + _; linarith
  · intro ζ b hb h1
    have hp := pos b hb
    have hw := h.wide b hb
    have aβ : AnalyticAt ℂ (fun p : ℂ × ℂ => β p.2) (ζ, b) :=
      AnalyticAt.comp (g := β) (f := fun p : ℂ × ℂ => p.2) (hβ b hb) analyticAt_snd
    have cW : ContinuousAt (fun p : ℂ × ℂ => W p.2) (ζ, b) :=
      ContinuousAt.comp (g := W) (f := fun p : ℂ × ℂ => p.2) (h.cont b hb) continuousAt_snd
    have cR : ContinuousAt (fun p : ℂ × ℂ => (β p.2).re) (ζ, b) :=
      continuous_re.continuousAt.comp aβ.continuousAt
    have cz : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (ζ, b) :=
      continuous_re.continuousAt.comp continuousAt_fst
    have shift : ∀ s : ℂ, |(ζ + s * β b).re| < W b →
        AnalyticAt ℂ (fun p : ℂ × ℂ => F (p.1 + s * β p.2) p.2) (ζ, b) := fun s hs =>
      AnalyticAt.comp (g := fun p : ℂ × ℂ => F p.1 p.2)
        (f := fun p : ℂ × ℂ => (p.1 + s * β p.2, p.2)) (h.an _ b hb hs)
        ((analyticAt_fst.add (analyticAt_const.mul aβ)).prod analyticAt_snd)
    have shiftc : ∀ s : ℂ, AnalyticAt ℂ (fun p : ℂ × ℂ => c (p.1 + s * β p.2) p.2) (ζ, b) := fun s =>
      AnalyticAt.comp (g := fun p : ℂ × ℂ => c p.1 p.2)
        (f := fun p : ℂ × ℂ => (p.1 + s * β p.2, p.2)) (hc _ b hb)
        ((analyticAt_fst.add (analyticAt_const.mul aβ)).prod analyticAt_snd)
    change |ζ.re| < W b + (β b).re at h1
    rcases lt_or_ge |ζ.re| (W b) with h2 | h2
    · refine (h.an ζ b hb h2).congr ?_
      filter_upwards [(cz.abs).eventually_lt cW h2] with p hp'
      exact (inner _ _ hp').symm
    rcases le_abs.1 h2 with h3 | h3
    · have hz : |ζ.re| = ζ.re := abs_of_pos (by linarith)
      have e1 := shift (-1) (by simp; rw [abs_lt]; constructor <;> linarith)
      have e2 := shift (-2) (by simp; rw [abs_lt]; constructor <;> linarith)
      refine (((shiftc (-1)).mul e1).sub e2).congr ?_
      filter_upwards [cR.eventually_lt cz (by linarith : (β b).re < ζ.re), evB ζ b hb]
        with p h4 h5
      rw [right _ _ h5 h4.le]
      simp only [Pi.sub_apply, Pi.mul_apply, neg_mul, one_mul, ← sub_eq_add_neg]
    · have hz : |ζ.re| = -ζ.re := abs_of_neg (by linarith)
      have e1 := shift 1 (by simp; rw [abs_lt]; constructor <;> linarith)
      have e2 := shift 2 (by simp; rw [abs_lt]; constructor <;> linarith)
      refine (((shiftc 1).mul e1).sub e2).congr ?_
      filter_upwards [cz.eventually_lt cR.neg (by linarith : ζ.re < -(β b).re), evB ζ b hb]
        with p h4 h5
      rw [left _ _ h5 h4.le]
      simp only [Pi.sub_apply, Pi.mul_apply, one_mul]
  · intro ζ b hb h1
    have hp := pos b hb
    have hw := h.wide b hb
    have h2 : |ζ.re| < W b := by linarith
    have h2' := abs_lt.1 h2
    rw [inner ζ b h2]
    rcases lt_or_ge (|ζ.re| + (β b).re) (W b) with h3 | h3
    · have h3' := abs_lt.1 (show |ζ.re| < W b - (β b).re by linarith)
      rw [inner _ b (by rw [add_re, abs_lt]; constructor <;> linarith),
        inner _ b (by rw [sub_re, abs_lt]; constructor <;> linarith)]
      exact h.step ζ b hb h3
    rcases le_total 0 ζ.re with h4 | h4
    · rw [abs_of_nonneg h4] at h3
      rw [inner (ζ - β b) b (by rw [sub_re, abs_lt]; constructor <;> linarith),
        right _ b hb (by rw [add_re]; linarith), add_sub_cancel_right, two_mul, add_sub_add_right_eq_sub]
      ring
    · rw [abs_of_nonpos h4] at h3
      rw [inner (ζ + β b) b (by rw [add_re, abs_lt]; constructor <;> linarith),
        left _ b hb (by rw [sub_re]; linarith), sub_add_cancel,
        show ζ - β b + 2 * β b = ζ + β b by ring]
      ring

/-- The strip after `n` widenings, with the function on it. -/
def iter (β : ℂ → ℂ) (c : ℂ → ℂ → ℂ) (W : ℂ → ℝ) (F : ℂ → ℂ → ℂ) : ℕ → ℂ → ℂ → ℂ
  | 0 => F
  | n + 1 => widen β c (fun b => W b + n * (β b).re) (iter β c W F n)

/-- **Extension to all `ζ`.** -/
theorem exists_extension (hB : IsOpen B) (hβ : ∀ b ∈ B, AnalyticAt ℂ β b)
    (pos : ∀ b ∈ B, 0 < (β b).re)
    (hc : ∀ ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => c p.1 p.2) (ζ, b)) (h : Good B β c W F) :
    ∃ G : ℂ → ℂ → ℂ, (∀ ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)) ∧
      ∀ ζ, ∀ b ∈ B, |ζ.re| < W b → G ζ b = F ζ b := by
  have hg : ∀ n : ℕ, Good B β c (fun b => W b + n * (β b).re) (iter β c W F n) := by
    intro n
    induction n with
    | zero => simpa [iter] using h
    | succ n ih =>
      have := good_widen hB hβ pos hc ih
      have e : (fun b => W b + n * (β b).re + (β b).re) =
          fun b => W b + (n + 1 : ℕ) * (β b).re := by funext b; push_cast; ring
      simpa only [e, iter] using this
  have stab : ∀ n k : ℕ, ∀ ζ : ℂ, ∀ b ∈ B, |ζ.re| < W b + n * (β b).re →
      iter β c W F (n + k) ζ b = iter β c W F n ζ b := by
    intro n k ζ b hb h1
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [← ih]
      refine if_pos (h1.trans_le ?_)
      have := pos b hb
      have h2 := mul_nonneg (Nat.cast_nonneg (α := ℝ) k) this.le
      show W b + n * (β b).re ≤ W b + ((n + k : ℕ) : ℝ) * (β b).re
      push_cast; linarith
  have reach : ∀ ζ : ℂ, ∀ b ∈ B, ∃ n : ℕ, |ζ.re| < W b + n * (β b).re := by
    intro ζ b hb
    obtain ⟨n, hn⟩ := exists_nat_gt ((|ζ.re| - W b) / (β b).re)
    exact ⟨n, by have := (div_lt_iff₀ (pos b hb)).1 hn; linarith⟩
  let G : ℂ → ℂ → ℂ := fun ζ b => iter β c W F (sInf {n : ℕ | |ζ.re| < W b + n * (β b).re}) ζ b
  have hG : ∀ n : ℕ, ∀ ζ : ℂ, ∀ b ∈ B, |ζ.re| < W b + n * (β b).re → G ζ b = iter β c W F n ζ b := by
    intro n ζ b hb h1
    have m1 : |ζ.re| < W b + (sInf {n : ℕ | |ζ.re| < W b + n * (β b).re} : ℕ) * (β b).re :=
      Nat.sInf_mem (s := {n : ℕ | |ζ.re| < W b + n * (β b).re}) ⟨n, h1⟩
    have m2 : sInf {n : ℕ | |ζ.re| < W b + n * (β b).re} ≤ n := Nat.sInf_le h1
    have := stab _ (n - sInf {n : ℕ | |ζ.re| < W b + n * (β b).re}) ζ b hb m1
    rw [Nat.add_sub_cancel' m2] at this
    exact this.symm
  refine ⟨G, fun ζ b hb => ?_, fun ζ b hb h1 => hG 0 ζ b hb (by simpa using h1)⟩
  obtain ⟨n, hn⟩ := reach ζ b hb
  refine ((hg n).an ζ b hb hn).congr ?_
  have c1 : ContinuousAt (fun p : ℂ × ℂ => W p.2 + n * (β p.2).re) (ζ, b) :=
    ContinuousAt.comp (g := fun b => W b + n * (β b).re) (f := fun p : ℂ × ℂ => p.2)
      ((hg n).cont b hb) continuousAt_snd
  have c2 : ContinuousAt (fun p : ℂ × ℂ => |p.1.re|) (ζ, b) := by fun_prop
  filter_upwards [c2.eventually_lt c1 hn, continuousAt_snd.eventually (hB.mem_nhds hb)] with p h1 h2
  exact (hG n _ _ h2 h1).symm

end

end Complex.StripRecursion
