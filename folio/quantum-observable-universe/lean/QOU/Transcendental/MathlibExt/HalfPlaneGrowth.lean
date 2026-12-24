import QOU.Transcendental.MathlibExt.HalfPlaneGrowth.ExistsLogBounded
import QOU.Transcendental.MathlibExt.HalfPlaneGrowth.NormLogLe
import QOU.Transcendental.MathlibExt.HalfPlaneGrowth.NormLogLeRpow
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# Growth of a zero-free holomorphic function on a half-plane

Let `Z` have no zeros on `Re s > r`, grow at most polynomially in `|Im s|` and be close to `1`
far to the right. Then `Z` and `1/Z` are `O(|t|^ε)` for every `ε > 0`. This is the step from
the Riemann hypothesis to the Lindelöf hypothesis, for any such function.

Bean qou-pddf.

Archimedean step: T2 norm_le_and_inv_le
-/

set_option autoImplicit false

namespace HalfPlaneGrowth

open Filter Topology Set Complex Metric

/-- **Zero-free and of polynomial growth implies subpolynomial growth, both ways.** Let `Z` be
holomorphic without zeros on `Re s > r`, of polynomial growth in `|Im s|` on each closed
half-plane inside, and within `1/2` of `1` far to the right. Then `Z` and `1/Z` are
`O(|t|^ε)` on each closed half-plane inside, for every `ε > 0`. -/
theorem norm_le_and_inv_le {Z : ℂ → ℂ} {r σ₁ : ℝ}
    (hZ : DifferentiableOn ℂ Z {s | r < s.re}) (h0 : ∀ s : ℂ, r < s.re → Z s ≠ 0)
    (hpoly : ∀ σ, r < σ → ∃ C A : ℝ, ∀ s : ℂ, σ ≤ s.re → ‖Z s‖ ≤ C * (1 + |s.im|) ^ A)
    (h1 : ∀ s : ℂ, σ₁ < s.re → ‖Z s - 1‖ ≤ 1 / 2) {σ ε : ℝ} (hσ : r < σ) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ s : ℂ, σ ≤ s.re →
      ‖Z s‖ ≤ C * (1 + |s.im|) ^ ε ∧ ‖(Z s)⁻¹‖ ≤ C * (1 + |s.im|) ^ ε := by
  set σ₂ := max σ₁ σ
  have h2 : r ≤ σ₂ := hσ.le.trans (le_max_right _ _)
  obtain ⟨L, hL, hexp, hb⟩ := exists_log_bounded (σ₁ := σ₂) h2 hZ h0
    fun s hs => h1 s ((le_max_left _ _).trans_lt hs)
  obtain ⟨B, p, hp, hB, hBp⟩ := norm_log_le_rpow hσ (le_max_right σ₁ σ) hL hb
    fun σ hσ => norm_log_le h2 hL hexp hb hpoly hσ
  obtain ⟨D, hD⟩ : ∃ D : ℝ, ∀ x : ℝ, 1 ≤ x → B * x ^ p ≤ ε * x + D := by
    have := (tendsto_rpow_neg_atTop (sub_pos.2 hp)).eventually_le_const
      (u := ε / (B + 1)) (by positivity)
    obtain ⟨X, hX⟩ := eventually_atTop.1 (this.and (eventually_ge_atTop 1))
    refine ⟨B * (max X 1) ^ max p 0, fun x hx => ?_⟩
    rcases le_total X x with h | h
    · have h3 := (hX x h).1
      rw [neg_sub, Real.rpow_sub_one (by positivity), div_le_div_iff₀ (by positivity)
        (by positivity)] at h3
      have h4 : 0 ≤ x ^ p := by positivity
      have h5 : 0 ≤ B * (max X 1) ^ max p 0 := by positivity
      nlinarith
    · have h6 : x ^ p ≤ (max X 1) ^ max p 0 :=
        (Real.rpow_le_rpow_of_exponent_le hx (le_max_left _ _)).trans
          (Real.rpow_le_rpow (by linarith) (h.trans (le_max_left _ _)) (le_max_right _ _))
      nlinarith [mul_le_mul_of_nonneg_left h6 hB, mul_nonneg hε.le (by linarith : 0 ≤ x)]
  refine ⟨Real.exp (ε + D), fun s hs => ?_⟩
  have hs' : r < s.re := hσ.trans_le hs
  have hpos : 0 < 1 + |s.im| := by positivity
  have hn : ‖L s‖ ≤ ε * (1 + Real.log (1 + |s.im|)) + D := (hBp s hs).trans
    (hD _ (by linarith [Real.log_nonneg (by linarith [abs_nonneg s.im] : 1 ≤ 1 + |s.im|)]))
  have e : Real.exp (ε + D) * (1 + |s.im|) ^ ε
      = Real.exp (ε * (1 + Real.log (1 + |s.im|)) + D) := by
    rw [Real.rpow_def_of_pos hpos, ← Real.exp_add]; ring_nf
  have hre := abs_le.1 (abs_re_le_norm (L s))
  rw [e, ← hexp s hs', ← exp_neg, norm_exp, norm_exp, neg_re]
  exact ⟨Real.exp_le_exp.2 (by linarith), Real.exp_le_exp.2 (by linarith)⟩

end HalfPlaneGrowth
