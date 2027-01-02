import QOU.Transcendental.Zeta.MellinThetaZetaCut
import QOU.Transcendental.Zeta.ThetaPsiInversion
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The symmetric theta integral on `s > 1`, as a located cut

Riemann's fold: split the Mellin integral of `ψ` at `t = 1`, send the part on `(0, 1)` to `(1, ∞)`
by `t ↦ 1/t`, and use the inversion law `ψ(1/t) = √t ψ(t) + (√t − 1)/2`
(`ThetaPsiInversion`). With the two elementary integrals this gives, for real `s > 1`,
`∫₁^{N+1} (t^{s/2−1} + t^{(1−s)/2−1}) ψ(t) dt → π^{−s/2} Γ(s/2) Re ζ(s) + 1/s + 1/(1−s)`
as a located cut (`ConvergesTo`). This is the `s > 1` instance of the admitted structure
`CriticalStripInputs.StripThetaContinuation`; the continuation to `0 < s < 1` (identity theorem,
H3) is not claimed here.

Literature: Riemann (1859); Edwards §1.6. Archimedean step: T3 `theta_symmetric_cut`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.ThetaSymmetricCut

open QOU.Core.CutLimit MeasureTheory

theorem theta_symmetric_cut {s : ℝ} (hs : 1 < s) :
    ConvergesTo
      (fun N : ℕ => ∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1),
        (t ^ (s / 2 - 1) + t ^ ((1 - s) / 2 - 1)) *
          ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)))
      ((1 / Real.pi) ^ (s / 2) * Real.Gamma (s / 2) * (riemannZeta (s : ℂ)).re
        + 1 / s + 1 / (1 - s)) := by
  set ψ : ℝ → ℝ := fun t => ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)) with hψ
  have hsum : ∀ {b : ℝ}, 0 < b →
      Summable (fun n : ℕ => Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * b))) := by
    intro b hb
    have h := (summable_jacobiTheta₂_term_iff 0 (Complex.I * b)).2 (by simpa using hb)
    have h2 := summable_norm_iff.2 h
    have h3 : (fun n : ℤ => ‖jacobiTheta₂_term n 0 (Complex.I * b)‖) =
        fun n : ℤ => Real.exp (-Real.pi * b * (n : ℝ) ^ 2) := by
      funext n
      rw [norm_jacobiTheta₂_term]; simp; ring_nf
    rw [h3] at h2
    have := h2.comp_injective (i := fun n : ℕ => ((n : ℤ) + 1)) (fun x y h => by
      have h' : (x : ℤ) + 1 = (y : ℤ) + 1 := h
      omega)
    refine this.congr fun n => ?_
    simp only [Function.comp]; push_cast; ring_nf
  have hanti : AntitoneOn ψ (Set.Ioi 0) := by
    intro x hx y hy hxy
    exact (hsum hy).tsum_le_tsum (fun n => by
      apply Real.exp_le_exp.2
      have : 0 ≤ Real.pi * (((n : ℝ) + 1) ^ 2) := by positivity
      nlinarith) (hsum hx)
  have hψpos : ∀ {t : ℝ}, 0 < t → 0 ≤ ψ t := fun {t} ht =>
    tsum_nonneg fun n => (Real.exp_pos _).le
  have hint : ∀ (c δ Mx : ℝ), 0 < δ →
      IntegrableOn (fun t : ℝ => t ^ c * ψ t) (Set.Ioc δ Mx) := by
    intro c δ Mx hδ
    have hsub : Set.Ioc δ Mx ⊆ Set.Ioi 0 := fun x hx => lt_trans hδ hx.1
    have hc : ContinuousOn (fun t : ℝ => t ^ c) (Set.Ioc δ Mx) :=
      ContinuousOn.rpow_const continuousOn_id (fun x hx => Or.inl (ne_of_gt (hsub hx)))
    have hmψ : AEStronglyMeasurable ψ (volume.restrict (Set.Ioc δ Mx)) :=
      (aemeasurable_restrict_of_antitoneOn measurableSet_Ioc
        (hanti.mono hsub)).aestronglyMeasurable
    have hcI : IntegrableOn (fun t : ℝ => t ^ c) (Set.Ioc δ Mx) := by
      have hcc : ContinuousOn (fun t : ℝ => t ^ c) (Set.Icc δ Mx) :=
        ContinuousOn.rpow_const continuousOn_id
          (fun x hx => Or.inl (ne_of_gt (lt_of_lt_of_le hδ hx.1)))
      exact hcc.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
    refine Integrable.mono' (hcI.const_mul (ψ δ)) (hc.aestronglyMeasurable measurableSet_Ioc |>.mul hmψ) ?_
    refine (ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall fun x hx => ?_)
    have hx0 : 0 < x := hsub hx
    have h1 : ψ x ≤ ψ δ := hanti (Set.mem_Ioi.2 hδ) (Set.mem_Ioi.2 hx0) hx.1.le
    have h2 : 0 < x ^ c := Real.rpow_pos_of_pos hx0 c
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos h2, abs_of_nonneg (hψpos hx0), mul_comm (ψ δ)]
    exact mul_le_mul_of_nonneg_left h1 h2.le
  have hr : ∀ (c Mx : ℝ), IntegrableOn (fun t : ℝ => t ^ c) (Set.Ioc 1 Mx) := by
    intro c Mx
    have hcc : ContinuousOn (fun t : ℝ => t ^ c) (Set.Icc 1 Mx) :=
      ContinuousOn.rpow_const continuousOn_id
        (fun x hx => Or.inl (ne_of_gt (lt_of_lt_of_le one_pos hx.1)))
    exact hcc.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  set a : ℝ := s / 2 with ha
  have ha1 : 1 / 2 < a := by rw [ha]; linarith
  have hexp : (1 - s) / 2 - 1 = -a - 1 / 2 := by rw [ha]; ring
  set E : ℕ → ℝ := fun N =>
    (1 / 2) * ((((N : ℝ) + 1) ^ (-a - 1 / 2 + 1) - 1 ^ (-a - 1 / 2 + 1)) / (-a - 1 / 2 + 1))
      - (1 / 2) * ((((N : ℝ) + 1) ^ (-a - 1 + 1) - 1 ^ (-a - 1 + 1)) / (-a - 1 + 1)) with hE
  have hkey : ∀ N : ℕ, (∫ t in Set.Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1), t ^ (a - 1) * ψ t)
      = (∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), (t ^ (a - 1) + t ^ ((1 - s) / 2 - 1)) * ψ t)
        + E N := by
    intro N
    have hN : (0 : ℝ) < (N : ℝ) + 1 := by positivity
    have hN0 : (0 : ℝ) ≤ (N : ℝ) := Nat.cast_nonneg N
    have hδ : 0 < 1 / ((N : ℝ) + 1) := by positivity
    have h1N : (1 : ℝ) ≤ (N : ℝ) + 1 := by linarith
    have hδ1 : 1 / ((N : ℝ) + 1) ≤ 1 := by rw [div_le_one hN]; exact h1N
    have hsplit : (∫ t in Set.Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1), t ^ (a - 1) * ψ t)
        = (∫ t in Set.Ioc (1 / ((N : ℝ) + 1)) 1, t ^ (a - 1) * ψ t)
          + ∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), t ^ (a - 1) * ψ t := by
      rw [← intervalIntegral.integral_of_le (hδ1.trans h1N),
        ← intervalIntegral.integral_of_le hδ1, ← intervalIntegral.integral_of_le h1N,
        intervalIntegral.integral_add_adjacent_intervals]
      · exact (intervalIntegrable_iff_integrableOn_Ioc_of_le hδ1).2 (hint _ _ _ hδ)
      · exact (intervalIntegrable_iff_integrableOn_Ioc_of_le h1N).2 (hint _ _ _ one_pos)
    have hcv : (∫ t in Set.Ioc (1 / ((N : ℝ) + 1)) 1, t ^ (a - 1) * ψ t)
        = ∫ u in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), u ^ (-a - 1) * ψ (1 / u) := by
      have himg : (fun u : ℝ => u⁻¹) '' Set.Ioc 1 ((N : ℝ) + 1)
          = Set.Ico (1 / ((N : ℝ) + 1)) 1 := by
        ext y; constructor
        · rintro ⟨u, ⟨hu1, hu2⟩, rfl⟩
          have hu0 : 0 < u := by linarith
          refine ⟨?_, inv_lt_one_of_one_lt₀ hu1⟩
          rw [one_div]; exact inv_anti₀ hu0 hu2
        · rintro ⟨hy1, hy2⟩
          have hy0 : 0 < y := lt_of_lt_of_le hδ hy1
          refine ⟨y⁻¹, ⟨(one_lt_inv₀ hy0).2 hy2, ?_⟩, inv_inv y⟩
          rw [one_div] at hy1
          exact inv_le_of_inv_le₀ hN hy1
      have hc := integral_image_eq_integral_abs_deriv_smul
        (s := Set.Ioc (1 : ℝ) ((N : ℝ) + 1)) (f := fun u : ℝ => u⁻¹)
        (f' := fun u => -(u ^ 2)⁻¹) measurableSet_Ioc
        (fun x hx => (hasDerivAt_inv (by linarith [hx.1] : x ≠ 0)).hasDerivWithinAt)
        (fun x _ y _ h => inv_injective h) (fun t => t ^ (a - 1) * ψ t)
      rw [himg, integral_Ico_eq_integral_Ioo, ← integral_Ioc_eq_integral_Ioo] at hc
      rw [hc]
      refine setIntegral_congr_fun measurableSet_Ioc (fun u hu => ?_)
      have hu0 : 0 < u := by linarith [hu.1]
      simp only [smul_eq_mul, abs_neg]
      rw [abs_of_pos (by positivity), Real.inv_rpow hu0.le, one_div]
      have e : u ^ (-a - 1) = (u ^ (2 : ℝ) * u ^ (a - 1))⁻¹ := by
        rw [← Real.rpow_add hu0, ← Real.rpow_neg (by positivity)]
        congr 1; ring
      rw [e, Real.rpow_two, mul_inv]
      ring
    have hinv : (∫ u in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), u ^ (-a - 1) * ψ (1 / u))
        = (∫ u in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), u ^ ((1 - s) / 2 - 1) * ψ u) + E N := by
      rw [hexp]
      have hpt : ∀ u ∈ Set.Ioc (1 : ℝ) ((N : ℝ) + 1),
          u ^ (-a - 1) * ψ (1 / u)
            = u ^ (-a - 1 / 2) * ψ u + ((1 / 2) * u ^ (-a - 1 / 2) - (1 / 2) * u ^ (-a - 1)) := by
        intro u hu
        have hu0 : 0 < u := by linarith [hu.1]
        have hpi := QOU.Transcendental.Zeta.ThetaPsiInversion.psi_inversion hu0
        have hpi' : ψ (1 / u) = Real.sqrt u * ψ u + (Real.sqrt u - 1) / 2 := hpi
        have e : u ^ (-a - 1 / 2) = Real.sqrt u * u ^ (-a - 1) := by
          rw [Real.sqrt_eq_rpow, ← Real.rpow_add hu0]; congr 1; ring
        rw [hpi', e]; ring
      rw [setIntegral_congr_fun measurableSet_Ioc hpt]
      have i1 : IntegrableOn (fun u : ℝ => u ^ (-a - 1 / 2) * ψ u) (Set.Ioc 1 ((N : ℝ) + 1)) :=
        hint _ _ _ one_pos
      have i2 := (hr (-a - 1 / 2) ((N : ℝ) + 1)).const_mul (1 / 2)
      have i3 := (hr (-a - 1) ((N : ℝ) + 1)).const_mul (1 / 2)
      have i23 : Integrable (fun x : ℝ => 1 / 2 * x ^ (-a - 1 / 2) - 1 / 2 * x ^ (-a - 1))
          (volume.restrict (Set.Ioc 1 ((N : ℝ) + 1))) := i2.sub i3
      rw [integral_add i1 i23, integral_sub i2 i3, integral_const_mul, integral_const_mul]
      have hz : (0 : ℝ) ∉ Set.uIcc 1 ((N : ℝ) + 1) := by
        rw [Set.uIcc_of_le h1N]; intro h; linarith [h.1]
      have n1 : (-a - 1 / 2 : ℝ) ≠ -1 := by intro h; linarith
      have n2 : (-a - 1 : ℝ) ≠ -1 := by intro h; linarith
      have e1 : (∫ x in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), x ^ (-a - 1 / 2))
          = ((((N : ℝ) + 1) ^ (-a - 1 / 2 + 1) - 1 ^ (-a - 1 / 2 + 1)) / (-a - 1 / 2 + 1)) := by
        rw [← intervalIntegral.integral_of_le h1N]
        exact integral_rpow (Or.inr ⟨n1, hz⟩)
      have e2 : (∫ x in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), x ^ (-a - 1))
          = ((((N : ℝ) + 1) ^ (-a - 1 + 1) - 1 ^ (-a - 1 + 1)) / (-a - 1 + 1)) := by
        rw [← intervalIntegral.integral_of_le h1N]
        exact integral_rpow (Or.inr ⟨n2, hz⟩)
      rw [e1, e2]
    have hsym : (∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), (t ^ (a - 1) + t ^ ((1 - s) / 2 - 1)) * ψ t)
        = (∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), t ^ (a - 1) * ψ t)
          + ∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1), t ^ ((1 - s) / 2 - 1) * ψ t := by
      rw [← integral_add (hint _ _ _ one_pos) (hint _ _ _ one_pos)]
      exact setIntegral_congr_fun measurableSet_Ioc (fun t _ => by ring)
    rw [hsplit, hcv, hinv, hsym]; ring
  have hA := QOU.Transcendental.Zeta.MellinThetaZetaCut.mellin_theta_zeta_convergesTo hs
  have hAt : Filter.Tendsto
      (fun N : ℕ => ∫ t in Set.Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1), t ^ (a - 1) * ψ t)
      Filter.atTop
      (nhds ((1 / Real.pi) ^ (s / 2) * Real.Gamma (s / 2) * (riemannZeta (s : ℂ)).re)) := by
    refine Metric.tendsto_atTop.2 fun ε hε => ?_
    obtain ⟨N, hN⟩ := convergesTo_iff_tendstoEps.1 hA ε hε
    exact ⟨N, fun n hn => by simpa [Real.dist_eq] using hN n hn⟩
  have hlim : ∀ r : ℝ, r < 0 →
      Filter.Tendsto (fun N : ℕ => ((N : ℝ) + 1) ^ r) Filter.atTop (nhds 0) := by
    intro r hr
    have := (tendsto_rpow_neg_atTop (neg_pos.2 hr)).comp
      (Filter.tendsto_atTop_add_const_right Filter.atTop (1 : ℝ) tendsto_natCast_atTop_atTop)
    simpa [Function.comp_def] using this
  have hEt : Filter.Tendsto E Filter.atTop
      (nhds ((1 / 2) * ((0 - 1 ^ (-a - 1 / 2 + 1)) / (-a - 1 / 2 + 1))
        - (1 / 2) * ((0 - 1 ^ (-a - 1 + 1)) / (-a - 1 + 1)))) := by
    have h1 := (((hlim (-a - 1 / 2 + 1) (by linarith)).sub_const (1 ^ (-a - 1 / 2 + 1))).div_const
      (-a - 1 / 2 + 1)).const_mul (1 / 2)
    have h2 := (((hlim (-a - 1 + 1) (by linarith)).sub_const (1 ^ (-a - 1 + 1))).div_const
      (-a - 1 + 1)).const_mul (1 / 2)
    exact h1.sub h2
  have hs0 : s ≠ 0 := by intro h; linarith
  have hs1 : 1 - s ≠ 0 := by intro h; linarith
  have hr1 : (-a - 1 / 2 + 1) ≠ 0 := by intro h; linarith
  have hr2 : (-a - 1 + 1) ≠ 0 := by intro h; linarith
  have hElim : (1 / 2) * ((0 - 1 ^ (-a - 1 / 2 + 1)) / (-a - 1 / 2 + 1))
        - (1 / 2) * ((0 - 1 ^ (-a - 1 + 1)) / (-a - 1 + 1)) = -(1 / s) - 1 / (1 - s) := by
    rw [Real.one_rpow, Real.one_rpow]
    have e1 : (-a - 1 / 2 + 1) = (1 - s) / 2 := by rw [ha]; ring
    have e2 : (-a - 1 + 1) = -(s / 2) := by rw [ha]; ring
    rw [e1, e2]
    field_simp
    ring
  have hSt := hAt.sub hEt
  rw [hElim] at hSt
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hSt ε hε
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rw [Real.dist_eq, hkey n] at this
  have e : (∫ t in Set.Ioc (1 : ℝ) ((n : ℝ) + 1), (t ^ (s / 2 - 1) + t ^ ((1 - s) / 2 - 1)) *
      ∑' k : ℕ, Real.exp (-(Real.pi * (((k : ℝ) + 1) ^ 2) * t)))
      = ∫ t in Set.Ioc (1 : ℝ) ((n : ℝ) + 1), (t ^ (a - 1) + t ^ ((1 - s) / 2 - 1)) * ψ t := rfl
  rw [e]
  convert this using 2
  ring

end QOU.Transcendental.Zeta.ThetaSymmetricCut
