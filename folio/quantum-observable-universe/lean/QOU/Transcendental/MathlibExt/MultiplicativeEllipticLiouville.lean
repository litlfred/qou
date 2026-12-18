/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Multiplicative Elliptic Liouville and Theta-Multiplier Rigidity on `ℂ*`

Tier-A complex-analysis lemmas on the multiplicative elliptic curve `ℂ* / p^ℤ` (`1 < ‖p‖`),
using zero modular-form or additive lattice machinery:

* `mul_periodic_zpow` — multiplicative periodicity `f (p * z) = f z` on `ℂ*` iterates to all
  integer powers `f (p ^ k * z) = f z`.
* `exists_zpow_mem_closedAnnulus` — every `z ≠ 0` scales by `p ^ (-k)` into the compact
  fundamental annulus `1 ≤ ‖w‖ ≤ ‖p‖`.
* `const_of_differentiableOn_compl_zero_mul_periodic` — **Multiplicative Liouville's first
  theorem**: a holomorphic function on `ℂ*` satisfying `f (p * z) = f z` (`1 < ‖p‖`) is constant
  on `ℂ*` (pull back along `Complex.exp` to a bounded entire function and apply Liouville).
* `isPreconnected_puncturedBall` — any punctured open disc `ball 0 R \ {0}` (`0 < R`) is
  preconnected in `ℂ` (image of `{u | u.re < log R}` under `Complex.exp`).
* `const_of_differentiableOn_puncturedBall_mul_periodic` — **Local-to-global multiplicative
  constancy**: a holomorphic function on `ball 0 R \ {0}` (`0 < R`) satisfying `U (p * z) = U z`
  whenever `z ≠ 0` and `‖p * z‖ < R` (`1 < ‖p‖`) is constant on `ball 0 R \ {0}` (attains its
  global norm maximum on the interior compact annulus `closedAnnulus (R/(2‖p‖)) (R/2)`, then
  `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`).
* `analyticOnNhd_dslope` — `dslope f w₀` preserves `AnalyticOnNhd ℂ` on any set `U`.
* `eq_const_mul_of_same_theta_multiplier_puncturedBall` — **Theta-multiplier divisor rigidity**:
  if `Φ` (holomorphic on `ball 0 R \ {0}`) and `Θ` (holomorphic on `ℂ*` with simple zero orbit
  `p^ℤ · w₀`) share the theta multiplier `z ↦ m * z` (`1 < ‖p‖`, `m ≠ 0`), then `Φ = c • Θ` on
  `ball 0 R \ {0}` for a constant `c : ℂ` (vanishing of the single-pole annulus contour integral
  of `Φ / (z * Θ)` forces `Φ` to vanish along `p^ℤ · w₀`, making `Φ / Θ` removable and
  `p`-periodic, hence constant).

## References

