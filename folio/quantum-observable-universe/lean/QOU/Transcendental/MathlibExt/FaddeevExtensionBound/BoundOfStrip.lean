import QOU.Transcendental.MathlibExt.FaddeevStateIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd

/-!
# `FaddeevExtensionBound`, step 4 of 6: `bound_of_strip`

One archimedean step per module; the overview is in `FaddeevExtensionBound.lean`.

Archimedean step: T2 bound_of_strip
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- A bound on the basic strip moves to the right along `φ(w + b) = (1 − e^{±2πi b w}) φ(w)`. -/
theorem bound_of_strip {φ : ℂ → ℂ → ℂ} {b₀ : ℂ} (hb : 0 < b₀.re) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
    (hφ : ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, 0 < w.re →
      φ b (w + b) = (1 - exp (σ * (2 * Real.pi * I * (b * w)))) * φ b w)
    (hs : ∀ δ > 0, ∀ Y : ℝ, ∃ C, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, δ ≤ w.re → w.re + δ ≤ b.re + b⁻¹.re →
      -Y ≤ σ * w.im → ‖φ b w‖ ≤ C) {x₀ : ℝ} (hx : 0 < x₀) (x₁ Y : ℝ) :
    ∃ C, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, x₀ ≤ w.re → w.re ≤ x₁ → -Y ≤ σ * w.im → ‖φ b w‖ ≤ C := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b₀⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  set r := b₀.re
  set r' := b₀⁻¹.re
  obtain ⟨ε, hε, hε1, hε2⟩ : ∃ ε > 0, 8 * ε ≤ r ∧ 8 * ε ≤ r' :=
    ⟨min r r' / 8, by positivity, by linarith [min_le_left r r'], by linarith [min_le_right r r']⟩
  set δ := min x₀ ε
  have hδ : 0 < δ := lt_min hx hε
  have hδ1 : δ ≤ ε := min_le_right _ _
  have near : ∀ᶠ b in 𝓝 b₀, |b.re - r| < ε ∧ |b⁻¹.re - r'| < ε ∧ |b.im - b₀.im| < 1 := by
    have c1 : ContinuousAt (fun b : ℂ => b.re) b₀ := continuous_re.continuousAt
    have c2 : ContinuousAt (fun b : ℂ => b⁻¹.re) b₀ :=
      continuous_re.continuousAt.comp (continuousAt_inv₀ hb0)
    have c3 : ContinuousAt (fun b : ℂ => b.im) b₀ := continuous_im.continuousAt
    filter_upwards [c1.eventually (Metric.ball_mem_nhds _ hε), c2.eventually (Metric.ball_mem_nhds _ hε),
      c3.eventually (Metric.ball_mem_nhds _ one_pos)] with b h1 h2 h3
    exact ⟨h1, h2, h3⟩
  have key : ∀ n : ℕ, ∀ Y : ℝ, 0 ≤ Y → ∃ C, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, δ ≤ w.re →
      w.re ≤ r + r' - 3 * ε + n * (r / 2) → -Y ≤ σ * w.im → ‖φ b w‖ ≤ C := by
    intro n
    induction n with
    | zero =>
      intro Y _
      obtain ⟨C, hC⟩ := hs δ hδ Y
      refine ⟨C, ?_⟩
      filter_upwards [hC, near] with b hC hn w h1 h2 h3
      have n1 := abs_lt.1 hn.1
      have n2 := abs_lt.1 hn.2.1
      refine hC w h1 ?_ h3
      push_cast at h2
      linarith
    | succ n ih =>
      intro Y hY
      set L := |b₀.im| + 1
      have hL : 0 < L := by positivity
      set X := r + r' - 3 * ε + n * (r / 2)
      have hX : 0 ≤ X := by
        have : 0 ≤ (n : ℝ) * (r / 2) := by positivity
        simp only [X]; linarith
      obtain ⟨C, hC⟩ := ih (Y + L) (by positivity)
      set K := 1 + Real.exp (2 * Real.pi * (2 * r * (Y + L) + L * X))
      have hK : 1 ≤ K := by simp only [K]; linarith [Real.exp_pos (2 * Real.pi * (2 * r * (Y + L) + L * X))]
      refine ⟨K * max C 0, ?_⟩
      filter_upwards [hC, near, hφ] with b hC hn hφ w h1 h2 h3
      have n1 := abs_lt.1 hn.1
      have n3 := abs_lt.1 hn.2.2
      have hbL : |b.im| ≤ L := by
        have := abs_sub_abs_le_abs_sub b.im b₀.im
        simp only [L]; linarith [hn.2.2]
      have hbL' := abs_le.1 hbL
      have hm : 0 ≤ max C 0 := le_max_right _ _
      rcases le_or_gt w.re X with hw | hw
      · refine (hC w h1 hw (by linarith)).trans ((le_max_left C 0).trans ?_)
        exact le_mul_of_one_le_left hm hK
      · have e1 : (w - b).re = w.re - b.re := sub_re _ _
        have e2 : (w - b).im = w.im - b.im := sub_im _ _
        push_cast at h2
        have l1 : δ ≤ (w - b).re := by
          have : 0 ≤ (n : ℝ) * (r / 2) := by positivity
          simp only [X] at hw; rw [e1]; linarith
        have l2 : (w - b).re ≤ X := by simp only [X]; rw [e1]; linarith
        have l3 : -(Y + L) ≤ σ * (w - b).im := by
          rw [e2]; rcases hσ with rfl | rfl <;> linarith
        have h := hφ (w - b) (hδ.trans_le l1)
        rw [sub_add_cancel] at h
        rw [h, norm_mul]
        refine mul_le_mul ?_ ((hC _ l1 l2 l3).trans (le_max_left _ _)) (norm_nonneg _) (by linarith)
        refine (norm_sub_le _ _).trans ?_
        rw [norm_one, norm_exp]
        refine add_le_add_right (Real.exp_le_exp.2 ?_) 1
        have hre : (σ * (2 * Real.pi * I * (b * (w - b)))).re =
            2 * Real.pi * (b.re * -(σ * (w - b).im) + -(σ * b.im) * (w - b).re) := by
          simp; ring
        rw [hre]
        have hb1 : 0 < b.re := by linarith
        have hs1 : -(σ * b.im) ≤ L := by rcases hσ with rfl | rfl <;> linarith
        have p1 : b.re * -(σ * (w - b).im) ≤ 2 * r * (Y + L) := by
          refine (mul_le_mul_of_nonneg_left (by linarith : -(σ * (w - b).im) ≤ Y + L) hb1.le).trans ?_
          exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
        have p2 : -(σ * b.im) * (w - b).re ≤ L * X :=
          (mul_le_mul_of_nonneg_right hs1 (hδ.le.trans l1)).trans
            (mul_le_mul_of_nonneg_left l2 hL.le)
        have := Real.pi_pos
        gcongr
  obtain ⟨n, hn⟩ := exists_nat_gt (x₁ / (r / 2))
  have hn' : x₁ ≤ n * (r / 2) := by rw [div_lt_iff₀ (by positivity)] at hn; exact hn.le
  obtain ⟨C, hC⟩ := key n |Y| (abs_nonneg _)
  refine ⟨C, hC.mono fun b hC w h1 h2 h3 => hC w ((min_le_left _ _).trans h1) ?_ ?_⟩
  · linarith
  · linarith [le_abs_self Y]

end Complex.Faddeev
