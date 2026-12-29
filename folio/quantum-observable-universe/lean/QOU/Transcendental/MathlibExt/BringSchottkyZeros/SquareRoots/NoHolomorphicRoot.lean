import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.PosNear

/-!
# The Schottky relation with square roots: `no_holomorphic_root`

Riera and Rodríguez say in Theorem 3 that the Schottky relation `√r₁ - √r₂ - √r₃`, restricted to
the period matrices `τP`, is a differential form of degree 4 for a subgroup `N` of index 4 of
`Γ₀(5)`. The subgroup exists (`GammaZeroFiveQuotient.exists_normal`), but the relation is not a
form: no holomorphic function on the half-plane has these values, for any choice of the square
roots (`no_holomorphic_root`). The relation without square roots, `norm3 r₁ r₂ r₃`, is a form of
weight 32 for `Γ₀(5)` (`isForm5_F`, `norm3_eq`), and it has one zero modulo `Γ₀(5)`
(`schottky_zeros`).

*Proof.* On the line `Re τ = 1/2` the three products are real, and the second and the third are
nonnegative (`prodP_line`). The first is positive near the cusp (`pos_near`) and negative at the
point with `exp (-π Im τ) = 27/40` (`neg_point`). So the imaginary part of a function with these
values is zero on a half-line and not zero at one point of the line. But it is a real analytic
function on the line. ∎

Source: G. Riera and R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154
(1992), 179–200, Theorem 3.

Archimedean step: T3 `no_holomorphic_root`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli MathlibExt.BringSchottkyLine
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- **The relation with square roots is not a holomorphic form.** No holomorphic function on the
upper half-plane has, at each point `τ`, a value `√r₁ - √r₂ - √r₃` of the Schottky relation at `τP`,
for any choice of the square roots, which may depend on `τ`. -/
theorem no_holomorphic_root : ¬ ∃ f : ℂ → ℂ, DifferentiableOn ℂ f {τ | 0 < τ.im} ∧
    ∀ τ : ℂ, 0 < τ.im → ∃ x y z : ℂ, x ^ 2 = prodP ![0, 0, 0, 0] 0 τ ∧
      y ^ 2 = prodP ![0, 0, 0, 1] 0 τ ∧ z ^ 2 = prodP ![0, 0, 0, 0] 1 τ ∧ f τ = x - y - z := by
  rintro ⟨f, hf, hr⟩
  have root : ∀ {w c : ℂ} {ρ : ℝ}, w ^ 2 = c → 2 ^ 8 * c = (ρ : ℝ) →
      (0 ≤ ρ → w.im = 0) ∧ (ρ < 0 → w.im ≠ 0) := fun {w c ρ} h hc => by
    rw [← h, show (2 ^ 8 * w ^ 2 : ℂ) = ((256 : ℝ) : ℂ) * (w * w) by push_cast; ring] at hc
    refine im_root (x := w.re) ?_ ?_
    · rw [← mul_re, ← re_ofReal_mul, hc, ofReal_re]
    · rw [← mul_im, ← im_ofReal_mul, hc, ofReal_im]
  have hU : IsOpen {τ : ℂ | 0 < τ.im} := isOpen_lt continuous_const continuous_im
  have him : ∀ t : ℝ, (lineP t).im = t := fun t => by simp [lineP]
  have ha : AnalyticOnNhd ℝ (fun t : ℝ => (f (lineP t)).im) (Set.Ioi 0) := fun t ht => by
    have h1 : AnalyticAt ℝ f (lineP t) :=
      (hf.analyticOnNhd hU (lineP t) (by simpa [him] using ht)).restrictScalars
    have h2 : AnalyticAt ℝ lineP t := by
      unfold lineP
      exact analyticAt_const.add ((ofRealCLM.analyticAt t).mul analyticAt_const)
    exact (imCLM.analyticAt _).comp (h1.comp h2)
  -- high up on the line the three square roots are real
  have hx : Tendsto (fun t : ℝ => Real.exp (-π * t)) atTop (𝓝 0) := by
    simp only [neg_mul]
    exact Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop Real.pi_pos)
  obtain ⟨T, hT⟩ := eventually_atTop.1 ((hx.eventually pos_near).and (eventually_gt_atTop 0))
  have h0 : ∀ t ≥ T, (f (lineP t)).im = 0 := fun t ht => by
    obtain ⟨h1, h2⟩ := hT t ht
    obtain ⟨x, y, z, ex, ey, ez, e⟩ := hr (lineP t) (by rwa [him])
    obtain ⟨k1, k2, k3⟩ := prodP_line h2
    rw [e, sub_im, sub_im, (root ex k1).1 h1.le, (root ey k2).1 ?_, (root ez k3).1 ?_]
    · ring
    · exact third_nonneg _ _ _
    · exact second_nonneg _ _ _
  have hz := ha.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_Ioi
    (show T + 1 ∈ Set.Ioi 0 from (hT (T + 1) (by linarith)).2)
    (by filter_upwards [eventually_ge_nhds (show T < T + 1 by linarith)] with t ht using h0 t ht)
  -- at the point with `exp (-πt) = 27/40` the first one is not real
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = -Real.log (27 / 40) / π := ⟨_, rfl⟩
  have hs0 : 0 < s := by
    rw [hs]
    exact div_pos (neg_pos.2 (Real.log_neg (by norm_num) (by norm_num))) Real.pi_pos
  have hse : Real.exp (-π * s) = 27 / 40 := by
    rw [hs, show -π * (-Real.log (27 / 40) / π) = Real.log (27 / 40) by
      field_simp, Real.exp_log (by norm_num)]
  obtain ⟨x, y, z, ex, ey, ez, e⟩ := hr (lineP s) (by rwa [him])
  obtain ⟨k1, k2, k3⟩ := prodP_line hs0
  have h4 := hz (show s ∈ Set.Ioi 0 from hs0)
  simp only [Pi.zero_apply] at h4
  rw [e, sub_im, sub_im, (root ey k2).1 ?_, (root ez k3).1 ?_, sub_zero, sub_zero] at h4
  · exact (root ex k1).2 (neg_point hse) h4
  · exact third_nonneg _ _ _
  · exact second_nonneg _ _ _

end

end MathlibExt.BringSchottkyZeros
