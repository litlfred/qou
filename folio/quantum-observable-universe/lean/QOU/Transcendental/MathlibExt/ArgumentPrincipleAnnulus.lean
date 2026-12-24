import QOU.Transcendental.MathlibExt.ArgumentPrinciple
import QOU.Transcendental.MathlibExt.ArgumentPrinciple.EntireZeroCount

/-!
# ArgumentPrincipleAnnulus — the argument principle on an annulus

Step 2 of the annulus route to Liouville's third theorem (bean `qou-z4jb`).
`argument_principle_annulus` counts zeros minus poles, with integer orders, of a
function meromorphic on the closed annulus `r ≤ ‖z‖ ≤ R` as the difference of
the outer and inner circle integrals of `f'/f`, divided by `2πi`.

It generalises two things already in the corpus: the disc version
`ArgumentPrinciple.argument_principle` (same factorisation proof),
and the `ℕ`-multiplicity annulus lemmas in `QOU.QBeta.C1ConnectionPoles`, which
handle zeros only. Poles are needed for elliptic functions. Two small supporting
facts are proved here: the closed annulus is connected, and every point of a
boundary circle is an accumulation point of the annulus. Sorry-free.

Archimedean step: T3 `accPt_of_sphere_subset`. The remaining 1 statement(s) of this file are one per module in the `ArgumentPrincipleAnnulus/` chain; import `QOU.Transcendental.MathlibExt.ArgumentPrincipleAnnulus.ArgumentPrincipleAnnulus` for all of them.

-/

open Filter Topology Complex Metric

namespace ArgumentPrincipleAnnulus

/-- The closed annulus `r ≤ ‖z‖ ≤ R` (centre `0`). -/
def closedAnnulus (r R : ℝ) : Set ℂ := closedBall (0 : ℂ) R \ ball (0 : ℂ) r

theorem mem_closedAnnulus {r R : ℝ} {z : ℂ} :
    z ∈ closedAnnulus r R ↔ r ≤ ‖z‖ ∧ ‖z‖ ≤ R := by
  simp [closedAnnulus, mem_closedBall, mem_ball, dist_zero_right, and_comm]

theorem isCompact_closedAnnulus (r R : ℝ) : IsCompact (closedAnnulus r R) :=
  (isCompact_closedBall _ _).diff isOpen_ball

/-- The closed annulus is the image of `[r, R] × ℝ` under `(s, θ) ↦ s·e^{iθ}`,
hence connected. -/
theorem isConnected_closedAnnulus {r R : ℝ} (hr : 0 < r) (hrR : r ≤ R) :
    IsConnected (closedAnnulus r R) := by
  have hc : IsConnected (Set.Icc r R ×ˢ (Set.univ : Set ℝ)) :=
    (isConnected_Icc hrR).prod isConnected_univ
  have himg : (fun p : ℝ × ℝ => (p.1 : ℂ) * exp (p.2 * I)) ''
      (Set.Icc r R ×ˢ Set.univ) = closedAnnulus r R := by
    ext z
    constructor
    · rintro ⟨⟨s, θ⟩, ⟨⟨hs1, hs2⟩, -⟩, rfl⟩
      rw [mem_closedAnnulus, norm_mul, norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
        Real.norm_eq_abs, abs_of_pos (lt_of_lt_of_le hr hs1)]
      exact ⟨hs1, hs2⟩
    · intro hz
      rw [mem_closedAnnulus] at hz
      exact ⟨⟨‖z‖, arg z⟩, ⟨hz, trivial⟩, by simp⟩
  rw [← himg]
  exact hc.image _ (by fun_prop)

/-- Every point of a circle of positive radius is an accumulation point of any
set containing that circle (rotate it by a small angle). -/
theorem accPt_of_sphere_subset {ρ : ℝ} (hρ : 0 < ρ) {K : Set ℂ}
    (hK : sphere (0 : ℂ) ρ ⊆ K) {z : ℂ} (hz : ‖z‖ = ρ) : AccPt z (𝓟 K) := by
  rw [accPt_iff_frequently]
  have hz0 : z ≠ 0 := by
    intro h; rw [h, norm_zero] at hz; linarith
  set φ : ℝ → ℂ := fun θ => z * exp (θ * I) with hφ
  have hT : Tendsto φ (𝓝[≠] (0 : ℝ)) (𝓝 z) := by
    have : Continuous φ := by fun_prop
    have h0 : φ 0 = z := by simp [hφ]
    exact (h0 ▸ this.tendsto 0).mono_left nhdsWithin_le_nhds
  apply hT.frequently
  apply Eventually.frequently
  have hball : ∀ᶠ θ in 𝓝[≠] (0 : ℝ), θ ∈ Set.Ioo (-1 : ℝ) 1 :=
    nhdsWithin_le_nhds (Ioo_mem_nhds (by norm_num) (by norm_num))
  filter_upwards [hball, self_mem_nhdsWithin] with θ hθ hθ0
  refine ⟨?_, hK ?_⟩
  · intro h
    have h1 : exp (θ * I) = 1 := by
      have := congrArg (fun w => w / z) h
      simpa [hφ, hz0] using this
    obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp h1
    have hre : θ = n * (2 * Real.pi) := by
      have := congrArg Complex.im hn
      simpa using this
    have hn0 : n = 0 := by
      have hpi : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
      rcases lt_trichotomy n 0 with h | h | h
      · have : (n : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt h
        nlinarith [hθ.1]
      · exact h
      · have : (1 : ℝ) ≤ n := by exact_mod_cast h
        nlinarith [hθ.2]
    exact hθ0 (by rw [hre, hn0]; simp)
  · rw [mem_sphere, dist_zero_right, hφ, norm_mul, norm_exp_ofReal_mul_I, mul_one, hz]


end ArgumentPrincipleAnnulus
