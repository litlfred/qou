import QOU.Transcendental.MathlibExt.StripRecursionN.RightExtension

/-!
# Extension from a strip by a recurrence of order n

One step of the chain in `StripRecursionN/ExistsExtension.lean`.

Archimedean step: T1 exists_extension
-/

set_option autoImplicit false

namespace Complex.StripRecursionN

open Set Filter Topology

/-- **A function on a strip with a recurrence of order `n` extends to all `ζ`**, if the coefficient of the lowest term is
a constant `σ ≠ 0`. -/
theorem exists_extension {n : ℕ} {B : Set ℂ} {β : ℂ → ℂ} {a : ℕ → ℂ → ℂ → ℂ} {l u : ℂ → ℝ} {F : ℂ → ℂ → ℂ} {σ : ℂ}
    (hn : 0 < n) (hσ : σ ≠ 0) (h0 : ∀ ζ b, a 0 ζ b = σ) (hB : IsOpen B) (hβ : ∀ b ∈ B, AnalyticAt ℂ β b)
    (pos : ∀ b ∈ B, 0 < (β b).re) (ha : ∀ k ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => a k p.1 p.2) (ζ, b))
    (h : Good n B β a l u F) :
    ∃ G : ℂ → ℂ → ℂ, (∀ ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)) ∧
      ∀ ζ, ∀ b ∈ B, l b < ζ.re → ζ.re < u b → G ζ b = F ζ b := by
  obtain ⟨G, aG, eG⟩ := right_extension hn hB hβ pos ha h
  -- the reflected recurrence
  let a' : ℕ → ℂ → ℂ → ℂ := fun k ζ b => if k = 0 then σ⁻¹ else -σ⁻¹ * a (n - k) (-ζ - n * β b) b
  have aβ : ∀ ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => β p.2) (ζ, b) := fun ζ b hb =>
    AnalyticAt.fun_comp (g := β) (f := fun p : ℂ × ℂ => p.2) (hβ b hb) analyticAt_snd
  have ha' : ∀ k ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => a' k p.1 p.2) (ζ, b) := fun k ζ b hb => by
    rcases eq_or_ne k 0 with hk | hk
    · simp only [a', hk, if_true]; exact analyticAt_const
    · simp only [a', hk, if_false]
      exact analyticAt_const.fun_mul (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => a (n - k) p.1 p.2)
        (f := fun p : ℂ × ℂ => (-p.1 - n * β p.2, p.2)) (ha (n - k) _ b hb)
        ((analyticAt_fst.neg.sub (analyticAt_const.mul (aβ ζ b hb))).prod analyticAt_snd))
  have h' : Good n B β a' (fun b => -u b) (fun b => -l b) (fun ζ b => F (-ζ) b) := by
    refine ⟨fun b hb => (h.contu b hb).neg, fun b hb => (h.contl b hb).neg, fun b hb => ?_, fun ζ b hb h1 h2 => ?_,
      fun ζ b hb h1 h2 => ?_⟩
    · have := h.wide b hb; show -u b + _ < -l b; linarith
    · exact AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => F p.1 p.2) (f := fun p : ℂ × ℂ => (-p.1, p.2))
        (h.an (-ζ) b hb (by rw [neg_re]; linarith) (by rw [neg_re]; linarith)) (analyticAt_fst.neg.prod analyticAt_snd)
    · have s := h.step (-ζ - n * β b) b hb (by simp; linarith) (by simp; linarith)
      obtain ⟨N, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
      rw [Finset.sum_range_succ', h0] at s
      simp only [Nat.cast_zero, zero_mul, add_zero, sub_add_cancel] at s
      rw [Finset.sum_range_succ', ← Finset.sum_range_reflect]
      simp only [Nat.cast_zero, zero_mul, add_zero, a', if_true, Nat.succ_ne_zero, if_false]
      have t : ∀ j ∈ Finset.range N, -σ⁻¹ * a (N.succ - (N - 1 - j + 1)) (-ζ - (N.succ : ℕ) * β b) b *
            F (-(ζ + ((N - 1 - j + 1 : ℕ) : ℂ) * β b)) b =
          -σ⁻¹ * (a (j + 1) (-ζ - (N.succ : ℕ) * β b) b * F (-ζ - (N.succ : ℕ) * β b + ((j + 1 : ℕ) : ℂ) * β b) b) := by
        intro j hj
        have hj := Finset.mem_range.1 hj
        have c : ((N - 1 - j + 1 : ℕ) : ℂ) = N - j := by
          rw [show N - 1 - j + 1 = N - j by omega, Nat.cast_sub hj.le]
        rw [show N.succ - (N - 1 - j + 1) = j + 1 by omega, c, mul_assoc]
        congr 3
        push_cast; ring
      rw [Finset.sum_congr rfl t, ← Finset.mul_sum, s]
      rw [show -(ζ + ((N.succ : ℕ) : ℂ) * β b) = -ζ - (N.succ : ℕ) * β b by ring, mul_add, neg_mul, ← mul_assoc σ⁻¹ σ,
        inv_mul_cancel₀ hσ]
      ring
  obtain ⟨H, aH, eH⟩ := right_extension hn hB hβ pos ha' h'
  refine ⟨fun ζ b => if ζ.re < u b then H (-ζ) b else G ζ b, fun ζ b hb => ?_, fun ζ b hb h1 h2 => ?_⟩
  · have cu : ContinuousAt (fun p : ℂ × ℂ => u p.2) (ζ, b) :=
      ContinuousAt.comp (g := u) (f := fun p : ℂ × ℂ => p.2) (h.contu b hb) continuousAt_snd
    have cl : ContinuousAt (fun p : ℂ × ℂ => l p.2) (ζ, b) :=
      ContinuousAt.comp (g := l) (f := fun p : ℂ × ℂ => p.2) (h.contl b hb) continuousAt_snd
    have cz : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (ζ, b) := continuous_re.continuousAt.comp continuousAt_fst
    rcases lt_or_ge ζ.re (u b) with h1 | h1
    · refine (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => H p.1 p.2) (f := fun p : ℂ × ℂ => (-p.1, p.2))
        (aH (-ζ) b hb (by simpa using h1)) (analyticAt_fst.neg.prod analyticAt_snd)).congr ?_
      filter_upwards [cz.eventually_lt cu h1] with p hp
      exact (if_pos hp).symm
    · have w := h.wide b hb
      have := mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (pos b hb).le
      have h2 : l b < ζ.re := by linarith
      refine (aG ζ b hb h2).congr ?_
      filter_upwards [cl.eventually_lt cz h2, continuousAt_snd.eventually (hB.mem_nhds hb)] with p h3 h4
      split_ifs with h5
      · rw [eH _ _ h4 (by rw [neg_re]; exact neg_lt_neg h3), neg_neg, eG _ _ h4 h5]
      · rfl
  · simp only [h2, if_true]
    rw [eH _ b hb (by rw [neg_re]; exact neg_lt_neg h1), neg_neg]

end Complex.StripRecursionN
