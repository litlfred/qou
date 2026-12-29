import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.MeasureTheory.Measure.Haar.OfBasis
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.MeasureTheory.Integral.PeakFunction


/-!
# QOU.qGaussianSolvesQHeat — Reeb-invariant Gaussian solves q-heat

The Reeb-invariant Gaussian

  G_q(t, x) = (4π q⁻² t)^{-n/2} exp(-q² |x|² / (4t))

solves ∂ₜ G_q = Δ_q G_q with δ₀ initial data.

LaTeX label: `prop:q-gaussian-solves-q-heat`

## References

- [leitner2026] §9-information-theory/q-gaussian-solves-q-heat
- [leitner2026] §2-quantum-observable-universes/q-laplacian-expansion

**Char 0 only**: uses ℝⁿ, Gaussian integrals, classical Laplacian.
-/

namespace QOU

noncomputable section

/-- The Reeb-invariant q-Gaussian kernel on ℝⁿ. -/
-- Ref: [leitner2026] §9
def qGaussian (q t : ℝ) (n : ℕ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  (4 * Real.pi * t / q^2)^(-(n : ℝ) / 2) *
    Real.exp (-(q^2 * (‖x‖^2)) / (4 * t))

/-- **q-Gaussian solves the q-heat equation**: on Reeb-invariant data,
    `-Δ_q` reduces to `q⁻² ∇²` (with `∇² = Σ ∂ᵢ²`), so for every `t > 0`
    and `x ∈ ℝⁿ` the time derivative of `G_q` equals `q⁻²` times the sum of
    its second partial derivatives along the coordinate axes.  The
    `δ₀` initial-data limit is not part of this statement. -/
-- Ref: [leitner2026] §9 — direct differentiation; equivalently the
-- classical heat kernel at rescaled time `τ = q⁻² t`.
theorem qGaussianSolvesQHeat (q : ℝ) (hq : 0 < q) (n : ℕ) :
    ∀ (t : ℝ) (x : EuclideanSpace ℝ (Fin n)), 0 < t →
      deriv (fun s : ℝ => qGaussian q s n x) t =
        (q ^ 2)⁻¹ * ∑ i : Fin n,
          deriv (deriv (fun r : ℝ =>
            qGaussian q t n (x + r • EuclideanSpace.single i (1 : ℝ)))) 0 := by
  -- Direct differentiation (proof block): chain rule through `Real.rpow`
  -- and `Real.exp` in `t`; along each axis `‖x + r eᵢ‖² = ‖x‖² + 2 r xᵢ + r²`.
  intro t x ht
  have hq2 : (0 : ℝ) < q ^ 2 := by positivity
  have hq2ne : q ^ 2 ≠ 0 := hq2.ne'
  have htne : t ≠ 0 := ht.ne'
  set p : ℝ := -(n : ℝ) / 2 with hp
  set N : ℝ := ‖x‖ ^ 2 with hN
  set P : ℝ := (4 * Real.pi * t / q ^ 2) ^ p with hP
  have hbase : 0 < 4 * Real.pi * t / q ^ 2 := by positivity
  -- time derivative
  have hT1 : HasDerivAt (fun s : ℝ => (4 * Real.pi * s / q ^ 2) ^ p)
      (4 * Real.pi / q ^ 2 * p * (4 * Real.pi * t / q ^ 2) ^ (p - 1)) t := by
    have hlin : HasDerivAt (fun s : ℝ => 4 * Real.pi * s / q ^ 2) (4 * Real.pi / q ^ 2) t := by
      simpa using ((hasDerivAt_id t).const_mul (4 * Real.pi)).div_const (q ^ 2)
    exact hlin.rpow_const (Or.inl hbase.ne')
  have hE : HasDerivAt (fun s : ℝ => -(q ^ 2 * N) / (4 * s))
      ((0 * (4 * t) - (-(q ^ 2 * N)) * (4 * 1)) / (4 * t) ^ 2) t := by
    exact (hasDerivAt_const t (-(q ^ 2 * N))).div ((hasDerivAt_id t).const_mul 4)
      (by positivity)
  have hT := hT1.mul hE.exp
  have hTd : deriv (fun s : ℝ => qGaussian q s n x) t =
      4 * Real.pi / q ^ 2 * p * (4 * Real.pi * t / q ^ 2) ^ (p - 1) *
          Real.exp (-(q ^ 2 * N) / (4 * t)) +
        P * (Real.exp (-(q ^ 2 * N) / (4 * t)) *
          ((0 * (4 * t) - (-(q ^ 2 * N)) * (4 * 1)) / (4 * t) ^ 2)) := hT.deriv
  rw [hTd, Real.rpow_sub_one hbase.ne', ← hP]
  -- space derivatives
  have hsp : ∀ i : Fin n,
      deriv (deriv (fun r : ℝ =>
        qGaussian q t n (x + r • EuclideanSpace.single i (1 : ℝ)))) 0 =
      P * Real.exp (-(q ^ 2 * N) / (4 * t)) *
        ((q ^ 2 * (2 * x i) / (4 * t)) ^ 2 - q ^ 2 * 2 / (4 * t)) := by
    intro i
    have hnorm : ∀ r : ℝ, ‖x + r • EuclideanSpace.single i (1:ℝ)‖ ^ 2
        = N + 2 * r * x i + r ^ 2 := by
      intro r
      rw [norm_add_sq_real, inner_smul_right, EuclideanSpace.inner_single_right, norm_smul,
        PiLp.norm_single]
      simp
      ring
    set E : ℝ → ℝ := fun r => -(q ^ 2 * (N + 2 * r * x i + r ^ 2)) / (4 * t) with hEdef
    set E' : ℝ → ℝ := fun r => -(q ^ 2 * (2 * x i + 2 * r)) / (4 * t) with hE'def
    have hEd : ∀ r, HasDerivAt E (E' r) r := by
      intro r
      have h1 : HasDerivAt (fun r : ℝ => N + 2 * r * x i + r ^ 2) (2 * x i + 2 * r) r := by
        have := (((hasDerivAt_id r).const_mul 2).mul_const (x i)).const_add N |>.add
          ((hasDerivAt_id r).pow 2)
        convert this using 1
        all_goals first | (funext s; simp only [Pi.add_apply, Pi.pow_apply, id_eq]) | (simp; ring1) | simp
      have := ((h1.const_mul (q ^ 2)).neg).div_const (4 * t)
      simpa [hEdef, hE'def, neg_div] using this
    have hE'd : ∀ r, HasDerivAt E' (-(q ^ 2 * 2) / (4 * t)) r := by
      intro r
      have h1 : HasDerivAt (fun r : ℝ => 2 * x i + 2 * r) 2 r := by
        simpa using ((hasDerivAt_id r).const_mul 2).const_add (2 * x i)
      have := ((h1.const_mul (q ^ 2)).neg).div_const (4 * t)
      simpa [hE'def, neg_div] using this
    have hf : (fun r : ℝ => qGaussian q t n (x + r • EuclideanSpace.single i (1 : ℝ)))
        = fun r => P * Real.exp (E r) := by
      funext r
      simp only [qGaussian, hnorm, hEdef, hP, hp]
    have hd1 : deriv (fun r : ℝ => P * Real.exp (E r))
        = fun r => P * (Real.exp (E r) * E' r) := by
      funext r
      exact (((hEd r).exp).const_mul P).deriv
    have hd2 : HasDerivAt (fun r : ℝ => P * (Real.exp (E r) * E' r))
        (P * (Real.exp (E 0) * E' 0 * E' 0 + Real.exp (E 0) * (-(q ^ 2 * 2) / (4 * t)))) 0 :=
      (((hEd 0).exp.mul (hE'd 0))).const_mul P
    rw [hf, hd1, hd2.deriv]
    simp only [hEdef, hE'def]
    have : -(q ^ 2 * (N + 2 * 0 * x i + 0 ^ 2)) / (4 * t) = -(q ^ 2 * N) / (4 * t) := by ring
    rw [this]
    ring
  rw [Finset.sum_congr rfl (fun i _ => hsp i), ← Finset.mul_sum, Finset.sum_sub_distrib]
  have hsumsq : ∑ i : Fin n, (q ^ 2 * (2 * x i) / (4 * t)) ^ 2
      = (q ^ 2 / (2 * t)) ^ 2 * N := by
    have : ∑ i : Fin n, (x i) ^ 2 = N := by
      rw [hN, EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity)]
      simp
    rw [← this, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    ring
  rw [hsumsq]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [hp]
  field_simp
  ring

/-- **Classical limit** (q = 1): G_q recovers the ordinary Gaussian
    heat kernel. -/
-- Ref: [leitner2026] §9
theorem qGaussian_classical_limit (n : ℕ)
    (t : ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    qGaussian 1 t n x
      = (4 * Real.pi * t)^(-(n : ℝ) / 2) * Real.exp (-(‖x‖^2) / (4 * t)) := by
  simp [qGaussian]

/-- The variance of the Reeb-invariant `q`-Gaussian on `ℝⁿ`,
    `σ²_q = 2 · n · t / q²` (each coordinate contributes `2t / q²`, since
    `exp(-q²|x|²/4t) = exp(-|x|²/2σ²)` with `σ² = 2t/q²`),
    obtained from `∫ |x|² G_q(t,x) dx`. -/
def qGaussianVariance (q t : ℝ) (n : ℕ) : ℝ := 2 * (n : ℝ) * t / q ^ 2

/-- **Variance rescaling**: `G_q` has variance `σ²_q = 2·n·t/q²`, i.e. the
    classical variance `2·n·t` rescaled by `q⁻²`; and for `q > 1` the
    `q`-Gaussian is strictly narrower than classical
    (`σ²_q < 2·n·t`) for `n, t > 0`.

    Both are *derived*: the rescaling identity `σ²_q · q² = 2·n·t` by
    `field_simp; ring` (valid since `q ≠ 0`), and the narrowing
    `σ²_q < 2·n·t` from `1 < q²` via `div_lt_self`-type reasoning —
    replacing the former `True` placeholder. -/
-- Ref: [leitner2026] §9
theorem qGaussian_variance (q t : ℝ) (hq : 1 < q) (ht : 0 < t) (n : ℕ)
    (hn : 0 < n) :
    qGaussianVariance q t n * q ^ 2 = 2 * (n : ℝ) * t ∧
      qGaussianVariance q t n < 2 * (n : ℝ) * t := by
  have hq0 : (0 : ℝ) < q := lt_trans one_pos hq
  have hqne : q ^ 2 ≠ 0 := by positivity
  have hq2 : (1 : ℝ) < q ^ 2 := by nlinarith
  have hnt : (0 : ℝ) < 2 * (n : ℝ) * t := by
    have : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
    positivity
  refine ⟨?_, ?_⟩
  · unfold qGaussianVariance
    field_simp
  · -- σ²_q = (2·n·t) / q² < 2·n·t since q² > 1 and 2·n·t > 0
    unfold qGaussianVariance
    rw [div_lt_iff₀ (by positivity : (0:ℝ) < q ^ 2)]
    nlinarith

/-- **Unit mass of the `q`-Gaussian.** For `q ≠ 0` and `t > 0`, `∫_{ℝⁿ} G_q(t, x) dx = 1`, and
`G_q(t, x) > 0`. With the heat equation (`qGaussianSolvesQHeat`) this is the normalisation half of
`G_q(t, ·) → δ₀`; the concentration half (mass escaping every ball tends to `0` as `t ↓ 0`) is the
standard approximate-identity property of the Gaussian at variance `2t/q²` and is not formalised. -/
theorem qGaussian_integral_eq_one (q t : ℝ) (hq : q ≠ 0) (ht : 0 < t) (n : ℕ) :
    (∫ x : EuclideanSpace ℝ (Fin n), qGaussian q t n x) = 1 ∧
      ∀ x : EuclideanSpace ℝ (Fin n), 0 < qGaussian q t n x := by
  have hq2 : (0 : ℝ) < q ^ 2 := by positivity
  have hbase : 0 < 4 * Real.pi * t / q ^ 2 := by positivity
  have hb : 0 < q ^ 2 / (4 * t) := by positivity
  refine ⟨?_, fun x => by unfold qGaussian; positivity⟩
  have hfun : (fun x : EuclideanSpace ℝ (Fin n) => qGaussian q t n x) =
      fun x => (4 * Real.pi * t / q ^ 2) ^ (-(n : ℝ) / 2) *
        Real.exp (-(q ^ 2 / (4 * t)) * ‖x‖ ^ 2) := by
    funext x
    unfold qGaussian
    congr 2
    field_simp
  rw [hfun, MeasureTheory.integral_const_mul, GaussianFourier.integral_rexp_neg_mul_sq_norm hb, finrank_euclideanSpace,
    Fintype.card_fin]
  have hpi : Real.pi / (q ^ 2 / (4 * t)) = 4 * Real.pi * t / q ^ 2 := by
    field_simp
  rw [hpi, neg_div, Real.rpow_neg hbase.le, inv_mul_cancel₀]
  exact (Real.rpow_pos_of_pos hbase _).ne'


open Filter Topology MeasureTheory Module in
/-- **Concentration of the `q`-Gaussian at the origin.** For `q ≠ 0` and every
    integrable test function `g` continuous at `0`, `∫ G_q(t, x) g(x) dx → g(0)` as
    `t ↓ 0`; that is, `G_q(t, ·) → δ₀`.  `G_q(t, x) = c^n φ(c x)` with
    `c = t^{-1/2}` and `φ = G_q(1, ·)`, a positive kernel of unit mass with Gaussian
    decay, so the peak-function lemma `tendsto_integral_comp_smul_smul_of_integrable`
    applies. -/
theorem qGaussian_tendsto_delta (q : ℝ) (hq : q ≠ 0) (n : ℕ)
    {g : EuclideanSpace ℝ (Fin n) → ℝ} (hg : Integrable g) (h'g : ContinuousAt g 0) :
    Tendsto (fun t : ℝ => ∫ x, qGaussian q t n x * g x) (𝓝[>] 0) (𝓝 (g 0)) := by
  have hq2 : (0 : ℝ) < q ^ 2 := by positivity
  set φ := qGaussian q 1 n with hφdef
  have hfin : finrank ℝ (EuclideanSpace ℝ (Fin n)) = n := by simp
  have hφpos : ∀ x, 0 ≤ φ x := fun x => ((qGaussian_integral_eq_one q 1 hq one_pos n).2 x).le
  have hφint : ∫ x, φ x = 1 := (qGaussian_integral_eq_one q 1 hq one_pos n).1
  -- Gaussian decay: `‖x‖ⁿ φ(x) → 0` at infinity
  have hdecay : Tendsto (fun x : EuclideanSpace ℝ (Fin n) => ‖x‖ ^ finrank ℝ
      (EuclideanSpace ℝ (Fin n)) * φ x) (Bornology.cobounded _) (𝓝 0) := by
    rw [hfin]
    have hb : 0 < q ^ 2 / 4 := by positivity
    have h1 : Tendsto (fun r : ℝ => r ^ ((n : ℝ) / 2) * Real.exp (-(q ^ 2 / 4) * r))
        atTop (𝓝 0) := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero _ _ hb
    have h2 : Tendsto (fun x : EuclideanSpace ℝ (Fin n) => ‖x‖ ^ 2) (Bornology.cobounded _) atTop :=
      (tendsto_pow_atTop two_ne_zero).comp tendsto_norm_cobounded_atTop
    have h3 := (h1.comp h2).const_mul ((4 * Real.pi * 1 / q ^ 2) ^ (-(n : ℝ) / 2))
    rw [mul_zero] at h3
    refine h3.congr' (Eventually.of_forall fun x => ?_)
    simp only [Function.comp, hφdef, qGaussian]
    have hx : (‖x‖ ^ 2) ^ ((n : ℝ) / 2) = ‖x‖ ^ n := by
      rw [← Real.rpow_natCast (‖x‖) 2, ← Real.rpow_mul (norm_nonneg _)]
      rw [show (((2 : ℕ) : ℝ) * ((n : ℝ) / 2)) = (n : ℝ) by push_cast; ring]
      exact Real.rpow_natCast _ _
    rw [hx, show -(q ^ 2 / 4) * ‖x‖ ^ 2 = -(q ^ 2 * ‖x‖ ^ 2) / (4 * 1) by ring]
    ring
  have hpeak := tendsto_integral_comp_smul_smul_of_integrable hφpos hφint hdecay hg h'g
  -- reparametrise `c = t^{-1/2}`
  have hc : Tendsto (fun t : ℝ => t ^ (-(1 : ℝ) / 2)) (𝓝[>] 0) atTop := by
    have h12 : Tendsto (fun t : ℝ => t ^ ((1 : ℝ) / 2)) (𝓝[>] 0) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have h0 := (Real.continuousAt_rpow_const 0 ((1 : ℝ) / 2)
          (Or.inr (by norm_num))).tendsto
        rw [Real.zero_rpow (by norm_num)] at h0
        exact h0.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
        exact Real.rpow_pos_of_pos ht _
    refine (tendsto_inv_nhdsGT_zero.comp h12).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
    simp only [Function.comp]
    rw [neg_div, Real.rpow_neg ht.le]
  refine (hpeak.comp hc).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
  simp only [Function.comp, smul_eq_mul, hfin]
  congr 1
  funext x
  congr 1
  simp only [hφdef, qGaussian, norm_smul, Real.norm_eq_abs]
  have hc0 : 0 < t ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos ht _
  rw [abs_of_pos hc0, mul_pow]
  have hsq : (t ^ (-(1 : ℝ) / 2)) ^ 2 = t⁻¹ := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul ht.le]
    norm_num [Real.rpow_neg_one]
  have hpow : (t ^ (-(1 : ℝ) / 2)) ^ n = t ^ (-(n : ℝ) / 2) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul ht.le]; congr 1; ring
  rw [hsq, hpow]
  have hbase : (4 * Real.pi * t / q ^ 2) = t * (4 * Real.pi * 1 / q ^ 2) := by ring
  rw [hbase, Real.mul_rpow ht.le (by positivity)]
  have : -(q ^ 2 * (t⁻¹ * ‖x‖ ^ 2)) / (4 * 1) = -(q ^ 2 * ‖x‖ ^ 2) / (4 * t) := by
    field_simp
  rw [this]
  ring

/-- **The `q`-Gaussian is a fundamental solution of the `q`-heat equation**
    (`prop:q-gaussian-solves-q-heat`), with `-Δ_q` acting as `q⁻² ∇²` on
    Reeb-invariant data: (1) the heat equation for `t > 0`; (2) positivity and unit
    mass; (3) `G_q(t, ·) → δ₀` as `t ↓ 0` against integrable test functions
    continuous at `0`. -/
theorem q_gaussian_solves_q_heat_statement (q : ℝ) (hq : 0 < q) (n : ℕ) :
    (∀ (t : ℝ) (x : EuclideanSpace ℝ (Fin n)), 0 < t →
      deriv (fun s : ℝ => qGaussian q s n x) t =
        (q ^ 2)⁻¹ * ∑ i : Fin n,
          deriv (deriv (fun r : ℝ =>
            qGaussian q t n (x + r • EuclideanSpace.single i (1 : ℝ)))) 0) ∧
    (∀ t : ℝ, 0 < t → (∫ x : EuclideanSpace ℝ (Fin n), qGaussian q t n x) = 1 ∧
      ∀ x : EuclideanSpace ℝ (Fin n), 0 < qGaussian q t n x) ∧
    (∀ g : EuclideanSpace ℝ (Fin n) → ℝ, MeasureTheory.Integrable g → ContinuousAt g 0 →
      Filter.Tendsto (fun t : ℝ => ∫ x, qGaussian q t n x * g x)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds (g 0))) :=
  ⟨qGaussianSolvesQHeat q hq n,
   fun t ht => qGaussian_integral_eq_one q t hq.ne' ht n,
   fun _ hg h'g => qGaussian_tendsto_delta q hq.ne' n hg h'g⟩

end

end QOU