* [ahlfors1979] Ahlfors, *Complex Analysis*, 3rd ed., Ch. 4–7 (maximum modulus, removable
  singularities, Liouville's theorems).
* [sauloy2000] Sauloy, *Systèmes aux q-différences singuliers réguliers*, Astérisque 296 (2004) /
  arXiv:math/0010132 (multiplicative elliptic curves `ℂ* / q^ℤ` and Jacobi theta quotients).
-/

set_option autoImplicit false

open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding

namespace MultiplicativeEllipticLiouville

/-- Multiplicative `p`-periodicity on `ℂ \ {0}` propagates to all integer powers `p ^ k`. -/
theorem mul_periodic_zpow {f : ℂ → ℂ} {p : ℂ} (hp : p ≠ 0)
    (hper : ∀ z : ℂ, z ≠ 0 → f (p * z) = f z) (k : ℤ) {z : ℂ} (hz : z ≠ 0) :
    f (p ^ k * z) = f z := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    have hpow : p ^ ((n : ℤ) + 1) * z = p * (p ^ (n : ℤ) * z) := by
      rw [zpow_add_one₀ hp, mul_comm (p ^ (n : ℤ)) p, mul_assoc]
    rw [hpow, hper _ (mul_ne_zero (zpow_ne_zero _ hp) hz), ih]
  | pred n ih =>
    have hne : p ^ (-(n : ℤ) - 1) * z ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hz
    have hstep : p * (p ^ (-(n : ℤ) - 1) * z) = p ^ (-(n : ℤ)) * z := by
      rw [← mul_assoc, mul_comm p _, ← zpow_add_one₀ hp]
      congr 2
      omega
    rw [← hper _ hne, hstep, ih]

/-- Every nonzero `z : ℂ` scales by an integer power of `p` (`1 < ‖p‖`) into the closed
fundamental annulus `closedAnnulus 1 ‖p‖`. -/
theorem exists_zpow_mem_closedAnnulus {p : ℂ} (hp : 1 < ‖p‖) {z : ℂ} (hz : z ≠ 0) :
    ∃ k : ℤ, p ^ (-k) * z ∈ closedAnnulus 1 ‖p‖ := by
  obtain ⟨k, hk1, hk2⟩ := exists_mem_Ico_zpow (norm_pos_iff.mpr hz) hp
  have hp0 : 0 < ‖p‖ := lt_trans zero_lt_one hp
  have hpk : 0 < ‖p‖ ^ k := zpow_pos hp0 k
  refine ⟨k, mem_closedAnnulus.mpr ⟨?_, ?_⟩⟩
  · rw [norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, one_le_div hpk]
    exact hk1
  · rw [norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, div_le_iff₀ hpk]
    rw [zpow_add_one₀ hp0.ne', mul_comm] at hk2
    exact hk2.le

/-- **Multiplicative Liouville's first theorem on `ℂ*`:** any holomorphic function on `ℂ \ {0}`
invariant under `z ↦ p * z` (`1 < ‖p‖`) is constant on `ℂ \ {0}`. -/
theorem const_of_differentiableOn_compl_zero_mul_periodic {f : ℂ → ℂ} {p : ℂ}
    (hp : 1 < ‖p‖) (hf : DifferentiableOn ℂ f {(0 : ℂ)}ᶜ)
    (hper : ∀ z : ℂ, z ≠ 0 → f (p * z) = f z) {z : ℂ} (hz : z ≠ 0) :
    f z = f 1 := by
  have hp_ne : p ≠ 0 := by
    intro h; rw [h, norm_zero] at hp; linarith
  set K : Set ℂ := closedAnnulus 1 ‖p‖ with hKdef
  have hK0 : K ⊆ {(0 : ℂ)}ᶜ := by
    intro w hw h0
    have := (mem_closedAnnulus.mp hw).1
    rw [h0, norm_zero] at this
    linarith
  have hKne : K.Nonempty := ⟨1, mem_closedAnnulus.mpr ⟨by simp, by simpa using hp.le⟩⟩
  obtain ⟨z₀, -, hz₀max⟩ :=
    (isCompact_closedAnnulus 1 ‖p‖).exists_isMaxOn hKne (hf.continuousOn.mono hK0).norm
  have hnorm : ∀ w : ℂ, w ≠ 0 → ‖f w‖ ≤ ‖f z₀‖ := by
    intro w hw
    obtain ⟨k, hk⟩ := exists_zpow_mem_closedAnnulus hp hw
    rw [← mul_periodic_zpow hp_ne hper (-k) hw]
    exact hz₀max hk
  set g : ℂ → ℂ := fun u => f (Complex.exp u) with hgdef
  have hgd : Differentiable ℂ g := fun u =>
    (hf.differentiableAt (isOpen_compl_singleton.mem_nhds (Complex.exp_ne_zero u))).comp u
      Complex.differentiable_exp.differentiableAt
  have hgbdd : Bornology.IsBounded (Set.range g) := by
    refine Metric.isBounded_closedBall (x := (0 : ℂ)) (r := ‖f z₀‖) |>.subset ?_
    rintro _ ⟨u, rfl⟩
    rw [mem_closedBall, dist_zero_right]
    exact hnorm (Complex.exp u) (Complex.exp_ne_zero u)
  have heq : g (Complex.log z) = g 0 := hgd.apply_eq_apply_of_bounded hgbdd (Complex.log z) 0
  simpa [hgdef, Complex.exp_log hz] using heq

/-- Any punctured open disc `Metric.ball 0 R \ {0}` (`0 < R`) is preconnected in `ℂ`. -/
theorem isPreconnected_puncturedBall {R : ℝ} (hR : 0 < R) :
    IsPreconnected (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}) := by
  set S : Set ℂ := {u : ℂ | u.re < Real.log R} with hSdef
  have hconv : Convex ℝ S := by
    intro x hx y hy a b ha hb hab
    simp only [hSdef, Set.mem_setOf_eq, Complex.add_re, Complex.real_smul, Complex.mul_re,
      Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] at hx hy ⊢
    rcases eq_or_lt_of_le ha with rfl | ha'
    · simp only [zero_add] at hab; subst hab; linarith
    · calc a * x.re + b * y.re
          < a * Real.log R + b * Real.log R := by
            have h1 : a * x.re < a * Real.log R := mul_lt_mul_of_pos_left hx ha'
            have h2 : b * y.re ≤ b * Real.log R := mul_le_mul_of_nonneg_left hy.le hb
            linarith
        _ = (a + b) * Real.log R := by ring
        _ = Real.log R := by rw [hab, one_mul]
  have hne : S.Nonempty := ⟨((Real.log R - 1 : ℝ) : ℂ), by simp [hSdef]⟩
  have himg : Complex.exp '' S = Metric.ball (0 : ℂ) R \ {(0 : ℂ)} := by
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      simp only [hSdef, Set.mem_setOf_eq] at hu
      refine ⟨?_, Complex.exp_ne_zero u⟩
      rw [mem_ball, dist_zero_right, Complex.norm_exp, ← Real.exp_log hR]
      exact Real.exp_lt_exp.mpr hu
    · rintro ⟨hzR, hz0⟩
      simp only [mem_ball, dist_zero_right] at hzR
      have hz_ne : z ≠ 0 := by simpa using hz0
      refine ⟨Complex.log z, ?_, Complex.exp_log hz_ne⟩
      simp only [hSdef, Set.mem_setOf_eq, Complex.log_re]
      exact Real.log_lt_log (norm_pos_iff.mpr hz_ne) hzR
  rw [← himg]
  exact (hconv.isPreconnected).image _ Complex.continuous_exp.continuousOn

/-- **Local-to-global multiplicative constancy on a punctured disc:** if `U` is holomorphic on
`ball 0 R \ {0}` (`0 < R`) and satisfies `U (p * z) = U z` (`1 < ‖p‖`) whenever `z ≠ 0` and
`‖p * z‖ < R`, then `U` is constant on `ball 0 R \ {0}`. -/
theorem const_of_differentiableOn_puncturedBall_mul_periodic {U : ℂ → ℂ} {p : ℂ} {R : ℝ}
    (hR : 0 < R) (hp : 1 < ‖p‖)
    (hU : DifferentiableOn ℂ U (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}))
    (hper : ∀ z : ℂ, z ≠ 0 → ‖p * z‖ < R → U (p * z) = U z) :
    ∃ c : ℂ, ∀ z ∈ Metric.ball (0 : ℂ) R \ {(0 : ℂ)}, U z = c := by
  have hp0 : 0 < ‖p‖ := lt_trans zero_lt_one hp
  have hp_ne : p ≠ 0 := norm_pos_iff.mp hp0
  set D : Set ℂ := Metric.ball (0 : ℂ) R \ {(0 : ℂ)} with hDdef
  have hDopen : IsOpen D := isOpen_ball.sdiff isClosed_singleton
  set ρ : ℝ := R / (2 * ‖p‖) with hρdef
  have hρ0 : 0 < ρ := div_pos hR (by positivity)
  have hpρ : ‖p‖ * ρ = R / 2 := by rw [hρdef]; field_simp
  set K : Set ℂ := closedAnnulus ρ (‖p‖ * ρ) with hKdef
  have hKD : K ⊆ D := by
    intro w hw
    obtain ⟨hw1, hw2⟩ := mem_closedAnnulus.mp hw
    refine ⟨?_, ?_⟩
    · rw [mem_ball, dist_zero_right]; linarith [hpρ]
    · simp only [Set.mem_singleton_iff]; intro h0; rw [h0, norm_zero] at hw1; linarith
  have hKne : K.Nonempty := ⟨(ρ : ℂ), mem_closedAnnulus.mpr ⟨by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0], by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0]; nlinarith⟩⟩
  obtain ⟨z₀, hz₀K, hz₀max⟩ :=
    (isCompact_closedAnnulus ρ (‖p‖ * ρ)).exists_isMaxOn hKne (hU.continuousOn.mono hKD).norm
  have hnat : ∀ (m : ℕ) (v : ℂ), v ≠ 0 → ‖p ^ m * v‖ < R → U (p ^ m * v) = U v := by
    intro m
    induction m with
    | zero => intro v _ _; simp
    | succ n ih =>
      intro v hv hlt
      have hstep : p ^ (n + 1) * v = p * (p ^ n * v) := by rw [pow_succ', mul_assoc]
      have hne_n : p ^ n * v ≠ 0 := mul_ne_zero (pow_ne_zero n hp_ne) hv
      have hlt_n : ‖p ^ n * v‖ < R := by
        rw [hstep, norm_mul] at hlt
        nlinarith [norm_nonneg (p ^ n * v)]
      rw [hstep, hper _ hne_n (hstep ▸ hlt), ih v hv hlt_n]
  have hmaxD : IsMaxOn (norm ∘ U) D z₀ := by
    intro z hzD
    have hzR : ‖z‖ < R := by simpa [hDdef, mem_ball, dist_zero_right] using hzD.1
    have hz0 : z ≠ 0 := by simpa [hDdef] using hzD.2
    obtain ⟨k, hk1, hk2⟩ := exists_mem_Ico_zpow (div_pos (norm_pos_iff.mpr hz0) hρ0) hp
    have hpk : 0 < ‖p‖ ^ k := zpow_pos hp0 k
    set w : ℂ := p ^ (-k) * z with hwdef
    have hw0 : w ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp_ne) hz0
    have hwK : w ∈ K := by
      refine mem_closedAnnulus.mpr ⟨?_, ?_⟩
      · rw [hwdef, norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, le_div_iff₀ hpk]
        rwa [le_div_iff₀ hρ0, mul_comm] at hk1
      · rw [hwdef, norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, div_le_iff₀ hpk]
        rw [div_lt_iff₀ hρ0, zpow_add_one₀ hp0.ne'] at hk2
        linarith
    have hUw : U z = U w := by
      rcases le_or_gt 0 k with hk | hk
      · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hk
        have hmw : p ^ m * w = z := by
          rw [hwdef, ← zpow_natCast, ← mul_assoc, ← zpow_add₀ hp_ne, add_neg_cancel, zpow_zero,
            one_mul]
        rw [← hmw]
        exact hnat m w hw0 (hmw ▸ hzR)
      · obtain ⟨m, hm⟩ : ∃ m : ℕ, -k = (m : ℤ) := Int.eq_ofNat_of_zero_le (by omega)
        have hmz : p ^ m * z = w := by rw [hwdef, hm, zpow_natCast]
        have hwR : ‖w‖ < R := by simpa [hDdef, mem_ball, dist_zero_right] using (hKD hwK).1
        have h1 := hnat m z hz0 (hmz.symm ▸ hwR)
        rw [hmz] at h1
        exact h1.symm
    have hle := hz₀max hwK
    simpa [Function.comp_apply, hUw] using hle
  have heq := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm (isPreconnected_puncturedBall hR)
    hDopen hU (hKD hz₀K) hmaxD
  exact ⟨U z₀, fun z hz => heq hz⟩

/-- `dslope f w₀` preserves `AnalyticOnNhd ℂ` on any set `U`. -/
theorem analyticOnNhd_dslope {f : ℂ → ℂ} {U : Set ℂ} (w₀ : ℂ)
    (hf : AnalyticOnNhd ℂ f U) : AnalyticOnNhd ℂ (dslope f w₀) U := by
  intro z hz
  by_cases hzw : z = w₀
  · subst hzw
    obtain ⟨ps, hps⟩ := hf z hz
    exact hps.has_fpower_series_dslope_fslope.analyticAt
  · have hev : dslope f w₀ =ᶠ[𝓝 z] fun x => (x - w₀)⁻¹ * (f x - f w₀) := by
      filter_upwards [isOpen_ne.mem_nhds hzw] with x hx
      have hsub : (x - w₀) * dslope f w₀ x = f x - f w₀ := by
        simpa [smul_eq_mul] using sub_smul_dslope f w₀ x
      rw [← hsub, inv_mul_cancel_left₀ (sub_ne_zero.mpr hx)]
    rw [analyticAt_congr hev]
    exact ((analyticAt_id.sub analyticAt_const).inv (sub_ne_zero.mpr hzw)).mul
      ((hf z hz).sub analyticAt_const)

/-- For `Θ` holomorphic on `ℂ \ {0}` satisfying `Θ (p * z) = m * z * Θ z` (`p ≠ 0`, `m ≠ 0`),
simplicity of a zero `w₀ ≠ 0` (`Θ w₀ = 0`, `deriv Θ w₀ ≠ 0`) propagates to every point `p ^ k * w₀`
along its `p`-orbit. -/
theorem deriv_ne_zero_orbit_of_theta_multiplier {Θ : ℂ → ℂ} {p m w₀ : ℂ}
    (hp : p ≠ 0) (hm : m ≠ 0) (hw₀ : w₀ ≠ 0)
    (hΘ : DifferentiableOn ℂ Θ {(0 : ℂ)}ᶜ)
    (hΘ_mul : ∀ z : ℂ, z ≠ 0 → Θ (p * z) = m * z * Θ z)
    (hΘ0 : Θ w₀ = 0) (hd0 : deriv Θ w₀ ≠ 0) (k : ℤ) :
    Θ (p ^ k * w₀) = 0 ∧ deriv Θ (p ^ k * w₀) ≠ 0 := by
  have hstep_deriv : ∀ w : ℂ, w ≠ 0 → Θ w = 0 →
      p * deriv Θ (p * w) = m * w * deriv Θ w := by
    intro w hw h0
    have hev : (fun z => Θ (p * z)) =ᶠ[𝓝 w] fun z => m * (z * Θ z) := by
      filter_upwards [isOpen_ne.mem_nhds hw] with z hz
      simpa [mul_assoc] using hΘ_mul z hz
    have hd_eq : deriv (fun z => Θ (p * z)) w = deriv (fun z => m * (z * Θ z)) w :=
      hev.deriv_eq
    rw [deriv_comp_mul_left, smul_eq_mul] at hd_eq
    have hdΘw : DifferentiableAt ℂ Θ w :=
      hΘ.differentiableAt (isOpen_compl_singleton.mem_nhds hw)
    have hdR : HasDerivAt (fun z : ℂ => m * (z * Θ z))
        (m * (1 * Θ w + w * deriv Θ w)) w :=
      ((hasDerivAt_id w).mul hdΘw.hasDerivAt).const_mul m
    rw [hdR.deriv, h0] at hd_eq
    linear_combination hd_eq
  induction k using Int.induction_on with
  | zero => simpa using ⟨hΘ0, hd0⟩
  | succ n ih =>
    obtain ⟨hz_n, hd_n⟩ := ih
    have hwn : p ^ (n : ℤ) * w₀ ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hw₀
    have hrew : p ^ ((n : ℤ) + 1) * w₀ = p * (p ^ (n : ℤ) * w₀) := by
      rw [zpow_add_one₀ hp, mul_comm (p ^ (n : ℤ)) p, mul_assoc]
    rw [hrew]
    refine ⟨by rw [hΘ_mul _ hwn, hz_n, mul_zero], ?_⟩
    intro h0
    have hsd := hstep_deriv _ hwn hz_n
    rw [h0, mul_zero] at hsd
    exact mul_ne_zero (mul_ne_zero hm hwn) hd_n hsd.symm
  | pred n ih =>
    obtain ⟨hz_n, hd_n⟩ := ih
    set u : ℂ := p ^ (-(n : ℤ) - 1) * w₀ with hudef
    have hu0 : u ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hw₀
    have hpu : p * u = p ^ (-(n : ℤ)) * w₀ := by
      rw [hudef, ← mul_assoc, mul_comm p _, ← zpow_add_one₀ hp]
      congr 2
      omega
    have hΘu : Θ u = 0 := by
      have := hΘ_mul u hu0
      rw [hpu, hz_n] at this
      rcases mul_eq_zero.mp this.symm with h1 | h2
      · exact absurd h1 (mul_ne_zero hm hu0)
      · exact h2
    refine ⟨hΘu, ?_⟩
    intro hdu
    have hsd := hstep_deriv u hu0 hΘu
    rw [hpu, hdu, mul_zero] at hsd
    exact mul_ne_zero hp hd_n hsd

/-- **Theta-multiplier divisor rigidity on a punctured disc:** if `Φ` is holomorphic on
`ball 0 R \ {0}` (`0 < R`), `Θ` is holomorphic on `ℂ \ {0}` with simple zero orbit `p^ℤ · w₀`,
and both satisfy the multiplier law `z ↦ m * z` (`1 < ‖p‖`, `m ≠ 0`), then `Φ = c • Θ` on
`ball 0 R \ {0}` for a constant `c : ℂ`. -/
theorem eq_const_mul_of_same_theta_multiplier_puncturedBall
    {Φ Θ : ℂ → ℂ} {p m w₀ : ℂ} {R : ℝ}
    (hR : 0 < R) (hp : 1 < ‖p‖) (hm : m ≠ 0) (hw₀ : w₀ ≠ 0)
    (hΦ : DifferentiableOn ℂ Φ (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}))
    (hΘ : DifferentiableOn ℂ Θ {(0 : ℂ)}ᶜ)
    (hΦ_mul : ∀ z : ℂ, z ≠ 0 → ‖p * z‖ < R → Φ (p * z) = m * z * Φ z)
    (hΘ_mul : ∀ z : ℂ, z ≠ 0 → Θ (p * z) = m * z * Θ z)
    (hΘ_zero : ∀ z : ℂ, z ≠ 0 → (Θ z = 0 ↔ ∃ k : ℤ, z = p ^ k * w₀))
    (hΘ_deriv : deriv Θ w₀ ≠ 0) :
    ∃ c : ℂ, ∀ z ∈ Metric.ball (0 : ℂ) R \ {(0 : ℂ)}, Φ z = c * Θ z := by
  have hp0 : 0 < ‖p‖ := lt_trans zero_lt_one hp
  have hp_ne : p ≠ 0 := norm_pos_iff.mp hp0
  have hΘ_an : AnalyticOnNhd ℂ Θ {(0 : ℂ)}ᶜ := hΘ.analyticOnNhd isOpen_compl_singleton
  have hΦ_an : AnalyticOnNhd ℂ Φ (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}) :=
    hΦ.analyticOnNhd (isOpen_ball.sdiff isClosed_singleton)
  have hΘw₀ : Θ w₀ = 0 := (hΘ_zero w₀ hw₀).mpr ⟨0, by simp⟩
  -- Scale `w₀` deep inside `ball 0 R` so `‖w₁‖ * ‖p‖ < R`.
  obtain ⟨k₀, -, hk₀2⟩ := exists_mem_Ioc_zpow (div_pos (mul_pos (norm_pos_iff.mpr hw₀) hp0) hR) hp
  set w₁ : ℂ := p ^ (-(k₀ + 2)) * w₀ with hw₁def
  have hw₁_ne : w₁ ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp_ne) hw₀
  have hw₁_bound : ‖w₁‖ * ‖p‖ < R := by
    have hpk2 : 0 < ‖p‖ ^ (k₀ + 2) := zpow_pos hp0 (k₀ + 2)
    have hpk1 : 0 < ‖p‖ ^ (k₀ + 1) := zpow_pos hp0 (k₀ + 1)
    rw [hw₁def, norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, div_mul_eq_mul_div,
      div_lt_iff₀ hpk2]
    rw [div_le_iff₀ hR] at hk₀2
    have hlt_pow : ‖p‖ ^ (k₀ + 1) < ‖p‖ ^ (k₀ + 2) :=
      zpow_lt_zpow_right₀ hp (by omega)
    nlinarith
  obtain ⟨hΘw₁, hdw₁⟩ := deriv_ne_zero_orbit_of_theta_multiplier hp_ne hm hw₀ hΘ hΘ_mul hΘw₀
    hΘ_deriv (-(k₀ + 2))
  have hΘ_zero₁ : ∀ z : ℂ, z ≠ 0 → (Θ z = 0 ↔ ∃ k : ℤ, z = p ^ k * w₁) := by
    intro z hz
    rw [hΘ_zero z hz]
    constructor
    · rintro ⟨k, rfl⟩
      refine ⟨k + (k₀ + 2), ?_⟩
      rw [hw₁def, ← mul_assoc, ← zpow_add₀ hp_ne]
      have hexp : k + (k₀ + 2) + -(k₀ + 2) = k := by ring
      rw [hexp]
    · rintro ⟨k, rfl⟩
      refine ⟨k - (k₀ + 2), ?_⟩
      rw [hw₁def, ← mul_assoc, ← zpow_add₀ hp_ne]
      have hexp : k + -(k₀ + 2) = k - (k₀ + 2) := by ring
      rw [hexp]
  -- Step 1: Prove `Φ w₁ = 0` by integrating `Φ z / (z * Θ z)` across a clean annulus around `w₁`.
  have hΦw₁ : Φ w₁ = 0 := by
    set s : ℝ := Real.sqrt ‖p‖ with hsdef
    have hs0 : 0 < s := Real.sqrt_pos.mpr hp0
    have hs2 : s * s = ‖p‖ := Real.mul_self_sqrt hp0.le
    have hs1 : 1 < s := by nlinarith
    have hsp : s < ‖p‖ := by nlinarith
    have hw₁n : 0 < ‖w₁‖ := norm_pos_iff.mpr hw₁_ne
    set r : ℝ := ‖w₁‖ / s with hrdef
    have hr0 : 0 < r := div_pos hw₁n hs0
    have hpr : ‖p‖ * r = ‖w₁‖ * s := by
      rw [hrdef, ← hs2]; field_simp
    have hr_lt_w : r < ‖w₁‖ := by
      rw [hrdef, div_lt_iff₀ hs0]; nlinarith
    have hw_lt_pr : ‖w₁‖ < ‖p‖ * r := by
      rw [hpr]; nlinarith
    have hpr_lt_R : ‖p‖ * r < R := by
      rw [hpr]; nlinarith [hw₁_bound, hsp]
    set A : Set ℂ := {z : ℂ | ‖w₁‖ / ‖p‖ < ‖z‖ ∧ ‖z‖ < ‖w₁‖ * ‖p‖} with hAdef
    have hA_sub_D : A ⊆ Metric.ball (0 : ℂ) R \ {(0 : ℂ)} := by
      intro z hz
      have hlo : 0 < ‖w₁‖ / ‖p‖ := div_pos hw₁n hp0
      refine ⟨?_, ?_⟩
      · rw [mem_ball, dist_zero_right]; linarith [hz.2, hw₁_bound]
      · simp only [Set.mem_singleton_iff]
        intro h0
        have hz1 : ‖w₁‖ / ‖p‖ < ‖z‖ := hz.1
        rw [h0, norm_zero] at hz1
        linarith
    have hK_sub_A : closedAnnulus r (‖p‖ * r) ⊆ A := by
      intro z hz
      obtain ⟨hz1, hz2⟩ := mem_closedAnnulus.mp hz
      refine ⟨?_, ?_⟩
      · have : ‖w₁‖ / ‖p‖ < r := by
          rw [hrdef, div_lt_div_iff₀ hp0 hs0]; nlinarith
        linarith
      · linarith [hpr, hsp, hw₁n, mul_lt_mul_of_pos_left hsp hw₁n]
    have hw₁A : w₁ ∈ A := ⟨by rw [div_lt_iff₀ hp0]; nlinarith, by nlinarith⟩
    set D : ℂ → ℂ := dslope Θ w₁ with hDdef
    have hDan : AnalyticOnNhd ℂ D {(0 : ℂ)}ᶜ := analyticOnNhd_dslope w₁ hΘ_an
    have hΘ_fac : ∀ z : ℂ, Θ z = (z - w₁) * D z := by
      intro z
      have hsub := sub_smul_dslope Θ w₁ z
      rw [hΘw₁, sub_zero, smul_eq_mul] at hsub
      exact hsub.symm
    have hD_ne : ∀ z ∈ A, D z ≠ 0 := by
      intro z hz hDz
      by_cases hzw : z = w₁
      · rw [hzw, hDdef, dslope_same] at hDz
        exact hdw₁ hDz
      · have hz0 : z ≠ 0 := by simpa using (hA_sub_D hz).2
        have hΘz : Θ z = 0 := by rw [hΘ_fac z, hDz, mul_zero]
        obtain ⟨k, rfl⟩ := (hΘ_zero₁ z hz0).mp hΘz
        rcases lt_trichotomy k 0 with hk | rfl | hk
        · have hle : ‖p‖ ^ k ≤ ‖p‖ ^ (-1 : ℤ) := zpow_le_zpow_right₀ hp.le (by omega)
          have hnorm : ‖p ^ k * w₁‖ ≤ ‖w₁‖ / ‖p‖ := by
            rw [norm_mul, norm_zpow, div_eq_mul_inv, mul_comm ‖w₁‖, ← zpow_neg_one]
            exact mul_le_mul_of_nonneg_right hle hw₁n.le
          linarith [hz.1]
        · exact hzw (by simp)
        · have hge : ‖p‖ ^ (1 : ℤ) ≤ ‖p‖ ^ k := zpow_le_zpow_right₀ hp.le (by omega)
          rw [zpow_one] at hge
          have hnorm : ‖w₁‖ * ‖p‖ ≤ ‖p ^ k * w₁‖ := by
            calc ‖w₁‖ * ‖p‖
                ≤ ‖w₁‖ * ‖p‖ ^ k := mul_le_mul_of_nonneg_left hge hw₁n.le
              _ = ‖p ^ k * w₁‖ := by rw [norm_mul (p ^ k) w₁, norm_zpow, mul_comm]
          linarith [hz.2]
    set ψ : ℂ → ℂ := fun z => Φ z / (z * D z) with hψdef
    have hψan : AnalyticOnNhd ℂ ψ A := by
      intro z hz
      have hz0 : z ≠ 0 := by simpa using (hA_sub_D hz).2
      exact (hΦ_an z (hA_sub_D hz)).div
        (analyticAt_id.mul (hDan z hz0)) (mul_ne_zero hz0 (hD_ne z hz))
    set H : ℂ → ℂ := dslope ψ w₁ with hHdef
    have hHan : AnalyticOnNhd ℂ H A := analyticOnNhd_dslope w₁ hψan
    set g : ℂ → ℂ := fun z => Φ z / (z * Θ z) with hgdef
    have hsplit : ∀ z ∈ A, z ≠ w₁ → g z = ψ w₁ * (z - w₁)⁻¹ + H z := by
      intro z hz hzw
      have hz0 : z ≠ 0 := by simpa using (hA_sub_D hz).2
      have hDz : D z ≠ 0 := hD_ne z hz
      have hDw₁ : D w₁ ≠ 0 := hD_ne w₁ hw₁A
      have hsub : (z - w₁) * H z = ψ z - ψ w₁ := by
        simpa [hHdef, smul_eq_mul] using sub_smul_dslope ψ w₁ z
      have hH_eq : H z = (ψ z - ψ w₁) / (z - w₁) := by
        rw [← hsub, mul_div_cancel_left₀ _ (sub_ne_zero.mpr hzw)]
      show Φ z / (z * Θ z) = ψ w₁ * (z - w₁)⁻¹ + H z
      rw [hΘ_fac z, hH_eq, hψdef]
      have hzw0 : z - w₁ ≠ 0 := sub_ne_zero.mpr hzw
      field_simp
      ring
    have hwind0 : (∮ z in C(0, ‖p‖ * r), g z) - (∮ z in C(0, r), g z) = 0 := by
      rw [circleIntegral_scale_complex g hp_ne r, sub_eq_zero]
      refine circleIntegral.integral_congr hr0.le fun z hz => ?_
      have hzn : ‖z‖ = r := by simpa [mem_sphere, dist_zero_right] using hz
      have hz0 : z ≠ 0 := by intro h0; rw [h0, norm_zero] at hzn; linarith
      have hpzR : ‖p * z‖ < R := by rw [norm_mul, hzn]; exact hpr_lt_R
      simp only [hgdef]
      rw [hΦ_mul z hz0 hpzR, hΘ_mul z hz0]
      have hmz0 : m * z ≠ 0 := mul_ne_zero hm hz0
      field_simp [hp_ne, hz0]
    have hsph_in_A : ∀ ρ : ℝ, (ρ = r ∨ ρ = ‖p‖ * r) →
        ∀ z ∈ sphere (0 : ℂ) ρ, z ∈ A ∧ z ≠ w₁ := by
      intro ρ hρ z hz
      have hzn : ‖z‖ = ρ := by simpa [mem_sphere, dist_zero_right] using hz
      rcases hρ with rfl | rfl
      · refine ⟨hK_sub_A (mem_closedAnnulus.mpr ⟨hzn.ge, by linarith⟩), ?_⟩
        intro heq; rw [heq] at hzn; linarith
      · refine ⟨hK_sub_A (mem_closedAnnulus.mpr ⟨by linarith, hzn.le⟩), ?_⟩
        intro heq; rw [heq] at hzn; linarith
    have hint_inv : ∀ ρ : ℝ, 0 ≤ ρ → ρ ≠ ‖w₁‖ →
        CircleIntegrable (fun z : ℂ => ψ w₁ * (z - w₁)⁻¹) 0 ρ := by
      intro ρ hρ0 hρw
      apply ContinuousOn.circleIntegrable hρ0
      apply continuousOn_const.mul
      apply ContinuousOn.inv₀ (continuousOn_id.sub continuousOn_const)
      intro z hz hsub
      have hsub' : z = _ := sub_eq_zero.mp hsub
      rw [hsub', mem_sphere, dist_zero_right] at hz
      exact hρw hz.symm
    have hint_H : ∀ ρ : ℝ, 0 ≤ ρ → (ρ = r ∨ ρ = ‖p‖ * r) → CircleIntegrable H 0 ρ := by
      intro ρ hρ0 hρ
      refine (hHan.continuousOn.mono ?_).circleIntegrable hρ0
      intro z hz; exact (hsph_in_A ρ hρ z hz).1
    have hpr0 : 0 < ‖p‖ * r := by linarith
    have heqR : Set.EqOn g (fun z => ψ w₁ * (z - w₁)⁻¹ + H z) (sphere 0 (‖p‖ * r)) :=
      fun z hz => hsplit z (hsph_in_A _ (Or.inr rfl) z hz).1 (hsph_in_A _ (Or.inr rfl) z hz).2
    have heqr : Set.EqOn g (fun z => ψ w₁ * (z - w₁)⁻¹ + H z) (sphere 0 r) :=
      fun z hz => hsplit z (hsph_in_A _ (Or.inl rfl) z hz).1 (hsph_in_A _ (Or.inl rfl) z hz).2
    have hIntR : (∮ z in C(0, ‖p‖ * r), g z) =
        ψ w₁ * (2 * Real.pi * Complex.I) + ∮ z in C(0, ‖p‖ * r), H z := by
      rw [circleIntegral.integral_congr hpr0.le heqR,
        circleIntegral.integral_add (hint_inv _ hpr0.le (by linarith))
          (hint_H _ hpr0.le (Or.inr rfl)),
        circleIntegral.integral_const_mul,
        circleIntegral.integral_sub_inv_of_mem_ball (by simpa [mem_ball, dist_zero_right] using hw_lt_pr)]
    have hIntr : (∮ z in C(0, r), g z) = ∮ z in C(0, r), H z := by
      have hout : (∮ z in C(0, r), (z - w₁)⁻¹) = 0 := by
        refine Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hr0.le
          Set.countable_empty ?_ ?_
        · refine ContinuousOn.inv₀ (continuousOn_id.sub continuousOn_const) fun z hz h => ?_
          have hzw : z = w₁ := sub_eq_zero.mp h
          rw [hzw, mem_closedBall, dist_zero_right] at hz; linarith
        · intro z hz
          refine (differentiableAt_id.sub_const w₁).inv (sub_ne_zero.mpr fun h => ?_)
          have hzw : z = w₁ := h
          have hzb : ‖z‖ < r := by simpa [mem_ball, dist_zero_right] using hz.1
          rw [hzw] at hzb; linarith
      rw [circleIntegral.integral_congr hr0.le heqr,
        circleIntegral.integral_add (hint_inv _ hr0.le (by linarith))
          (hint_H _ hr0.le (Or.inl rfl)),
        circleIntegral.integral_const_mul, hout, mul_zero, zero_add]
    have hHcauchy : (∮ z in C(0, ‖p‖ * r), H z) = ∮ z in C(0, r), H z := by
      refine Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable hr0
        (by linarith) Set.countable_empty (hHan.continuousOn.mono hK_sub_A) fun z hz => ?_
      have hzA : z ∈ A := hK_sub_A ⟨ball_subset_closedBall hz.1.1,
        fun h => hz.1.2 (ball_subset_closedBall h)⟩
      exact (hHan z hzA).differentiableAt
    rw [hIntR, hIntr, hHcauchy, add_sub_cancel_right] at hwind0
    have h2pi : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
      have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
      exact mul_ne_zero (mul_ne_zero two_ne_zero this) Complex.I_ne_zero
    have hψ0 : ψ w₁ = 0 := (mul_eq_zero.mp hwind0).resolve_right h2pi
    rw [hψdef, div_eq_zero_iff] at hψ0
    exact hψ0.resolve_right (mul_ne_zero hw₁_ne (hD_ne w₁ hw₁A))
  -- Step 2: Propagate `Φ = 0` to every zero of `Θ` in `ball 0 R \ {0}`.
  have hΦ_on_zeros : ∀ z ∈ Metric.ball (0 : ℂ) R \ {(0 : ℂ)}, Θ z = 0 →
      Φ z = 0 ∧ deriv Θ z ≠ 0 := by
    intro z hzD hΘz
    have hz0 : z ≠ 0 := by simpa using hzD.2
    have hzR : ‖z‖ < R := by simpa [mem_ball, dist_zero_right] using hzD.1
    obtain ⟨k, rfl⟩ := (hΘ_zero₁ z hz0).mp hΘz
    have hderiv_k : deriv Θ (p ^ k * w₁) ≠ 0 :=
      (deriv_ne_zero_orbit_of_theta_multiplier hp_ne hm hw₁_ne hΘ hΘ_mul hΘw₁ hdw₁ k).2
    refine ⟨?_, hderiv_k⟩
    rcases le_or_gt 0 k with hk | hk
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk
      clear hzD hΘz hz0 hderiv_k hk
      induction n with
      | zero => simpa using hΦw₁
      | succ j ih =>
        have hstep : p ^ ((j : ℤ) + 1) * w₁ = p * (p ^ (j : ℤ) * w₁) := by
          rw [zpow_add_one₀ hp_ne, mul_comm (p ^ (j : ℤ)) p, mul_assoc]
        have hne_j : p ^ (j : ℤ) * w₁ ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp_ne) hw₁_ne
        have hlt_j : ‖p ^ (j : ℤ) * w₁‖ < R := by
          rw [Nat.cast_succ, hstep, norm_mul] at hzR
          nlinarith [norm_nonneg (p ^ (j : ℤ) * w₁)]
        rw [Nat.cast_succ, hstep, hΦ_mul _ hne_j (by rwa [← hstep, ← Nat.cast_succ]),
          ih hlt_j, mul_zero]
    · obtain ⟨n, hn⟩ : ∃ n : ℕ, -k = (n : ℤ) + 1 := ⟨(-k - 1).toNat, by omega⟩
      have hk_eq : k = -((n : ℤ) + 1) := by omega
      rw [hk_eq]
      clear hzR hΘz hderiv_k hz0 hzD hk hk_eq hn k
      induction n with
      | zero =>
        have hp_w : p * (p ^ (-1 : ℤ) * w₁) = w₁ := by
          rw [← mul_assoc, zpow_neg_one, mul_inv_cancel₀ hp_ne, one_mul]
        have hne1 : p ^ (-1 : ℤ) * w₁ ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp_ne) hw₁_ne
        have hlt1 : ‖p * (p ^ (-1 : ℤ) * w₁)‖ < R := by
          rw [hp_w]; nlinarith [hw₁_bound, norm_pos_iff.mpr hw₁_ne]
        have hmul1 := hΦ_mul _ hne1 hlt1
        rw [hp_w, hΦw₁] at hmul1
        exact (mul_eq_zero.mp hmul1.symm).resolve_left (mul_ne_zero hm hne1)
      | succ j ih =>
        set u : ℂ := p ^ (-(((j + 1 : ℕ) : ℤ) + 1)) * w₁ with hudef
        have hu0 : u ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp_ne) hw₁_ne
        have hpu : p * u = p ^ (-((j : ℤ) + 1)) * w₁ := by
          rw [hudef, ← mul_assoc, mul_comm p _, ← zpow_add_one₀ hp_ne]
          congr 2
        have hlt_pu : ‖p * u‖ < R := by
          rw [hpu, norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div]
          have hpj : 1 ≤ ‖p‖ ^ ((j : ℤ) + 1) := one_le_zpow₀ hp.le (by omega)
          have h1 : ‖w₁‖ / ‖p‖ ^ ((j : ℤ) + 1) ≤ ‖w₁‖ :=
            div_le_self (norm_nonneg w₁) hpj
          nlinarith [hw₁_bound, norm_pos_iff.mpr hw₁_ne]
        have hmul_u := hΦ_mul u hu0 hlt_pu
        rw [hpu, ih] at hmul_u
        exact (mul_eq_zero.mp hmul_u.symm).resolve_left (mul_ne_zero hm hu0)
  -- Step 3: Removable quotient `Q` is holomorphic and `p`-periodic on `ball 0 R \ {0}`, hence constant.
  set Q : ℂ → ℂ := fun z => if Θ z = 0 then deriv Φ z / deriv Θ z else Φ z / Θ z with hQdef
  have hQ_an : AnalyticOnNhd ℂ Q (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}) := by
    intro z₀ hz₀D
    have hz₀_ne : z₀ ≠ 0 := by simpa using hz₀D.2
    by_cases hΘz₀ : Θ z₀ = 0
    · obtain ⟨hΦz₀, hdz₀⟩ := hΦ_on_zeros z₀ hz₀D hΘz₀
      have hdΦ : AnalyticAt ℂ (dslope Φ z₀) z₀ := analyticOnNhd_dslope z₀ hΦ_an z₀ hz₀D
      have hdΘ : AnalyticAt ℂ (dslope Θ z₀) z₀ := analyticOnNhd_dslope z₀ hΘ_an z₀ hz₀_ne
      have hdΘ0 : dslope Θ z₀ z₀ ≠ 0 := by rwa [dslope_same]
      have hev_ne : ∀ᶠ z in 𝓝 z₀, dslope Θ z₀ z ≠ 0 := hdΘ.continuousAt.eventually_ne hdΘ0
      have hev_eq : Q =ᶠ[𝓝 z₀] fun z => dslope Φ z₀ z / dslope Θ z₀ z := by
        filter_upwards [hev_ne] with z hdz
        by_cases hzz : z = z₀
        · subst hzz
          simp [hQdef, hΘz₀, dslope_same]
        · have hfacΘ : Θ z = (z - z₀) * dslope Θ z₀ z := by
            have h := sub_smul_dslope Θ z₀ z
            rw [hΘz₀, sub_zero, smul_eq_mul] at h; exact h.symm
          have hfacΦ : Φ z = (z - z₀) * dslope Φ z₀ z := by
            have h := sub_smul_dslope Φ z₀ z
            rw [hΦz₀, sub_zero, smul_eq_mul] at h; exact h.symm
          have hΘz_ne : Θ z ≠ 0 := by
            rw [hfacΘ]; exact mul_ne_zero (sub_ne_zero.mpr hzz) hdz
          simp only [hQdef, if_neg hΘz_ne, hfacΦ, hfacΘ]
          exact mul_div_mul_left _ _ (sub_ne_zero.mpr hzz)
      rw [analyticAt_congr hev_eq]
      exact hdΦ.div hdΘ hdΘ0
    · have hev_ne : ∀ᶠ z in 𝓝 z₀, Θ z ≠ 0 :=
        (hΘ_an z₀ hz₀_ne).continuousAt.eventually_ne hΘz₀
      have hev_eq : Q =ᶠ[𝓝 z₀] fun z => Φ z / Θ z := by
        filter_upwards [hev_ne] with z hz
        simp [hQdef, if_neg hz]
      rw [analyticAt_congr hev_eq]
      exact (hΦ_an z₀ hz₀D).div (hΘ_an z₀ hz₀_ne) hΘz₀
  have hQ_per : ∀ z : ℂ, z ≠ 0 → ‖p * z‖ < R → Q (p * z) = Q z := by
    intro z hz hpzR
    have hzR : ‖z‖ < R := by rw [norm_mul] at hpzR; nlinarith [norm_nonneg z]
    have hzD : z ∈ Metric.ball (0 : ℂ) R \ {(0 : ℂ)} :=
      ⟨by simpa [mem_ball, dist_zero_right] using hzR, by simpa using hz⟩
    have hpzD : p * z ∈ Metric.ball (0 : ℂ) R \ {(0 : ℂ)} :=
      ⟨by simpa [mem_ball, dist_zero_right] using hpzR, by simpa using mul_ne_zero hp_ne hz⟩
    by_cases hΘz : Θ z = 0
    · obtain ⟨-, hdz⟩ := hΦ_on_zeros z hzD hΘz
      have hdΘ : AnalyticAt ℂ (dslope Θ z) z := analyticOnNhd_dslope z hΘ_an z hz
      have hdΘ0 : dslope Θ z z ≠ 0 := by rwa [dslope_same]
      have hev_ne : ∀ᶠ w in 𝓝[≠] z, Θ w ≠ 0 := by
        filter_upwards [nhdsWithin_le_nhds (hdΘ.continuousAt.eventually_ne hdΘ0),
          self_mem_nhdsWithin] with w hdw hwz
        have hfac : Θ w = (w - z) * dslope Θ z w := by
          have h := sub_smul_dslope Θ z w
          rw [hΘz, sub_zero, smul_eq_mul] at h; exact h.symm
        rw [hfac]; exact mul_ne_zero (sub_ne_zero.mpr hwz) hdw
      have hev_per : (fun w => Q (p * w)) =ᶠ[𝓝[≠] z] Q := by
        have hopen_ball : ∀ᶠ w in 𝓝 z, ‖p * w‖ < R :=
          ((continuous_const.mul continuous_id).norm.tendsto z).eventually (gt_mem_nhds hpzR)
        filter_upwards [hev_ne, nhdsWithin_le_nhds hopen_ball,
          nhdsWithin_le_nhds (isOpen_ne.mem_nhds hz)] with w hΘw hpwR hw0
        have hΘpw : Θ (p * w) ≠ 0 := by
          rw [hΘ_mul w hw0]; exact mul_ne_zero (mul_ne_zero hm hw0) hΘw
        simp only [hQdef, if_neg hΘpw, if_neg hΘw, hΦ_mul w hw0 hpwR, hΘ_mul w hw0]
        exact mul_div_mul_left _ _ (mul_ne_zero hm hw0)
      have hcontL : Tendsto (fun w => Q (p * w)) (𝓝[≠] z) (𝓝 (Q (p * z))) :=
        (((hQ_an _ hpzD).continuousAt.comp (continuous_const.mul continuous_id).continuousAt).tendsto).mono_left
          nhdsWithin_le_nhds
      have hcontR : Tendsto Q (𝓝[≠] z) (𝓝 (Q z)) :=
        ((hQ_an _ hzD).continuousAt.tendsto).mono_left nhdsWithin_le_nhds
      exact tendsto_nhds_unique hcontL (hcontR.congr' hev_per.symm)
    · have hΘpz : Θ (p * z) ≠ 0 := by
        rw [hΘ_mul z hz]; exact mul_ne_zero (mul_ne_zero hm hz) hΘz
      simp only [hQdef, if_neg hΘpz, if_neg hΘz, hΦ_mul z hz hpzR, hΘ_mul z hz]
      exact mul_div_mul_left _ _ (mul_ne_zero hm hz)
  obtain ⟨c, hc⟩ := const_of_differentiableOn_puncturedBall_mul_periodic hR hp
    hQ_an.differentiableOn hQ_per
  refine ⟨c, fun z hzD => ?_⟩
  by_cases hΘz : Θ z = 0
  · rw [(hΦ_on_zeros z hzD hΘz).1, hΘz, mul_zero]
  · have hQz : Φ z / Θ z = c := by
      have := hc z hzD
      simpa [hQdef, if_neg hΘz] using this
    exact (div_eq_iff hΘz).mp hQz

end MultiplicativeEllipticLiouville
