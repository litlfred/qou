import QOU.Transcendental.MathlibExt.StripRecursionN.Defs

/-!
# One widening of the strip

One step of the chain in `StripRecursionN/ExistsExtension.lean`.

Archimedean step: T1 good_widen
-/

set_option autoImplicit false

namespace Complex.StripRecursionN

open Set Filter Topology

/-- After one widening the function is analytic on the wider strip and satisfies the recurrence there. -/
theorem good_widen {n : ℕ} {B : Set ℂ} {β : ℂ → ℂ} {a : ℕ → ℂ → ℂ → ℂ} {l u : ℂ → ℝ} {F : ℂ → ℂ → ℂ} (hn : 0 < n)
    (hB : IsOpen B) (hβ : ∀ b ∈ B, AnalyticAt ℂ β b) (pos : ∀ b ∈ B, 0 < (β b).re)
    (ha : ∀ k ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => a k p.1 p.2) (ζ, b)) (h : Good n B β a l u F) :
    Good n B β a l (fun b => u b + (β b).re) (widen n β a u F) := by
  have n1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have rn : ∀ b ∈ B, (β b).re ≤ n * (β b).re := fun b hb => le_mul_of_one_le_left (pos b hb).le n1
  have sr : ∀ (ζ b : ℂ) (k : ℕ), (ζ + k * β b).re = ζ.re + k * (β b).re := fun ζ b k => by simp
  have sr' : ∀ (ζ b : ℂ) (k : ℕ), (ζ - n * β b + k * β b).re = ζ.re - n * (β b).re + k * (β b).re := fun ζ b k => by simp
  have kn : ∀ b ∈ B, ∀ k ∈ Finset.range n, (k : ℝ) * (β b).re + (β b).re ≤ n * (β b).re := fun b hb k hk => by
    have : (k : ℝ) + 1 ≤ n := by exact_mod_cast Finset.mem_range.1 hk
    nlinarith [pos b hb]
  have right : ∀ ζ, ∀ b ∈ B, l b + n * (β b).re < ζ.re → widen n β a u F ζ b =
      ∑ k ∈ Finset.range n, a k (ζ - n * β b) b * F (ζ - n * β b + k * β b) b := by
    intro ζ b hb h1
    unfold widen
    split_ifs with h2
    · have := h.step (ζ - n * β b) b hb (by simp; linarith) (by simpa using h2)
      rwa [sub_add_cancel] at this
    · rfl
  have cβ : ∀ b ∈ B, ContinuousAt (fun b => (β b).re) b := fun b hb =>
    continuous_re.continuousAt.comp (hβ b hb).continuousAt
  refine ⟨h.contl, fun b hb => (h.contu b hb).add (cβ b hb), fun b hb => ?_, fun ζ b hb h1 h2 => ?_, fun ζ b hb h1 h2 => ?_⟩
  · have := h.wide b hb; have := pos b hb; show _ < u b + _; linarith
  · change ζ.re < u b + (β b).re at h2
    have aβ : AnalyticAt ℂ (fun p : ℂ × ℂ => β p.2) (ζ, b) :=
      AnalyticAt.fun_comp (g := β) (f := fun p : ℂ × ℂ => p.2) (hβ b hb) analyticAt_snd
    have cu : ContinuousAt (fun p : ℂ × ℂ => u p.2) (ζ, b) :=
      ContinuousAt.comp (g := u) (f := fun p : ℂ × ℂ => p.2) (h.contu b hb) continuousAt_snd
    have cl : ContinuousAt (fun p : ℂ × ℂ => l p.2) (ζ, b) :=
      ContinuousAt.comp (g := l) (f := fun p : ℂ × ℂ => p.2) (h.contl b hb) continuousAt_snd
    have cR : ContinuousAt (fun p : ℂ × ℂ => (β p.2).re) (ζ, b) := continuous_re.continuousAt.comp aβ.continuousAt
    have cz : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (ζ, b) := continuous_re.continuousAt.comp continuousAt_fst
    rcases lt_or_ge ζ.re (u b) with h3 | h3
    · refine (h.an ζ b hb h1 h3).congr ?_
      filter_upwards [cz.eventually_lt cu h3] with p hp
      exact (if_pos hp).symm
    · have w := h.wide b hb
      have e0 : AnalyticAt ℂ (fun p : ℂ × ℂ => p.1 - n * β p.2) (ζ, b) := analyticAt_fst.sub (analyticAt_const.mul aβ)
      refine (Finset.analyticAt_fun_sum (f := fun k (p : ℂ × ℂ) => a k (p.1 - n * β p.2) p.2 *
        F (p.1 - n * β p.2 + k * β p.2) p.2) (Finset.range n) fun k hk => ?_).congr ?_
      · have := kn b hb k hk
        have k0 : 0 ≤ (k : ℝ) * (β b).re := mul_nonneg (Nat.cast_nonneg k) (pos b hb).le
        refine (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => a k p.1 p.2) (f := fun p : ℂ × ℂ => (p.1 - n * β p.2, p.2))
          (ha k _ b hb) (e0.prod analyticAt_snd)).fun_mul ?_
        exact AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => F p.1 p.2)
          (f := fun p : ℂ × ℂ => (p.1 - n * β p.2 + k * β p.2, p.2))
          (h.an _ b hb (by rw [sr']; linarith) (by rw [sr']; linarith))
          ((e0.add (analyticAt_const.mul aβ)).prod analyticAt_snd)
      · filter_upwards [(cl.fun_add (cR.const_mul (n : ℝ))).eventually_lt cz (by linarith),
          continuousAt_snd.eventually (hB.mem_nhds hb)] with p h4 h5
        exact (right _ _ h5 h4).symm
  · change ζ.re + n * (β b).re < u b + (β b).re at h2
    rw [right _ b hb (by rw [sr]; linarith), add_sub_cancel_right]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [widen, if_pos (by rw [sr]; linarith [kn b hb k hk])]

end Complex.StripRecursionN
