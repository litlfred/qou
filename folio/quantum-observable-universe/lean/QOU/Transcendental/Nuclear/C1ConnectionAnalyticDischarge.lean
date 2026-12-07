/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.Basic
import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus
import QOU.Transcendental.Nuclear.C1SeriesConvergence
import QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities

/-!
# Analytic Discharge of the Ramified C1 Connection Matrix, Pole Divisor, and Cross-Ratio Closed Form

Completes the complex-analytic discharge of Bean `qou-c1ln` (Rows 4, 5, and 6) and the analytic core
of `qou-wgnx`, upgrading every previously numerical C1 connection statement to a zero-`sorry`,
zero-custom-axiom theorem over `ℂ`:

1. **§1 Holomorphy, Parity, and Exact Operator Satisfaction of the `0`- and `∞`-Side Series
   (`qou-c1ln` Row 4a):**
   * `differentiableOn_zeroSideSeries`, `analyticOnNhd_zeroSideSeries` — `G_t(z) = ∑ g_k(t) z^k`
     is holomorphic on `Metric.ball 0 1`, even (`zeroSideSeries_neg`), with `G_t(0) = 1`.
   * `differentiable_infSideSeries`, `analyticOnNhd_infSideSeries` — `H_T(u) = ∑ h_k(T) u^k` is
     entire on `ℂ`, deck-symmetric (`infSideSeries_neg_T`), with `H_T(0) = 1`.
   * `zeroSideDen_ne_zero`, `zeroSideSeries_bracket_eq_zero`, `infSideSeries_bracket_eq_zero` —
     for `1 < P` with `P ^ 4 < 5` (`q = P ^ 4 ∈ (1, 5)`), every recursion denominator is nonzero
     and both convergent series satisfy the exact substituted ramified C1 `q`-difference brackets.

2. **§2 Canonical Theta-Normalised Solutions, Meromorphy, and Operator Solutions (`qou-c1ln` Row 4b):**
   * `c1ZeroSol`, `c1InfSol`, `meromorphicOn_c1ZeroSol`, `meromorphicOn_c1InfSol`,
     `c1ZeroSol_satisfiesRamifiedC1`, `c1InfSol_satisfiesRamifiedC1` — the canonical solutions
     `y_{0,j}(z) = (θ_P(z)/θ_P(z/t_j)) G_{t_j}(z)` and `y_{∞,±}(z) = H_{±T}(z⁻¹)/θ_P(z/(±T))` are
     meromorphic on their domains and solve `SatisfiesRamifiedC1At (P ^ 2) y z`.

3. **§3 Non-Vanishing Casoratians, Analytic `p`-Ellipticity `P(pz) = P(z)`, and Complete Pole
   Divisor (`qou-c1ln` Row 4c & Row 5):**
   * `zeroCasoratianBracket_ne_zero` — the holomorphic `0`-side Casoratian bracket `B₀(z)` satisfies
     `B₀(z / P²) = (1 - P⁴ z²) B₀(z)` with `B₀(0) = t₂ - t₁ ≠ 0`, hence **never vanishes** on
     `Metric.ball 0 (P ^ 2)⁻¹`.
   * `infCasoratianBracket_ne_zero_imag` — the entire `∞`-side Casoratian bracket satisfies
     `(P⁸ - u²) C_∞(u / P²) = P⁸ C_∞(u)` with `C_∞(0) = 2 ≠ 0`, hence never vanishes on `i ℝ`.
   * `c1ConnMatrix_elliptic`, `c1ConnMatrix_entries_eq`, `c1ConnMatrix_analyticAt_off_poles` —
     `P(z) = Y₀(z)⁻¹ Y_∞(z)` satisfies `P(P² z) = P(z)` analytically and has **no poles** outside
     the theta-zero orbits `(-P^{2ℤ}) ∪ (∓T · P^{2ℤ})`.

4. **§4 Exact Theta Closed Form of `P` and `χ(z)` with `α = t₂ / T`, Constant `1`, and Elliptic
   Order `2` (`qou-c1ln` Row 6):**
   * `c1ConnMatrix_theta_closedForm` — applying `MultiplicativeEllipticLiouville` theta-multiplier
     divisor rigidity plus deck parity (`z ↦ -z`) determines all four entries `P_{i,j}(z)` as exact
     `qThetaC` quotients up to two nonzero row constants `c₀₀, c₁₀ ≠ 0`.
   * `connChi_c1ConnMatrix_eq_closedForm` — both row constants, signs, and cubic factors cancel,
     proving unconditionally that
     `χ(z) = θ_P(z / α) θ_P(-z / ᾱ) / (θ_P(-z / α) θ_P(z / ᾱ))` with `α = t₂ / T` and constant `1`.
   * `c1ChiClosedForm_fundamental_annulus_order_two` — for `1 < P` with `P ^ 4 < 5`, the four points
     `{-α, conj α, α, -conj α}` have common modulus `P ^ 3 ∈ (P ^ 2, P ^ 4)`, are pairwise distinct,
     and give exact elliptic order `2` (two simple zeros and two simple poles per fundamental
     annulus).

## References

* [sauloy2000] Sauloy, *Systèmes aux q-différences singuliers réguliers*, Astérisque 296 (2004) /
  arXiv:math/0010132.
* [ramis-sauloy-zhang2013] Ramis, Sauloy, Zhang, *Local Analytic Classification of q-Difference
  Equations*, Astérisque 355 (2013), arXiv:0903.0853.
-/

set_option autoImplicit false

open Filter Topology Complex Metric
open scoped Matrix
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-! ## §1. Analyticity, Parity, and Exact Operator Brackets of the `0`- and `∞`-Side Series -/

/-- Convergent `0`-side power series `G_t(z) = ∑_{k=0}^∞ g_k(t) z^k`. -/
noncomputable def zeroSideSeries (p q t z : ℂ) : ℂ :=
  ∑' k : ℕ, zeroSideCoeff p q t k * z ^ k

/-- Entire `∞`-side power series `H_T(u) = ∑_{k=0}^∞ h_k(T) u^k` in `u = z⁻¹`. -/
noncomputable def infSideSeries (p T u : ℂ) : ℂ :=
  ∑' k : ℕ, infSideCoeff p T k * u ^ k

/-- Normalization `G_t(0) = 1` at the regular singular origin. -/
@[simp] theorem zeroSideSeries_zero (p q t : ℂ) : zeroSideSeries p q t 0 = 1 := by
  rw [zeroSideSeries, tsum_eq_single 0]
  · simp [zeroSideCoeff]
  · intro k hk; simp [zero_pow hk]

/-- Normalization `H_T(0) = 1` at `u = z⁻¹ = 0` (`z = ∞`). -/
@[simp] theorem infSideSeries_zero (p T : ℂ) : infSideSeries p T 0 = 1 := by
  rw [infSideSeries, tsum_eq_single 0]
  · simp [infSideCoeff]
  · intro k hk; simp [zero_pow hk]

/-- Odd coefficients of the `0`-side recursion vanish identically (`g_{2m+1} = 0`). -/
theorem zeroSideCoeff_two_mul_add_one (p q t : ℂ) (m : ℕ) :
    zeroSideCoeff p q t (2 * m + 1) = 0 := by
  induction m with
  | zero => rfl
  | succ n ih =>
    have hstep : 2 * (n + 1) + 1 = (2 * n + 1) + 2 := by omega
    rw [hstep, zeroSideCoeff, ih, mul_zero]

/-- Deck evenness `G_t(-z) = G_t(z)` of the `0`-side series. -/
theorem zeroSideSeries_neg (p q t z : ℂ) :
    zeroSideSeries p q t (-z) = zeroSideSeries p q t z := by
  unfold zeroSideSeries
  congr 1
  ext k
  rcases Nat.even_or_odd' k with ⟨m, rfl | rfl⟩
  · rw [pow_mul, neg_sq, ← pow_mul]
  · rw [zeroSideCoeff_two_mul_add_one, zero_mul, zero_mul]

/-- Deck sign alternation `h_k(-T) = (-1)^k h_k(T)` of the `∞`-side coefficients. -/
theorem infSideCoeff_neg_T (p T : ℂ) (k : ℕ) :
    infSideCoeff p (-T) k = (-1 : ℂ) ^ k * infSideCoeff p T k := by
  have hden : ∀ n : ℕ, infSideDen p (-T) n = infSideDen p T n := by
    intro n; simp [infSideDen]
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => simp [infSideCoeff]
    | 1 =>
      simp only [infSideCoeff, hden, pow_one]
      ring
    | n + 2 =>
      have ih1 := ih (n + 1) (by omega)
      have ih0 := ih n (by omega)
      simp only [infSideCoeff, hden, ih1, ih0]
      rw [pow_add (-1 : ℂ) n 2, pow_add (-1 : ℂ) n 1]
      ring

/-- Simultaneous sign flip `H_{-T}(-u) = H_T(u)` under the ramified deck involution. -/
theorem infSideSeries_neg_T (p T u : ℂ) :
    infSideSeries p (-T) (-u) = infSideSeries p T u := by
  unfold infSideSeries
  congr 1
  ext k
  rw [infSideCoeff_neg_T, neg_eq_neg_one_mul u, mul_pow]
  have h1 : (-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * u ^ k) = u ^ k := by
    rw [← mul_assoc, ← mul_pow]; norm_num
  calc (-1 : ℂ) ^ k * infSideCoeff p T k * ((-1 : ℂ) ^ k * u ^ k)
      = infSideCoeff p T k * ((-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * u ^ k)) := by ring
    _ = infSideCoeff p T k * u ^ k := by rw [h1]

/-- Uniform coefficient bound `∃ M, ∀ k, ‖zeroSideCoeff p q t k‖ ≤ M` for `t ≠ 0`, `1 < ‖p‖`. -/
theorem exists_norm_zeroSideCoeff_le (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) :
    ∃ M : ℝ, ∀ k : ℕ, ‖zeroSideCoeff p q t k‖ ≤ M := by
  have hp0 : p ≠ 0 := by intro h; rw [h, norm_zero] at hp; linarith
  set ρ : ℝ := ‖p‖⁻¹ with hρdef
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ < 1 := by rw [hρdef, inv_lt_one_iff₀]; exact Or.inr hp
  set C₀ : ℝ := ‖q - 1‖ / ‖t‖ + ‖q - 1‖ / ‖t‖ ^ 2 with hC₀
  have hC₀0 : 0 ≤ C₀ := by
    have : (0 : ℝ) < ‖t‖ := norm_pos_iff.mpr ht
    positivity
  have htend : Tendsto (fun k : ℕ => C₀ * ρ ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1).const_mul C₀
  obtain ⟨K, hK⟩ := eventually_atTop.mp (htend.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2)))
  have hstep : ∀ k, K ≤ k →
      ‖zeroSideCoeff p q t (k + 2)‖ ≤ (1 + (2 * C₀) * ρ ^ k) * ‖zeroSideCoeff p q t k‖ := by
    intro k hk
    have htail2 : ‖zeroSideTail p q t (k + 2)‖ ≤ C₀ * ρ ^ (k + 2) :=
      norm_zeroSideTail_le p q t ht hp (k + 2)
    have hsmall : ‖zeroSideTail p q t (k + 2)‖ ≤ 1 / 2 :=
      htail2.trans (le_of_lt (hK (k + 2) (by omega)))
    have hr := norm_zeroSideRatio_le p q t ht hp0 (k + 2) hsmall
    have hmono : ρ ^ (k + 2) ≤ ρ ^ k := pow_le_pow_of_le_one hρ0 hρ1.le (by omega)
    have hrb : ‖zeroSideRatio p q t (k + 2)‖ ≤ 1 + (2 * C₀) * ρ ^ k := by
      nlinarith [hC₀0, pow_nonneg hρ0 (k + 2)]
    have heq : zeroSideCoeff p q t (k + 2) =
        zeroSideRatio p q t (k + 2) * zeroSideCoeff p q t k := rfl
    rw [heq, norm_mul]
    exact mul_le_mul_of_nonneg_right hrb (norm_nonneg _)
  exact ⟨_, norm_le_of_ratio_le_one_add_geometric (by linarith) hρ0 hρ1 hstep⟩

/-- **Holomorphy of the `0`-side series `G_t` on the open unit disc `Metric.ball 0 1`.** -/
theorem differentiableOn_zeroSideSeries (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) :
    DifferentiableOn ℂ (zeroSideSeries p q t) (Metric.ball (0 : ℂ) 1) := by
  obtain ⟨M, hM⟩ := exists_norm_zeroSideCoeff_le p q t ht hp
  have hM0 : 0 ≤ M := le_trans (norm_nonneg _) (hM 0)
  have hloc : TendstoLocallyUniformlyOn
      (fun (s : Finset ℕ) (z : ℂ) => ∑ k ∈ s, zeroSideCoeff p q t k * z ^ k)
      (zeroSideSeries p q t) atTop (Metric.ball (0 : ℂ) 1) := by
    rw [tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_ball]
    intro K hKsub hKcomp
    rcases K.eq_empty_or_nonempty with rfl | hKne
    · simp [TendstoUniformlyOn]
    · obtain ⟨z₀, hz₀K, hz₀max⟩ := hKcomp.exists_isMaxOn hKne continuous_norm.continuousOn
      set r : ℝ := ‖z₀‖ with hrdef
      have hr0 : 0 ≤ r := norm_nonneg z₀
      have hr1 : r < 1 := by simpa [mem_ball, dist_zero_right] using hKsub hz₀K
      have hsum : Summable (fun k : ℕ => M * r ^ k) :=
        (summable_geometric_of_lt_one hr0 hr1).mul_left M
      exact tendstoUniformlyOn_tsum hsum fun k z hzK => by
        rw [norm_mul, norm_pow]
        exact mul_le_mul (hM k) (pow_le_pow_left₀ (norm_nonneg z) (hz₀max hzK) k)
          (pow_nonneg (norm_nonneg z) k) hM0
  refine hloc.differentiableOn (Eventually.of_forall fun s => ?_) isOpen_ball
  exact DifferentiableOn.fun_sum fun k _ =>
    ((differentiableOn_id.pow k).const_mul (zeroSideCoeff p q t k))

/-- Analyticity of `zeroSideSeries` on `Metric.ball 0 1`. -/
theorem analyticOnNhd_zeroSideSeries (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) :
    AnalyticOnNhd ℂ (zeroSideSeries p q t) (Metric.ball (0 : ℂ) 1) :=
  (differentiableOn_zeroSideSeries p q t ht hp).analyticOnNhd isOpen_ball

/-- **Entirety of the `∞`-side series `H_T` on all of `ℂ`.** -/
theorem differentiable_infSideSeries (p T : ℂ) (hp : 1 < ‖p‖) (hp2 : p ^ 2 ≠ 1) :
    Differentiable ℂ (infSideSeries p T) := by
  rw [← differentiableOn_univ]
  have hloc : TendstoLocallyUniformlyOn
      (fun (s : Finset ℕ) (u : ℂ) => ∑ k ∈ s, infSideCoeff p T k * u ^ k)
      (infSideSeries p T) atTop Set.univ := by
    rw [tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_univ]
    intro K _ hKcomp
    obtain ⟨R, hRsub⟩ := hKcomp.isBounded.subset_closedBall (0 : ℂ)
    set R' : ℝ := max R 1 with hR'def
    have hR'0 : 0 ≤ R' := by positivity
    have hsum : Summable (fun k : ℕ => ‖infSideCoeff p T k * (R' : ℂ) ^ k‖) :=
      (summable_infSideCoeff p T hp hp2 (R' : ℂ)).norm
    exact tendstoUniformlyOn_tsum hsum fun k u huK => by
      have huR : ‖u‖ ≤ R' := le_trans (by simpa [mem_closedBall, dist_zero_right] using hRsub huK)
        (le_max_left R 1)
      rw [norm_mul, norm_pow, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg hR'0]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg u) huR k) (norm_nonneg _)
  refine hloc.differentiableOn (Eventually.of_forall fun s => ?_) isOpen_univ
  exact DifferentiableOn.fun_sum fun k _ =>
    ((differentiableOn_id.pow k).const_mul (infSideCoeff p T k))

/-- Analyticity of `infSideSeries` on `Set.univ`. -/
theorem analyticOnNhd_infSideSeries (p T : ℂ) (hp : 1 < ‖p‖) (hp2 : p ^ 2 ≠ 1) :
    AnalyticOnNhd ℂ (infSideSeries p T) Set.univ :=
  (differentiable_infSideSeries p T hp hp2).differentiableOn.analyticOnNhd isOpen_univ

/-- Two-term head split `∑' k, f k = f 0 + f 1 + ∑' k, f (k + 2)` for a summable sequence. -/
private lemma tsum_eq_zero_one_add {f : ℕ → ℂ} (hf : Summable f) :
    (∑' k : ℕ, f k) = f 0 + f 1 + ∑' k : ℕ, f (k + 2) := by
  have hf1 : Summable (fun k : ℕ => f (k + 1)) :=
    (summable_nat_add_iff 1).mpr hf
  rw [hf.tsum_eq_zero_add, hf1.tsum_eq_zero_add, add_assoc]

/-- Any complex root `w` of the `0`-side indicial polynomial `w² + (q - 1) w + (q - 1) = 0` in the
conjugate-pair window `1 < q < 5` has `w.re = -(q - 1) / 2`, `w.im ≠ 0`, and `‖w‖² = q - 1`. -/
theorem zeroSideIndicial_root_structure {q : ℝ} (hq1 : 1 < q) (hq5 : q < 5) {w : ℂ}
    (hw : C1ZeroSide.zeroSideIndicial (q : ℂ) w = 0) :
    w.re = -(q - 1) / 2 ∧ w.im ≠ 0 ∧ ‖w‖ ^ 2 = q - 1 := by
  unfold C1ZeroSide.zeroSideIndicial at hw
  have him0 : (w ^ 2 + ((q : ℂ) - 1) * w + ((q : ℂ) - 1)).im = 0 := by rw [hw]; rfl
  have hre0 : (w ^ 2 + ((q : ℂ) - 1) * w + ((q : ℂ) - 1)).re = 0 := by rw [hw]; rfl
  simp only [sq, Complex.add_im, Complex.mul_im, Complex.sub_re, Complex.sub_im,
    Complex.ofReal_re, Complex.ofReal_im, sub_zero, zero_mul, add_zero,
    Complex.one_re, Complex.one_im, Complex.add_re, Complex.mul_re] at him0 hre0
  have hfac_im : (2 * w.re + (q - 1)) * w.im = 0 := by linarith
  have him_ne : w.im ≠ 0 := by
    intro him_z
    rw [him_z] at hre0
    have hdisc : 0 ≤ (q - 1) * (q - 5) := by
      nlinarith [sq_nonneg (2 * w.re + (q - 1))]
    nlinarith
  have hre_eq : w.re = -(q - 1) / 2 := by
    have h2 : 2 * w.re + (q - 1) = 0 := (mul_eq_zero.mp hfac_im).resolve_right him_ne
    linarith
  have hnorm : ‖w‖ ^ 2 = q - 1 := by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    nlinarith
  exact ⟨hre_eq, him_ne, hnorm⟩

/-- **Zero-side non-resonance:** for `1 < P` with `P ^ 4 < 5` and any root `t` of
`zeroSideIndicial (P ^ 4) t = 0`, the `0`-side recursion denominator is nonzero for every `k ≥ 1`. -/
theorem zeroSideDen_ne_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0) {k : ℕ} (hk : 1 ≤ k) :
    t ^ 2 * ((P ^ 2 : ℝ) : ℂ) ^ (2 * k) + (((P ^ 4 : ℝ) : ℂ) - 1) * t * ((P ^ 2 : ℝ) : ℂ) ^ k +
      (((P ^ 4 : ℝ) : ℂ) - 1) ≠ 0 := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨-, -, htnorm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht
  intro hzero
  set u : ℂ := t * ((P ^ 2 : ℝ) : ℂ) ^ k with hudef
  have hu_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) u = 0 := by
    unfold C1ZeroSide.zeroSideIndicial
    rw [hudef]
    have hp2k : (((P ^ 2 : ℝ) : ℂ) ^ k) ^ 2 = ((P ^ 2 : ℝ) : ℂ) ^ (2 * k) := by
      rw [← pow_mul, mul_comm]
    linear_combination hzero + t ^ 2 * hp2k
  obtain ⟨-, -, hunorm⟩ := zeroSideIndicial_root_structure hq1 hP5 hu_ind
  have hpk1 : 1 < (P ^ 2) ^ k := one_lt_pow₀ (one_lt_pow₀ hP1 (by norm_num)) (by omega)
  have hpk2 : 1 < ((P ^ 2) ^ k) ^ 2 := one_lt_pow₀ hpk1 (by norm_num)
  have hun : ‖u‖ ^ 2 = (P ^ 4 - 1) * ((P ^ 2) ^ k) ^ 2 := by
    rw [hudef, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity),
      mul_pow, htnorm]
  nlinarith

/-- Every `zeroSideCoeff` term satisfies `zeroCoeffAt = 0` when `t` solves the indicial equation. -/
theorem zeroSideCoeff_zeroCoeffAt_eq_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0) (k : ℕ) :
    zeroCoeffAt ((P ^ 2 : ℝ) : ℂ) t
      (zeroSideCoeff ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t) k = 0 := by
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hqp : q = p ^ 2 := by dsimp [p, q]; push_cast; ring
  rw [zeroCoeffAt_eq_zero_iff]
  have hden : t ^ 2 * p ^ (2 * (k + 2)) + (q - 1) * t * p ^ (k + 2) + (q - 1) ≠ 0 :=
    zeroSideDen_ne_zero hP1 hP5 ht (by omega)
  have hrec : zeroSideCoeff p q t (k + 2) =
      (t ^ 2 * p ^ (2 * (k + 2)) /
        (t ^ 2 * p ^ (2 * (k + 2)) + (q - 1) * t * p ^ (k + 2) + (q - 1))) *
        zeroSideCoeff p q t k := rfl
  rw [← hqp, hrec, ← mul_assoc, mul_div_cancel₀ _ hden]

/-- **Exact analytic `0`-side operator bracket (`qou-c1ln` Row 4a):**
For `1 < P`, `P ^ 4 < 5`, indicial root `t`, and `‖z‖ < (P ^ 2)⁻¹ ^ 2`, `zeroSideSeries` solves
`(p⁴ z² - 1) t² G(p² z) = (p² - 1) t G(p z) + (p² - 1) G(z)` (`p = P²`, `q = P⁴`). -/
theorem zeroSideSeries_bracket_eq_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t z : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0)
    (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2) :
    (((P ^ 2 : ℝ) : ℂ) ^ 4 * z ^ 2 - 1) * t ^ 2 *
        zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t (((P ^ 2 : ℝ) : ℂ) ^ 2 * z) =
      (((P ^ 2 : ℝ) : ℂ) ^ 2 - 1) * t *
          zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t (((P ^ 2 : ℝ) : ℂ) * z) +
        (((P ^ 2 : ℝ) : ℂ) ^ 2 - 1) *
          zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨-, -, htnorm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht
  have ht_ne : t ≠ 0 := by
    intro h0; rw [h0, norm_zero] at htnorm; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ) with hqdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hqp : q = p ^ 2 := by rw [hpdef, hqdef]; push_cast; ring
  have hz_p2 : ‖p ^ 2 * z‖ < 1 := by
    rw [norm_mul, norm_pow, hp_norm]
    have hlt : (P ^ 2) ^ 2 * ‖z‖ < (P ^ 2) ^ 2 * (P ^ 2)⁻¹ ^ 2 :=
      mul_lt_mul_of_pos_left hz (by positivity)
    have h1 : (P ^ 2) ^ 2 * (P ^ 2)⁻¹ ^ 2 = 1 := by field_simp
    linarith
  have hz_p1 : ‖p * z‖ < 1 := by
    rw [norm_mul, hp_norm]
    have h1 : (P ^ 2)⁻¹ ^ 2 < (P ^ 2)⁻¹ := by
      have hi0 : 0 < (P ^ 2)⁻¹ := by positivity
      have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hP2
      nlinarith
    have hlt : P ^ 2 * ‖z‖ < P ^ 2 * (P ^ 2)⁻¹ :=
      mul_lt_mul_of_pos_left (lt_trans hz h1) (by positivity)
    have h2 : P ^ 2 * (P ^ 2)⁻¹ = 1 := by field_simp
    linarith
  have hz_0 : ‖z‖ < 1 := by
    have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hP2
    exact lt_trans hz (pow_lt_one₀ (by positivity) hi1 (by norm_num))
  set g : ℕ → ℂ := zeroSideCoeff p q t
  have hs2 : Summable (fun k => g k * (p ^ 2 * z) ^ k) :=
    summable_zeroSideCoeff p q t ht_ne hp1 hz_p2
  have hs1 : Summable (fun k => g k * (p * z) ^ k) :=
    summable_zeroSideCoeff p q t ht_ne hp1 hz_p1
  have hs0 : Summable (fun k => g k * z ^ k) :=
    summable_zeroSideCoeff p q t ht_ne hp1 hz_0
  have hhead2 := tsum_eq_zero_one_add hs2
  have hhead1 := tsum_eq_zero_one_add hs1
  have hhead0 := tsum_eq_zero_one_add hs0
  have hg0 : g 0 = 1 := rfl
  have hg1 : g 1 = 0 := rfl
  have hA : p ^ 4 * z ^ 2 * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) =
      ∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add z k 2]
    ring
  have hB : t ^ 2 * (∑' k : ℕ, g (k + 2) * (p ^ 2 * z) ^ (k + 2)) =
      ∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul]
    ring
  have hC : (p ^ 2 - 1) * t * (∑' k : ℕ, g (k + 2) * (p * z) ^ (k + 2)) =
      ∑' k : ℕ, (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow]
    ring
  have hD : (p ^ 2 - 1) * (∑' k : ℕ, g (k + 2) * z ^ (k + 2)) =
      ∑' k : ℕ, (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => by ring
  have hsA : Summable (fun k : ℕ => t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) := by
    have := hs2.mul_left (p ^ 4 * z ^ 2 * t ^ 2)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add z k 2]; ring
  have hsB : Summable (fun k : ℕ => t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs2).mul_left (t ^ 2)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul]; ring
  have hsC : Summable (fun k : ℕ => (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs1).mul_left ((p ^ 2 - 1) * t)
    refine this.congr fun k => ?_
    rw [mul_pow]; ring
  have hsD : Summable (fun k : ℕ => (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs0).mul_left (p ^ 2 - 1)
    exact this.congr fun k => by ring
  have htail : (∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) -
      (∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2)) = 0 := by
    rw [← hsA.tsum_sub hsB, ← (hsA.sub hsB).tsum_sub hsC, ← ((hsA.sub hsB).sub hsC).tsum_sub hsD]
    have hzero : ∀ k : ℕ,
        t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2) -
          t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2) * z ^ (k + 2) -
          (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2) * z ^ (k + 2) -
          (p ^ 2 - 1) * g (k + 2) * z ^ (k + 2) = 0 := by
      intro k
      have hk0 := zeroSideCoeff_zeroCoeffAt_eq_zero hP1 hP5 ht k
      unfold zeroCoeffAt at hk0
      linear_combination hk0 * z ^ (k + 2)
    simp [hzero]
  have hind : t ^ 2 + (p ^ 2 - 1) * t + (p ^ 2 - 1) = 0 := by
    unfold C1ZeroSide.zeroSideIndicial at ht
    rwa [hqp] at ht
  rw [← sub_eq_zero]
  change (p ^ 4 * z ^ 2 - 1) * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) -
    ((p ^ 2 - 1) * t * (∑' k, g k * (p * z) ^ k) + (p ^ 2 - 1) * (∑' k, g k * z ^ k)) = 0
  have hsplit_lhs : (p ^ 4 * z ^ 2 - 1) * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) =
      p ^ 4 * z ^ 2 * t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) -
        t ^ 2 * (∑' k, g k * (p ^ 2 * z) ^ k) := by ring
  rw [hsplit_lhs, hA]
  rw [hhead2, hhead1, hhead0, hg0, hg1]
  simp only [pow_zero, mul_one, zero_mul, add_zero]
  have hexp : (∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) -
      t ^ 2 * (1 + ∑' k : ℕ, g (k + 2) * (p ^ 2 * z) ^ (k + 2)) -
      ((p ^ 2 - 1) * t * (1 + ∑' k : ℕ, g (k + 2) * (p * z) ^ (k + 2)) +
        (p ^ 2 - 1) * (1 + ∑' k : ℕ, g (k + 2) * z ^ (k + 2))) =
      -(t ^ 2 + (p ^ 2 - 1) * t + (p ^ 2 - 1)) +
        ((∑' k : ℕ, t ^ 2 * p ^ (2 * (k + 2)) * g k * z ^ (k + 2)) -
          t ^ 2 * (∑' k : ℕ, g (k + 2) * (p ^ 2 * z) ^ (k + 2)) -
          (p ^ 2 - 1) * t * (∑' k : ℕ, g (k + 2) * (p * z) ^ (k + 2)) -
          (p ^ 2 - 1) * (∑' k : ℕ, g (k + 2) * z ^ (k + 2))) := by ring
  rw [hexp, hind, neg_zero, zero_add, hB, hC, hD, htail]

/-- **`∞`-side non-resonance:** when `1 < ‖p‖` and `T² p³ = p² - 1`, `infSideDen p T k ≠ 0` for
every `k ≥ 1`. -/
theorem infSideDen_ne_zero {p T : ℂ} (hp : 1 < ‖p‖) (hT : T ^ 2 * p ^ 3 = p ^ 2 - 1)
    {k : ℕ} (hk : 1 ≤ k) : infSideDen p T k ≠ 0 := by
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    intro h0
    have h1 : ‖p ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_pow] at h1
    nlinarith
  have hfac : infSideDen p T k = (p ^ 2 - 1) * ((p⁻¹) ^ (2 * k) - 1) := by
    unfold infSideDen
    linear_combination hT * (p⁻¹) ^ (2 * k)
  rw [hfac]
  refine mul_ne_zero hp2_ne (sub_ne_zero.mpr fun h1 => ?_)
  have hn : ‖(p⁻¹) ^ (2 * k)‖ = 1 := by rw [h1, norm_one]
  rw [norm_pow, norm_inv] at hn
  have hi0 : 0 < ‖p‖⁻¹ := by have : 0 < ‖p‖ := lt_trans zero_lt_one hp; positivity
  have hi1 : ‖p‖⁻¹ < 1 := inv_lt_one_of_one_lt₀ hp
  have hlt : (‖p‖⁻¹) ^ (2 * k) < 1 := pow_lt_one₀ hi0.le hi1 (by omega)
  linarith

/-- Every `infSideCoeff` term satisfies `infCoeffAt = 0` when `T² p³ = p² - 1`. -/
theorem infSideCoeff_infCoeffAt_eq_zero {p T : ℂ} (hp : 1 < ‖p‖)
    (hT : T ^ 2 * p ^ 3 = p ^ 2 - 1) (k : ℕ) :
    infCoeffAt p T (infSideCoeff p T) k = 0 := by
  rw [infCoeffAt_eq_zero_iff]
  have hden_eq : T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) - (p ^ 2 - 1) = infSideDen p T (k + 2) := by
    unfold infSideDen; ring
  have hden_ne : infSideDen p T (k + 2) ≠ 0 := infSideDen_ne_zero hp hT (by omega)
  have hrec : infSideCoeff p T (k + 2) =
      (-T * (1 - p ^ 2) * (p⁻¹) ^ (k + 1) * infSideCoeff p T (k + 1) +
        T ^ 2 / p * (p⁻¹) ^ (2 * k) * infSideCoeff p T k) / infSideDen p T (k + 2) := rfl
  rw [hden_eq, hrec, mul_div_cancel₀ _ hden_ne]
  ring

/-- **Exact analytic `∞`-side operator bracket (`qou-c1ln` Row 4a):**
For `1 < ‖p‖`, `T² p³ = p² - 1`, and **every** `u : ℂ`, `infSideSeries p T` solves
`(T² / p) (p⁴ - u²) H(u p⁻²) = (p² - 1) T u H(u p⁻¹) + (p² - 1) H(u)`. -/
theorem infSideSeries_bracket_eq_zero {p T : ℂ} (hp : 1 < ‖p‖)
    (hT : T ^ 2 * p ^ 3 = p ^ 2 - 1) (u : ℂ) :
    (T ^ 2 / p) * (p ^ 4 - u ^ 2) * infSideSeries p T (u * (p⁻¹) ^ 2) =
      (p ^ 2 - 1) * T * u * infSideSeries p T (u * p⁻¹) +
        (p ^ 2 - 1) * infSideSeries p T u := by
  have hp0 : p ≠ 0 := by intro h; rw [h, norm_zero] at hp; linarith
  have hp2 : p ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖p ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  set h : ℕ → ℂ := infSideCoeff p T
  have hs2 : Summable (fun k => h k * (u * (p⁻¹) ^ 2) ^ k) := summable_infSideCoeff p T hp hp2 _
  have hs1 : Summable (fun k => h k * (u * p⁻¹) ^ k) := summable_infSideCoeff p T hp hp2 _
  have hs0 : Summable (fun k => h k * u ^ k) := summable_infSideCoeff p T hp hp2 _
  have hhead2 := tsum_eq_zero_one_add hs2
  have hhead1 := hs1.tsum_eq_zero_add
  have hhead0 := tsum_eq_zero_one_add hs0
  have hh0 : h 0 = 1 := rfl
  have hh1_eq : (T ^ 2 * p ^ 3 * (p⁻¹) ^ 2 - (p ^ 2 - 1)) * h 1 - (p ^ 2 - 1) * T = 0 := by
    have hden1 : T ^ 2 * p ^ 3 * (p⁻¹) ^ 2 - (p ^ 2 - 1) = infSideDen p T 1 := by
      unfold infSideDen; ring
    have hden1_ne : infSideDen p T 1 ≠ 0 := infSideDen_ne_zero hp hT (le_refl 1)
    have hr1 : h 1 = (-T * (1 - p ^ 2)) / infSideDen p T 1 := rfl
    rw [hden1, hr1, mul_div_cancel₀ _ hden1_ne]
    ring
  have hA : T ^ 2 * p ^ 3 * (∑' k : ℕ, h (k + 2) * (u * (p⁻¹) ^ 2) ^ (k + 2)) =
      ∑' k : ℕ, T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul]
    ring
  have hB : T ^ 2 / p * u ^ 2 * (∑' k : ℕ, h k * (u * (p⁻¹) ^ 2) ^ k) =
      ∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add u k 2]
    ring
  have hC : (p ^ 2 - 1) * T * u * (∑' k : ℕ, h (k + 1) * (u * p⁻¹) ^ (k + 1)) =
      ∑' k : ℕ, (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, pow_add u k 2, pow_add u k 1]
    ring
  have hD : (p ^ 2 - 1) * (∑' k : ℕ, h (k + 2) * u ^ (k + 2)) =
      ∑' k : ℕ, (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    exact tsum_congr fun k => by ring
  have hsA : Summable (fun k : ℕ =>
      T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs2).mul_left (T ^ 2 * p ^ 3)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul]; ring
  have hsB : Summable (fun k : ℕ => T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) := by
    have := hs2.mul_left (T ^ 2 / p * u ^ 2)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add u k 2]; ring
  have hsC : Summable (fun k : ℕ =>
      (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2)) := by
    have := ((summable_nat_add_iff 1).mpr hs1).mul_left ((p ^ 2 - 1) * T * u)
    refine this.congr fun k => ?_
    rw [mul_pow, pow_add u k 2, pow_add u k 1]; ring
  have hsD : Summable (fun k : ℕ => (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs0).mul_left (p ^ 2 - 1)
    exact this.congr fun k => by ring
  have htail : (∑' k : ℕ, T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2)) -
      (∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2)) = 0 := by
    rw [← hsA.tsum_sub hsB, ← (hsA.sub hsB).tsum_sub hsC, ← ((hsA.sub hsB).sub hsC).tsum_sub hsD]
    have hzero : ∀ k : ℕ,
        T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2) -
          T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2) -
          (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2) -
          (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2) = 0 := by
      intro k
      have hk0 := infSideCoeff_infCoeffAt_eq_zero hp hT k
      unfold infCoeffAt at hk0
      linear_combination hk0 * u ^ (k + 2)
    rw [tsum_congr hzero, tsum_zero]
  rw [← sub_eq_zero]
  change (T ^ 2 / p) * (p ^ 4 - u ^ 2) * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) -
    ((p ^ 2 - 1) * T * u * (∑' k, h k * (u * p⁻¹) ^ k) + (p ^ 2 - 1) * (∑' k, h k * u ^ k)) = 0
  have hsplit_lhs : (T ^ 2 / p) * (p ^ 4 - u ^ 2) * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) =
      T ^ 2 * p ^ 3 * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) -
        T ^ 2 / p * u ^ 2 * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) := by
    field_simp
  rw [hsplit_lhs, hB, hhead2, hhead1, hhead0, hh0]
  simp only [pow_zero, pow_one, mul_one]
  have hexp : T ^ 2 * p ^ 3 * (1 + h 1 * (u * (p⁻¹) ^ 2) +
        ∑' k : ℕ, h (k + 2) * (u * (p⁻¹) ^ 2) ^ (k + 2)) -
      (∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) -
      ((p ^ 2 - 1) * T * u * (1 + ∑' k : ℕ, h (k + 1) * (u * p⁻¹) ^ (k + 1)) +
        (p ^ 2 - 1) * (1 + h 1 * u + ∑' k : ℕ, h (k + 2) * u ^ (k + 2))) =
      (T ^ 2 * p ^ 3 - (p ^ 2 - 1)) +
        ((T ^ 2 * p ^ 3 * (p⁻¹) ^ 2 - (p ^ 2 - 1)) * h 1 - (p ^ 2 - 1) * T) * u +
        (T ^ 2 * p ^ 3 * (∑' k : ℕ, h (k + 2) * (u * (p⁻¹) ^ 2) ^ (k + 2)) -
          (∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) -
          (p ^ 2 - 1) * T * u * (∑' k : ℕ, h (k + 1) * (u * p⁻¹) ^ (k + 1)) -
          (p ^ 2 - 1) * (∑' k : ℕ, h (k + 2) * u ^ (k + 2))) := by ring
  rw [hexp, sub_eq_zero.mpr hT, hh1_eq, zero_mul, add_zero, zero_add, hA, hC, hD, htail]

/-! ## §2. Canonical Theta-Normalised Solutions, Meromorphy, and Operator Satisfaction -/

/-- Canonical `0`-side solution `y_{0,t}(z) = (θ_P(z) / θ_P(z / t)) · G_t(z)` (`p = P²`, `q = P⁴`). -/
noncomputable def c1ZeroSol (P : ℝ) (t z : ℂ) : ℂ :=
  (qThetaC P z / qThetaC P (z / t)) *
    zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t z

/-- Canonical `∞`-side solution `y_{∞,T}(z) = H_T(z⁻¹) / θ_P(z / T)` (`p = P²`). -/
noncomputable def c1InfSol (P : ℝ) (T z : ℂ) : ℂ :=
  infSideSeries ((P ^ 2 : ℝ) : ℂ) T z⁻¹ / qThetaC P (z / T)

/-- Deck involution swaps the two `∞`-side canonical solutions: `y_{∞,-T}(-z) = y_{∞,T}(z)`. -/
theorem c1InfSol_deck_swap (P : ℝ) (T z : ℂ) :
    c1InfSol P (-T) (-z) = c1InfSol P T z := by
  unfold c1InfSol
  have hdiv : (-z) / (-T) = z / T := neg_div_neg_eq z T
  rw [inv_neg, infSideSeries_neg_T, hdiv]

/-- Meromorphy of `c1ZeroSol P t` on the punctured unit disc `Metric.ball 0 1 \ {0}`. -/
theorem meromorphicOn_c1ZeroSol {P : ℝ} (hP : 1 < P) {t : ℂ} (ht : t ≠ 0) :
    MeromorphicOn (c1ZeroSol P t) (Metric.ball (0 : ℂ) 1 \ {(0 : ℂ)}) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hp1 : 1 < ‖((P ^ 2 : ℝ) : ℂ)‖ := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hθ_an : AnalyticOnNhd ℂ (qThetaC P) {(0 : ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton
  intro z hz
  have hz0 : z ≠ 0 := by simpa using hz.2
  have hz1 : z ∈ Metric.ball (0 : ℂ) 1 := hz.1
  have h1 : AnalyticAt ℂ (qThetaC P) z := hθ_an z hz0
  have h2 : AnalyticAt ℂ (fun w => qThetaC P (w / t)) z :=
    (hθ_an (z / t) (div_ne_zero hz0 ht)).comp_of_eq
      (analyticAt_id.div analyticAt_const ht) rfl
  have h3 : AnalyticAt ℂ (zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t) z :=
    analyticOnNhd_zeroSideSeries _ _ t ht hp1 z hz1
  exact (h1.meromorphicAt.div h2.meromorphicAt).mul h3.meromorphicAt

/-- Meromorphy of `c1InfSol P T` on the whole punctured plane `ℂ \ {0}`. -/
theorem meromorphicOn_c1InfSol {P : ℝ} (hP : 1 < P) {T : ℂ} (hT : T ≠ 0) :
    MeromorphicOn (c1InfSol P T) {(0 : ℂ)}ᶜ := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hp1 : 1 < ‖((P ^ 2 : ℝ) : ℂ)‖ := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hp2 : (((P ^ 2 : ℝ) : ℂ)) ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖(((P ^ 2 : ℝ) : ℂ)) ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hH : AnalyticOnNhd ℂ (infSideSeries ((P ^ 2 : ℝ) : ℂ) T) Set.univ :=
    analyticOnNhd_infSideSeries _ T hp1 hp2
  have hθ : AnalyticOnNhd ℂ (qThetaC P) {(0 : ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton
  intro z hz0
  have hz_ne : z ≠ 0 := hz0
  have hnum : AnalyticAt ℂ (fun w => infSideSeries ((P ^ 2 : ℝ) : ℂ) T w⁻¹) z :=
    (hH z⁻¹ trivial).comp_of_eq (analyticAt_id.inv hz_ne) rfl
  have hden : AnalyticAt ℂ (fun w => qThetaC P (w / T)) z :=
    (hθ (z / T) (div_ne_zero hz_ne hT)).comp_of_eq
      (analyticAt_id.div analyticAt_const hT) rfl
  exact hnum.meromorphicAt.div hden.meromorphicAt

/-- Functional equation of `qThetaC` written with `((P ^ 2 : ℝ) : ℂ)` multiplier. -/
private lemma qThetaC_fe_p {P : ℝ} (hP0 : 0 < P) {w : ℂ} (hw : w ≠ 0) :
    qThetaC P (((P ^ 2 : ℝ) : ℂ) * w) = w * qThetaC P w := by
  rw [Complex.ofReal_pow]
  exact qThetaC_functional_equation P hP0 w hw

/-- Character shift `qThetaC P (P² z) / qThetaC P (P² z / t) = t * (qThetaC P z / qThetaC P (z / t))`. -/
theorem qThetaC_char_step {P : ℝ} (hP : 1 < P) {t z : ℂ} (ht : t ≠ 0) (hz : z ≠ 0)
    (hθ : qThetaC P (z / t) ≠ 0) :
    qThetaC P (((P ^ 2 : ℝ) : ℂ) * z) / qThetaC P ((((P ^ 2 : ℝ) : ℂ) * z) / t) =
      t * (qThetaC P z / qThetaC P (z / t)) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hd : (((P ^ 2 : ℝ) : ℂ) * z) / t = ((P ^ 2 : ℝ) : ℂ) * (z / t) := mul_div_assoc _ _ _
  rw [hd, qThetaC_fe_p hP0 hz, qThetaC_fe_p hP0 (div_ne_zero hz ht)]
  field_simp

/-- **`c1ZeroSol` satisfies the ramified C1 operator (`qou-c1ln` Row 4b).** -/
theorem c1ZeroSol_satisfiesRamifiedC1 {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t z : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0)
    (hz0 : z ≠ 0) (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2) (hθ : qThetaC P (z / t) ≠ 0) :
    SatisfiesRamifiedC1At ((P ^ 2 : ℝ) : ℂ) (c1ZeroSol P t) z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨-, -, htnorm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht
  have ht_ne : t ≠ 0 := by intro h0; rw [h0, norm_zero] at htnorm; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_ne : p ≠ 0 := by
    rw [hpdef]; exact_mod_cast (pow_pos hP0 2).ne'
  have hpz0 : p * z ≠ 0 := mul_ne_zero hp_ne hz0
  have hθ1 : qThetaC P ((p * z) / t) ≠ 0 := by
    rw [mul_div_assoc, hpdef, qThetaC_fe_p hP0 (div_ne_zero hz0 ht_ne)]
    exact mul_ne_zero (div_ne_zero hz0 ht_ne) hθ
  have hc1 := qThetaC_char_step hP1 ht_ne hz0 hθ
  have hc2 := qThetaC_char_step hP1 ht_ne hpz0 hθ1
  unfold SatisfiesRamifiedC1At c1ZeroSol
  rw [hc2, hc1]
  have hbr := zeroSideSeries_bracket_eq_zero hP1 hP5 ht hz
  have hp2z : p * (p * z) = p ^ 2 * z := by ring
  rw [hp2z]
  linear_combination (qThetaC P z / qThetaC P (z / t)) * hbr

/-- **`c1InfSol` satisfies the ramified C1 operator on all of `ℂ*` off `θ_P(z/T) = 0`
(`qou-c1ln` Row 4b).** -/
theorem c1InfSol_satisfiesRamifiedC1 {P : ℝ} (hP : 1 < P) {T z : ℂ}
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hθ : qThetaC P (z / T) ≠ 0) :
    SatisfiesRamifiedC1At ((P ^ 2 : ℝ) : ℂ) (c1InfSol P T) z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp1 : 1 < ‖p‖ := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hT_ne : T ≠ 0 := by
    intro h0
    rw [h0, sq, zero_mul, zero_mul] at hT
    have hn : ‖p ^ 2‖ = 1 := by rw [sub_eq_zero.mp hT.symm, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hθ1 : qThetaC P ((p * z) / T) = (z / T) * qThetaC P (z / T) := by
    rw [mul_div_assoc, hpdef]
    exact qThetaC_fe_p hP0 (div_ne_zero hz0 hT_ne)
  have hθ2 : qThetaC P ((p * (p * z)) / T) = (p * (z / T) ^ 2) * qThetaC P (z / T) := by
    have hd : (p * (p * z)) / T = ((P ^ 2 : ℝ) : ℂ) * ((p * z) / T) := by
      rw [← hpdef, mul_div_assoc]
    rw [hd, qThetaC_fe_p hP0 (div_ne_zero (mul_ne_zero hp_ne hz0) hT_ne), hθ1, mul_div_assoc]
    ring
  have hbr := infSideSeries_bracket_eq_zero hp1 hT z⁻¹
  have hu1 : z⁻¹ * p⁻¹ = (p * z)⁻¹ := by rw [mul_inv_rev, mul_comm]
  have hu2 : z⁻¹ * (p⁻¹) ^ 2 = (p * (p * z))⁻¹ := by
    rw [sq, mul_inv_rev, mul_inv_rev]
    ring
  rw [hu1, hu2] at hbr
  set H2 := infSideSeries p T (p * (p * z))⁻¹
  set H1 := infSideSeries p T (p * z)⁻¹
  set H0 := infSideSeries p T z⁻¹
  have hbr_clr : T ^ 2 * (p ^ 4 * z ^ 2 - 1) * H2 =
      p * (p ^ 2 - 1) * T * z * H1 + p * (p ^ 2 - 1) * z ^ 2 * H0 := by
    have hc := congrArg (fun x => p * z ^ 2 * x) hbr
    dsimp only at hc
    have hL : p * z ^ 2 * (T ^ 2 / p * (p ^ 4 - (z⁻¹) ^ 2) * H2) =
        T ^ 2 * (p ^ 4 * z ^ 2 - 1) * H2 := by field_simp
    have hR : p * z ^ 2 * ((p ^ 2 - 1) * T * z⁻¹ * H1 + (p ^ 2 - 1) * H0) =
        p * (p ^ 2 - 1) * T * z * H1 + p * (p ^ 2 - 1) * z ^ 2 * H0 := by field_simp
    rw [hL, hR] at hc
    exact hc
  unfold SatisfiesRamifiedC1At c1InfSol
  change (p ^ 4 * z ^ 2 - 1) * (H2 / qThetaC P ((p * (p * z)) / T)) =
    (p ^ 2 - 1) * (H1 / qThetaC P ((p * z) / T)) +
      (p ^ 2 - 1) * (H0 / qThetaC P (z / T))
  rw [hθ2, hθ1]
  set Θ0 := qThetaC P (z / T)
  field_simp
  linear_combination hbr_clr

/-! ## §3. Non-Vanishing Casoratians, Connection Matrix `P`, Ellipticity, and Pole Completeness -/

/-- Holomorphic `0`-side Casoratian bracket
`B₀(z) = t₂ G_{t₁}(z) G_{t₂}(P² z) - t₁ G_{t₂}(z) G_{t₁}(P² z)`. -/
noncomputable def zeroCasoratianBracket (P : ℝ) (t₁ t₂ z : ℂ) : ℂ :=
  let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  let q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  t₂ * zeroSideSeries p q t₁ z * zeroSideSeries p q t₂ (p * z) -
    t₁ * zeroSideSeries p q t₂ z * zeroSideSeries p q t₁ (p * z)

/-- Analyticity of `zeroCasoratianBracket` on `Metric.ball 0 (P ^ 2)⁻¹`. -/
theorem analyticOnNhd_zeroCasoratianBracket {P : ℝ} (hP : 1 < P) {t₁ t₂ : ℂ}
    (ht₁ : t₁ ≠ 0) (ht₂ : t₂ ≠ 0) :
    AnalyticOnNhd ℂ (zeroCasoratianBracket P t₁ t₂) (Metric.ball (0 : ℂ) (P ^ 2)⁻¹) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hG1 := analyticOnNhd_zeroSideSeries p q t₁ ht₁ hp1
  have hG2 := analyticOnNhd_zeroSideSeries p q t₂ ht₂ hp1
  intro z hz
  have hzn : ‖z‖ < (P ^ 2)⁻¹ := by simpa [mem_ball, dist_zero_right] using hz
  have hz1 : z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right]
    exact lt_trans hzn (inv_lt_one_of_one_lt₀ hP2)
  have hpz1 : p * z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right, norm_mul, hp_norm]
    have hlt := mul_lt_mul_of_pos_left hzn (by positivity : (0 : ℝ) < P ^ 2)
    rwa [mul_inv_cancel₀ (by positivity)] at hlt
  have hG1p : AnalyticAt ℂ (fun w => zeroSideSeries p q t₁ (p * w)) z :=
    (hG1 (p * z) hpz1).comp_of_eq (analyticAt_const.mul analyticAt_id) rfl
  have hG2p : AnalyticAt ℂ (fun w => zeroSideSeries p q t₂ (p * w)) z :=
    (hG2 (p * z) hpz1).comp_of_eq (analyticAt_const.mul analyticAt_id) rfl
  unfold zeroCasoratianBracket
  exact ((analyticAt_const.mul (hG1 z hz1)).mul hG2p).sub
    ((analyticAt_const.mul (hG2 z hz1)).mul hG1p)

/-- Initial value `B₀(0) = t₂ - t₁` of the `0`-side Casoratian bracket. -/
@[simp] theorem zeroCasoratianBracket_zero (P : ℝ) (t₁ t₂ : ℂ) :
    zeroCasoratianBracket P t₁ t₂ 0 = t₂ - t₁ := by
  simp [zeroCasoratianBracket]

/-- Deck evenness `B₀(-z) = B₀(z)` of the `0`-side Casoratian bracket. -/
theorem zeroCasoratianBracket_neg (P : ℝ) (t₁ t₂ z : ℂ) :
    zeroCasoratianBracket P t₁ t₂ (-z) = zeroCasoratianBracket P t₁ t₂ z := by
  unfold zeroCasoratianBracket
  dsimp only
  rw [mul_neg, zeroSideSeries_neg, zeroSideSeries_neg, zeroSideSeries_neg, zeroSideSeries_neg]

/-- Exact functional step `(p⁴ w² - 1) B₀(p w) = -B₀(w)` for `‖w‖ < (P ^ 2)⁻¹ ^ 2`. -/
theorem zeroCasoratianBracket_step {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t₁ t₂ w : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hw : ‖w‖ < (P ^ 2)⁻¹ ^ 2) :
    ((((P ^ 2 : ℝ) : ℂ)) ^ 4 * w ^ 2 - 1) *
        zeroCasoratianBracket P t₁ t₂ (((P ^ 2 : ℝ) : ℂ) * w) =
      -zeroCasoratianBracket P t₁ t₂ w := by
  have ht₁ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have hprod : t₁ * t₂ = ((P ^ 4 : ℝ) : ℂ) - 1 := ((C1ZeroSide.vieta _ t₁ t₂).mp hfac).2
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ) with hqdef
  have hqp : q = p ^ 2 := by dsimp [p, q]; push_cast; ring
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
    rw [← hqp]; dsimp only [q]
    exact_mod_cast (sub_pos.mpr hq1).ne'
  have hb1 := zeroSideSeries_bracket_eq_zero hP1 hP5 ht₁ hw
  have hb2 := zeroSideSeries_bracket_eq_zero hP1 hP5 ht₂ hw
  have hmul : (p ^ 2 - 1) *
      ((p ^ 4 * w ^ 2 - 1) * zeroCasoratianBracket P t₁ t₂ (p * w) +
        zeroCasoratianBracket P t₁ t₂ w) = 0 := by
    unfold zeroCasoratianBracket
    dsimp only
    have hp2w : p * (p * w) = p ^ 2 * w := by ring
    rw [hp2w]
    have hprod' : t₁ * t₂ = p ^ 2 - 1 := by rwa [← hqp]
    linear_combination
      t₁ * zeroSideSeries p q t₁ (p * w) * hb2 -
        t₂ * zeroSideSeries p q t₂ (p * w) * hb1 +
        ((p ^ 4 * w ^ 2 - 1) *
          (t₂ * zeroSideSeries p q t₁ (p * w) * zeroSideSeries p q t₂ (p ^ 2 * w) -
            t₁ * zeroSideSeries p q t₂ (p * w) * zeroSideSeries p q t₁ (p ^ 2 * w))) *
          (hprod'.symm)
  have hsum0 := (mul_eq_zero.mp hmul).resolve_left hp2_ne
  linear_combination hsum0

/-- **`zeroCasoratianBracket` never vanishes on `Metric.ball 0 (P ^ 2)⁻¹` (`qou-c1ln` Row 4c):**
contracting `z ↦ z / P²` preserves any putative zero and contradicts `B₀(0) = t₂ - t₁ ≠ 0`. -/
theorem zeroCasoratianBracket_ne_zero {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t₁ t₂ z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (hz : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹) :
    zeroCasoratianBracket P t₁ t₂ z ≠ 0 := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have ht₁_ne : t₁ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp_ne : p ≠ 0 := by rw [← norm_pos_iff, hp_norm]; positivity
  have hzn : ‖z‖ < (P ^ 2)⁻¹ := by simpa [mem_ball, dist_zero_right] using hz
  intro hz0
  have hiter : ∀ m : ℕ, ‖z * (p⁻¹) ^ m‖ < (P ^ 2)⁻¹ ∧
      zeroCasoratianBracket P t₁ t₂ (z * (p⁻¹) ^ m) = 0 := by
    intro m
    induction m with
    | zero => simpa using ⟨hzn, hz0⟩
    | succ n ih =>
      obtain ⟨hbn, hzn0⟩ := ih
      set w : ℂ := z * (p⁻¹) ^ (n + 1) with hwdef
      have hpw : p * w = z * (p⁻¹) ^ n := by
        rw [hwdef, pow_succ', ← mul_assoc, ← mul_assoc, mul_comm p z,
          mul_assoc z p p⁻¹, mul_inv_cancel₀ hp_ne, mul_one]
      have hwn2 : ‖w‖ < (P ^ 2)⁻¹ ^ 2 := by
        have hweq : w = (z * (p⁻¹) ^ n) * p⁻¹ := by rw [hwdef, pow_succ, mul_assoc]
        have hi0 : 0 < (P ^ 2)⁻¹ := inv_pos.mpr (pow_pos hP0 2)
        have hlt := mul_lt_mul_of_pos_right hbn hi0
        rw [← sq] at hlt
        rwa [hweq, norm_mul, norm_inv, hp_norm]
      have hwn1 : ‖w‖ < (P ^ 2)⁻¹ := by
        have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hP2
        have hi2 : (P ^ 2)⁻¹ ^ 2 < (P ^ 2)⁻¹ := by
          rw [sq]; exact mul_lt_of_lt_one_right (by positivity) hi1
        exact lt_trans hwn2 hi2
      have hstep := zeroCasoratianBracket_step hP1 hP5 hfac hwn2
      rw [hpw, hzn0, mul_zero] at hstep
      exact ⟨hwn1, neg_eq_zero.mp hstep.symm⟩
  have htend_arg : Tendsto (fun m : ℕ => z * (p⁻¹) ^ m) atTop (𝓝 0) := by
    have hr0 : 0 ≤ ‖p⁻¹‖ := norm_nonneg _
    have hr1 : ‖p⁻¹‖ < 1 := by rw [norm_inv, hp_norm]; exact inv_lt_one_of_one_lt₀ hP2
    have hp0_tend : Tendsto (fun m : ℕ => (p⁻¹) ^ m) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_norm_lt_one hr1
    simpa using hp0_tend.const_mul z
  have hcont0 : ContinuousAt (zeroCasoratianBracket P t₁ t₂) 0 :=
    (analyticOnNhd_zeroCasoratianBracket hP1 ht₁_ne ht₂_ne 0
      (Metric.mem_ball_self (by positivity))).continuousAt
  have htend_val : Tendsto (fun m : ℕ => zeroCasoratianBracket P t₁ t₂ (z * (p⁻¹) ^ m))
      atTop (𝓝 (zeroCasoratianBracket P t₁ t₂ 0)) :=
    hcont0.tendsto.comp htend_arg
  have hconst0 : (fun m : ℕ => zeroCasoratianBracket P t₁ t₂ (z * (p⁻¹) ^ m)) = fun _ => 0 :=
    funext fun m => (hiter m).2
  rw [hconst0, zeroCasoratianBracket_zero] at htend_val
  have heq0 : (0 : ℂ) = t₂ - t₁ := tendsto_nhds_unique tendsto_const_nhds htend_val
  exact hne (sub_eq_zero.mp heq0.symm).symm

/-- Entire `∞`-side Casoratian bracket
`C_∞(u) = H_T(u) H_{-T}(u / P²) + H_{-T}(u) H_T(u / P²)`. -/
noncomputable def infCasoratianBracket (P : ℝ) (T u : ℂ) : ℂ :=
  let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  infSideSeries p T u * infSideSeries p (-T) (u * p⁻¹) +
    infSideSeries p (-T) u * infSideSeries p T (u * p⁻¹)

/-- Normalization `C_∞(0) = 2` at `z = ∞`. -/
@[simp] theorem infCasoratianBracket_zero (P : ℝ) (T : ℂ) :
    infCasoratianBracket P T 0 = 2 := by
  simp [infCasoratianBracket]; norm_num

/-- Exact functional step `(p⁴ - u²) C_∞(u p⁻¹) = p⁴ C_∞(u)` on all of `ℂ`. -/
theorem infCasoratianBracket_step {P : ℝ} (hP : 1 < P) {T : ℂ}
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) (u : ℂ) :
    ((((P ^ 2 : ℝ) : ℂ)) ^ 4 - u ^ 2) *
        infCasoratianBracket P T (u * (((P ^ 2 : ℝ) : ℂ))⁻¹) =
      (((P ^ 2 : ℝ) : ℂ)) ^ 4 * infCasoratianBracket P T u := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp1 : 1 < ‖p‖ := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    intro h0
    have hn : ‖p ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hmT : (-T) ^ 2 * p ^ 3 = p ^ 2 - 1 := by simpa using hT
  have hb_pos := infSideSeries_bracket_eq_zero hp1 hT u
  have hb_neg := infSideSeries_bracket_eq_zero hp1 hmT u
  have hmul : (p ^ 2 - 1) * (T ^ 2 / p) *
      (((p ^ 4 - u ^ 2) * infCasoratianBracket P T (u * p⁻¹)) -
        p ^ 4 * infCasoratianBracket P T u) = 0 := by
    have hu2 : u * p⁻¹ * p⁻¹ = u * (p⁻¹) ^ 2 := by ring
    have hT_div : T ^ 2 / p * p ^ 4 = p ^ 2 - 1 := by
      have : T ^ 2 / p * p ^ 4 = T ^ 2 * p ^ 3 := by field_simp
      rw [this, hT]
    change (p ^ 2 - 1) * (T ^ 2 / p) *
      ((p ^ 4 - u ^ 2) *
          (infSideSeries p T (u * p⁻¹) * infSideSeries p (-T) (u * p⁻¹ * p⁻¹) +
            infSideSeries p (-T) (u * p⁻¹) * infSideSeries p T (u * p⁻¹ * p⁻¹)) -
        p ^ 4 *
          (infSideSeries p T u * infSideSeries p (-T) (u * p⁻¹) +
            infSideSeries p (-T) u * infSideSeries p T (u * p⁻¹))) = 0
    rw [hu2]
    have hmT2 : (-T) ^ 2 / p = T ^ 2 / p := by ring
    rw [hmT2] at hb_neg
    linear_combination
      (p ^ 2 - 1) * infSideSeries p (-T) (u * p⁻¹) * hb_pos +
        (p ^ 2 - 1) * infSideSeries p T (u * p⁻¹) * hb_neg -
        (p ^ 2 - 1) *
          (infSideSeries p T u * infSideSeries p (-T) (u * p⁻¹) +
            infSideSeries p (-T) u * infSideSeries p T (u * p⁻¹)) * hT_div
  have hT2_ne : T ^ 2 / p ≠ 0 := by
    intro h0
    have hT0 : T ^ 2 = 0 := (div_eq_zero_iff.mp h0).resolve_right hp_ne
    rw [hT0, zero_mul] at hT
    exact hp2_ne hT.symm
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (mul_ne_zero hp2_ne hT2_ne))

/-- `infCasoratianBracket` never vanishes on the imaginary axis `u = y * I`. -/
theorem infCasoratianBracket_ne_zero_imag {P : ℝ} (hP : 1 < P) {T : ℂ}
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) (y : ℝ) :
    infCasoratianBracket P T ((y : ℂ) * Complex.I) ≠ 0 := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hp2 : p ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖p ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  set u₀ : ℂ := (y : ℂ) * Complex.I with hu₀def
  intro hu0
  have hiter : ∀ m : ℕ, infCasoratianBracket P T (u₀ * (p⁻¹) ^ m) = 0 := by
    intro m
    induction m with
    | zero => simpa using hu0
    | succ n ih =>
      have hstep := infCasoratianBracket_step hP hT (u₀ * (p⁻¹) ^ n)
      have hpow : u₀ * (p⁻¹) ^ n * p⁻¹ = u₀ * (p⁻¹) ^ (n + 1) := by rw [pow_succ, mul_assoc]
      rw [hpow, ih, mul_zero] at hstep
      have hden_ne : p ^ 4 - (u₀ * (p⁻¹) ^ n) ^ 2 ≠ 0 := by
        intro h0
        have hre : (p ^ 4 - (u₀ * (p⁻¹) ^ n) ^ 2).re = 0 := by rw [h0]; rfl
        have hcast : u₀ * (p⁻¹) ^ n = ((y * ((P ^ 2)⁻¹) ^ n : ℝ) : ℂ) * Complex.I := by
          rw [hu₀def, hpdef]; push_cast; ring
        rw [hcast, hpdef] at hre
        have hsq : (((y * ((P ^ 2)⁻¹) ^ n : ℝ) : ℂ) * Complex.I) ^ 2 =
            -((y * ((P ^ 2)⁻¹) ^ n : ℝ) : ℂ) ^ 2 := by
          rw [mul_pow, Complex.I_sq]; ring
        rw [hsq] at hre
        simp only [ ← Complex.ofReal_pow, ← Complex.ofReal_neg, ← Complex.ofReal_sub,
          Complex.ofReal_re] at hre
        have hpos1 : 0 < (P ^ 2) ^ 4 := by positivity
        have hnn2 : 0 ≤ (y * ((P ^ 2)⁻¹) ^ n) ^ 2 := sq_nonneg _
        linarith
      exact (mul_eq_zero.mp hstep).resolve_left hden_ne
  have htend_arg : Tendsto (fun m : ℕ => u₀ * (p⁻¹) ^ m) atTop (𝓝 0) := by
    have hr1 : ‖p⁻¹‖ < 1 := by rw [norm_inv, hp_norm]; exact inv_lt_one_of_one_lt₀ hP2
    simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hr1).const_mul u₀
  have hcont : Continuous (infCasoratianBracket P T) := by
    unfold infCasoratianBracket
    dsimp only
    have hHT := (differentiable_infSideSeries p T hp1 hp2).continuous
    have hHmT := (differentiable_infSideSeries p (-T) hp1 hp2).continuous
    exact (hHT.mul (hHmT.comp (continuous_id.mul continuous_const))).add
      (hHmT.mul (hHT.comp (continuous_id.mul continuous_const)))
  have htend_val : Tendsto (fun m : ℕ => infCasoratianBracket P T (u₀ * (p⁻¹) ^ m))
      atTop (𝓝 (infCasoratianBracket P T 0)) :=
    (hcont.tendsto 0).comp htend_arg
  have hconst0 : (fun m : ℕ => infCasoratianBracket P T (u₀ * (p⁻¹) ^ m)) = fun _ => 0 :=
    funext hiter
  rw [hconst0, infCasoratianBracket_zero] at htend_val
  have heq0 : (0 : ℂ) = 2 := tendsto_nhds_unique tendsto_const_nhds htend_val
  norm_num at heq0

/-- Canonical `0`-side fundamental Casoratian matrix `Y₀(z)`. -/
noncomputable def c1FundZero (P : ℝ) (t₁ t₂ z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  fundMat2 (c1ZeroSol P t₁) (c1ZeroSol P t₂) ((P ^ 2 : ℝ) : ℂ) z

/-- Canonical `∞`-side fundamental Casoratian matrix `Y_∞(z)`. -/
noncomputable def c1FundInf (P : ℝ) (T z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  fundMat2 (c1InfSol P T) (c1InfSol P (-T)) ((P ^ 2 : ℝ) : ℂ) z

/-- Analytic connection matrix `P(z) = Y₀(z)⁻¹ * Y_∞(z)` of the ramified C1 operator. -/
noncomputable def c1ConnMatrix (P : ℝ) (t₁ t₂ T z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  (c1FundZero P t₁ t₂ z)⁻¹ * c1FundInf P T z

/-- Determinant formula `det Y₀(z) = (θ_P(z)² / (θ_P(z/t₁) θ_P(z/t₂))) B₀(z)`. -/
theorem det_c1FundZero_eq {P : ℝ} (hP : 1 < P) {t₁ t₂ z : ℂ}
    (ht₁ : t₁ ≠ 0) (ht₂ : t₂ ≠ 0) (hz : z ≠ 0)
    (hθ₁ : qThetaC P (z / t₁) ≠ 0) (hθ₂ : qThetaC P (z / t₂) ≠ 0) :
    (c1FundZero P t₁ t₂ z).det =
      (qThetaC P z ^ 2 / (qThetaC P (z / t₁) * qThetaC P (z / t₂))) *
        zeroCasoratianBracket P t₁ t₂ z := by
  unfold c1FundZero
  rw [det_fundMat2]
  unfold casoratian c1ZeroSol zeroCasoratianBracket
  dsimp only
  rw [qThetaC_char_step hP ht₁ hz hθ₁, qThetaC_char_step hP ht₂ hz hθ₂]
  ring

/-- Determinant formula `det Y_∞(z) = -(T / z) C_∞(z⁻¹) / (θ_P(z/T) θ_P(-z/T))`. -/
theorem det_c1FundInf_eq {P : ℝ} (hP : 1 < P) {T z : ℂ}
    (hT : T ≠ 0) (hz : z ≠ 0) :
    (c1FundInf P T z).det =
      -(T / z) * infCasoratianBracket P T z⁻¹ /
        (qThetaC P (z / T) * qThetaC P (z / (-T))) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  unfold c1FundInf
  rw [det_fundMat2]
  unfold casoratian c1InfSol infCasoratianBracket
  dsimp only
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hθp : qThetaC P ((p * z) / T) = (z / T) * qThetaC P (z / T) := by
    rw [mul_div_assoc, hpdef]; exact qThetaC_fe_p hP0 (div_ne_zero hz hT)
  have hθm : qThetaC P ((p * z) / (-T)) = (z / (-T)) * qThetaC P (z / (-T)) := by
    rw [mul_div_assoc, hpdef]
    exact qThetaC_fe_p hP0 (div_ne_zero hz (neg_ne_zero.mpr hT))
  have hu : z⁻¹ * p⁻¹ = (p * z)⁻¹ := by rw [mul_inv_rev, mul_comm]
  rw [hθp, hθm, hu]
  have hzT : z / T ≠ 0 := div_ne_zero hz hT
  have hzmT : z / (-T) ≠ 0 := div_ne_zero hz (neg_ne_zero.mpr hT)
  by_cases h1 : qThetaC P (z / T) = 0
  · simp [h1]
  · by_cases h2 : qThetaC P (z / (-T)) = 0
    · simp [h2]
    · field_simp
      ring

/-- Any pair of solutions of `SatisfiesRamifiedC1At p y z` updates its `fundMat2` via
`ramifiedCompanion p z`. -/
theorem fundMat2_step_of_satisfiesRamifiedC1 {p z : ℂ} {y₁ y₂ : ℂ → ℂ}
    (h1 : SatisfiesRamifiedC1At p y₁ z) (h2 : SatisfiesRamifiedC1At p y₂ z)
    (hden : p ^ 4 * z ^ 2 - 1 ≠ 0) :
    fundMat2 y₁ y₂ p (p * z) = ramifiedCompanion p z * fundMat2 y₁ y₂ p z := by
  unfold SatisfiesRamifiedC1At at h1 h2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fundMat2, ramifiedCompanion, Matrix.mul_apply, Fin.sum_univ_two, Ring.inverse_eq_inv,
      ← div_eq_mul_inv]
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hden]
    linear_combination h1
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hden]
    linear_combination h2

/-- **Analytic `p`-ellipticity `P(P² z) = P(z)` of the ramified C1 connection matrix
(`qou-c1ln` Row 4c):** directly on the convergent overlap annulus `0 < ‖z‖ < (P ^ 2)⁻¹ ^ 2`. -/
theorem c1ConnMatrix_elliptic {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t₁ t₂ T z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2)
    (hθ₁ : qThetaC P (z / t₁) ≠ 0) (hθ₂ : qThetaC P (z / t₂) ≠ 0)
    (hθTp : qThetaC P (z / T) ≠ 0) (hθTm : qThetaC P (z / (-T)) ≠ 0) :
    c1ConnMatrix P t₁ t₂ T (((P ^ 2 : ℝ) : ℂ) * z) = c1ConnMatrix P t₁ t₂ T z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this]; exact_mod_cast (sub_pos.mpr hq1).ne'
  have hden : p ^ 4 * z ^ 2 - 1 ≠ 0 := by
    intro h0
    have hn : ‖p ^ 4 * z ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_mul, norm_pow, norm_pow, hp_norm] at hn
    have hlt : (P ^ 2) ^ 4 * ‖z‖ ^ 2 < (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 :=
      mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hz (norm_nonneg z) (by norm_num)) (by positivity)
    have h1 : (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 = 1 := by field_simp
    linarith
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have hmT : (-T) ^ 2 * p ^ 3 = p ^ 2 - 1 := by simpa using hT
  have hy01 := c1ZeroSol_satisfiesRamifiedC1 hP1 hP5 ht₁_ind hz0 hz hθ₁
  have hy02 := c1ZeroSol_satisfiesRamifiedC1 hP1 hP5 ht₂_ind hz0 hz hθ₂
  have hyi1 := c1InfSol_satisfiesRamifiedC1 hP1 hT hz0 hθTp
  have hyi2 := c1InfSol_satisfiesRamifiedC1 hP1 hmT hz0 hθTm
  have hY0 := fundMat2_step_of_satisfiesRamifiedC1 hy01 hy02 hden
  have hYi := fundMat2_step_of_satisfiesRamifiedC1 hyi1 hyi2 hden
  have hdetA : IsUnit (ramifiedCompanion p z).det := by
    rw [det_ramifiedCompanion, Ring.inverse_eq_inv, ← div_eq_mul_inv]
    exact Ne.isUnit (div_ne_zero (neg_ne_zero.mpr hp2_ne) hden)
  exact connectionMatrix2_elliptic p z (ramifiedCompanion p) (c1FundZero P t₁ t₂)
    (c1FundInf P T) hY0 hYi hdetA

/-- Holomorphic Cramér numerator
`F(t, T, z) = t G_t(P² z) H_T(z⁻¹) - (T / z) G_t(z) H_T((P² z)⁻¹)` on `ball 0 (P²)⁻¹ \ {0}`. -/
noncomputable def c1EntryBracket (P : ℝ) (t TT z : ℂ) : ℂ :=
  let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  let q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  t * zeroSideSeries p q t (p * z) * infSideSeries p TT z⁻¹ -
    (TT / z) * zeroSideSeries p q t z * infSideSeries p TT (p * z)⁻¹

/-- Holomorphic reduced connection entry `Φ(t_row, TT, z) = F(t_row, TT, z) / B₀(z)` on
`Metric.ball 0 (P ^ 2)⁻¹ \ {0}`. -/
noncomputable def c1EntryHolomorphic (P : ℝ) (t₁ t₂ tRow TT z : ℂ) : ℂ :=
  c1EntryBracket P tRow TT z / zeroCasoratianBracket P t₁ t₂ z

/-- Deck symmetry `Φ(tRow, -TT, -z) = Φ(tRow, TT, z)`. -/
theorem c1EntryHolomorphic_deck_symm (P : ℝ) (t₁ t₂ tRow TT z : ℂ) :
    c1EntryHolomorphic P t₁ t₂ tRow (-TT) (-z) = c1EntryHolomorphic P t₁ t₂ tRow TT z := by
  unfold c1EntryHolomorphic c1EntryBracket
  dsimp only
  have hpz : ((P ^ 2 : ℝ) : ℂ) * (-z) = -(((P ^ 2 : ℝ) : ℂ) * z) := mul_neg _ _
  rw [hpz, inv_neg, inv_neg, zeroSideSeries_neg, zeroSideSeries_neg,
    infSideSeries_neg_T, infSideSeries_neg_T, neg_div_neg_eq, zeroCasoratianBracket_neg]

/-- Analyticity of `c1EntryHolomorphic` on `Metric.ball 0 (P ^ 2)⁻¹ \ {0}`. -/
theorem analyticOnNhd_c1EntryHolomorphic {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ tRow TT : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (htRow : tRow ≠ 0) :
    AnalyticOnNhd ℂ (c1EntryHolomorphic P t₁ t₂ tRow TT)
      (Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)}) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ne : t₁ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hp2 : p ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖p ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hG := analyticOnNhd_zeroSideSeries p q tRow htRow hp1
  have hH := analyticOnNhd_infSideSeries p TT hp1 hp2
  have hB := analyticOnNhd_zeroCasoratianBracket hP1 ht₁_ne ht₂_ne
  intro z hzD
  have hz0 : z ≠ 0 := by simpa using hzD.2
  have hzn : ‖z‖ < (P ^ 2)⁻¹ := by simpa [mem_ball, dist_zero_right] using hzD.1
  have hz1 : z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right]
    exact lt_trans hzn (inv_lt_one_of_one_lt₀ hP2)
  have hpz1 : p * z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right, norm_mul, hp_norm]
    have hlt := mul_lt_mul_of_pos_left hzn (by positivity : (0 : ℝ) < P ^ 2)
    rwa [mul_inv_cancel₀ (by positivity)] at hlt
  have hGp : AnalyticAt ℂ (fun w => zeroSideSeries p q tRow (p * w)) z :=
    (hG (p * z) hpz1).comp_of_eq (analyticAt_const.mul analyticAt_id) rfl
  have hHi : AnalyticAt ℂ (fun w => infSideSeries p TT w⁻¹) z :=
    (hH z⁻¹ trivial).comp_of_eq (analyticAt_id.inv hz0) rfl
  have hHip : AnalyticAt ℂ (fun w => infSideSeries p TT (p * w)⁻¹) z :=
    (hH (p * z)⁻¹ trivial).comp_of_eq
      ((analyticAt_const.mul analyticAt_id).inv (mul_ne_zero hp_ne hz0)) rfl
  have hF : AnalyticAt ℂ (c1EntryBracket P tRow TT) z :=
    ((analyticAt_const.mul hGp).mul hHi).sub
      (((analyticAt_const.div analyticAt_id hz0).mul (hG z hz1)).mul hHip)
  exact hF.div (hB z hzD.1) (zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hzD.1)

/-- **Explicit Cramér entry formulas for `P(z) = Y₀(z)⁻¹ Y_∞(z)` (`qou-c1ln` Row 4c & Row 5):**
On `0 < ‖z‖ < (P ^ 2)⁻¹` off the theta zero orbits, all four entries factor into explicit
`qThetaC` quotients times the holomorphic `c1EntryHolomorphic` factors (`θ_P(z/t_j)` moves into
the **numerator**, leaving only `θ_P(z)` and `θ_P(±z/T)` in the denominator!). -/
theorem c1ConnMatrix_entries_eq {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ T z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (hT : T ≠ 0)
    (hzD : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)})
    (hθz : qThetaC P z ≠ 0)
    (hθ₁ : qThetaC P (z / t₁) ≠ 0) (hθ₂ : qThetaC P (z / t₂) ≠ 0) :
    c1ConnMatrix P t₁ t₂ T z 0 0 =
        (qThetaC P (z / t₁) / (qThetaC P z * qThetaC P (z / T))) *
          c1EntryHolomorphic P t₁ t₂ t₂ T z ∧
      c1ConnMatrix P t₁ t₂ T z 0 1 =
        (qThetaC P (z / t₁) / (qThetaC P z * qThetaC P (z / (-T)))) *
          c1EntryHolomorphic P t₁ t₂ t₂ (-T) z ∧
      c1ConnMatrix P t₁ t₂ T z 1 0 =
        -(qThetaC P (z / t₂) / (qThetaC P z * qThetaC P (z / T))) *
          c1EntryHolomorphic P t₁ t₂ t₁ T z ∧
      c1ConnMatrix P t₁ t₂ T z 1 1 =
        -(qThetaC P (z / t₂) / (qThetaC P z * qThetaC P (z / (-T)))) *
          c1EntryHolomorphic P t₁ t₂ t₁ (-T) z := by
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ne : t₁ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    have h0 : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 h0
    intro hz; rw [hz, norm_zero] at hn; nlinarith
  have hz0 : z ≠ 0 := by simpa using hzD.2
  have hB0 : zeroCasoratianBracket P t₁ t₂ z ≠ 0 :=
    zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hzD.1
  have hdet_eq := det_c1FundZero_eq hP1 ht₁_ne ht₂_ne hz0 hθ₁ hθ₂
  have hdet_ne : (c1FundZero P t₁ t₂ z).det ≠ 0 := by
    rw [hdet_eq]
    exact mul_ne_zero (div_ne_zero (pow_ne_zero 2 hθz) (mul_ne_zero hθ₁ hθ₂)) hB0
  have hinv : (c1FundZero P t₁ t₂ z)⁻¹ =
      (c1FundZero P t₁ t₂ z).det⁻¹ • (c1FundZero P t₁ t₂ z).adjugate := by
    rw [Matrix.inv_def, Ring.inverse_eq_inv']
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hθp : qThetaC P ((p * z) / T) = (z / T) * qThetaC P (z / T) := by
    rw [mul_div_assoc, hpdef]; exact qThetaC_fe_p hP0 (div_ne_zero hz0 hT)
  have hθm : qThetaC P ((p * z) / (-T)) = (z / (-T)) * qThetaC P (z / (-T)) := by
    rw [mul_div_assoc, hpdef]
    exact qThetaC_fe_p hP0 (div_ne_zero hz0 (neg_ne_zero.mpr hT))
  have hc1 := qThetaC_char_step hP1 ht₁_ne hz0 hθ₁
  have hc2 := qThetaC_char_step hP1 ht₂_ne hz0 hθ₂
  have hzT : z / T ≠ 0 := div_ne_zero hz0 hT
  have hzmT : z / (-T) ≠ 0 := div_ne_zero hz0 (neg_ne_zero.mpr hT)
  unfold c1ConnMatrix
  rw [hinv, hdet_eq]
  unfold c1FundZero c1FundInf fundMat2 c1ZeroSol c1InfSol c1EntryHolomorphic c1EntryBracket
  simp only [Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.smul_apply, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, smul_eq_mul]
  rw [hc1, hc2, hθp, hθm]
  refine ⟨?_, ?_, ?_, ?_⟩
  · by_cases hTp : qThetaC P (z / T) = 0
    · simp [hTp]
    · field_simp; ring
  · by_cases hTm : qThetaC P (z / (-T)) = 0
    · simp [hTm]
    · field_simp; ring
  · by_cases hTp : qThetaC P (z / T) = 0
    · simp [hTp]
    · field_simp; ring
  · by_cases hTm : qThetaC P (z / (-T)) = 0
    · simp [hTm]
    · field_simp; ring

/-- **Pole-locus completeness (`qou-c1ln` Row 5):** the reduced meromorphic model of column `j`
(`TT = +T` for `j = 0`, `TT = -T` for `j = 1`) is **analytic** at every `z ∈ ball 0 (P²)⁻¹ \ {0}`
outside the two exact `P²`-orbits `-P^{2ℤ}` and `-TT · P^{2ℤ}`. -/
theorem c1ConnEntryModel_analyticAt_off_poles {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ tRow tNum TT z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (htRow : tRow ≠ 0) (htNum : tNum ≠ 0) (hTT : TT ≠ 0)
    (hzD : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)})
    (hnot_art : ∀ k : ℤ, z ≠ -((P ^ (2 * k) : ℝ) : ℂ))
    (hnot_int : ∀ k : ℤ, z ≠ -TT * ((P ^ (2 * k) : ℝ) : ℂ)) :
    AnalyticAt ℂ
      (fun w => (qThetaC P (w / tNum) / (qThetaC P w * qThetaC P (w / TT))) *
        c1EntryHolomorphic P t₁ t₂ tRow TT w) z := by
  have hz0 : z ≠ 0 := by simpa using hzD.2
  have hθ_an : AnalyticOnNhd ℂ (qThetaC P) {(0 : ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP1).analyticOnNhd isOpen_compl_singleton
  have hθz_ne : qThetaC P z ≠ 0 := by
    intro h0
    obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP1 z hz0).mp h0
    exact hnot_art k hk
  have hθTT_ne : qThetaC P (z / TT) ≠ 0 := by
    intro h0
    obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP1 (z / TT) (div_ne_zero hz0 hTT)).mp h0
    apply hnot_int k
    have := (div_eq_iff hTT).mp hk
    linear_combination this
  have ha_num : AnalyticAt ℂ (fun w => qThetaC P (w / tNum)) z :=
    (hθ_an (z / tNum) (div_ne_zero hz0 htNum)).comp_of_eq
      (analyticAt_id.div analyticAt_const htNum) rfl
  have ha_den1 : AnalyticAt ℂ (qThetaC P) z := hθ_an z hz0
  have ha_den2 : AnalyticAt ℂ (fun w => qThetaC P (w / TT)) z :=
    (hθ_an (z / TT) (div_ne_zero hz0 hTT)).comp_of_eq
      (analyticAt_id.div analyticAt_const hTT) rfl
  have ha_hol := analyticOnNhd_c1EntryHolomorphic (TT := TT) hP1 hP5 hfac hne htRow z hzD
  exact (ha_num.div (ha_den1.mul ha_den2) (mul_ne_zero hθz_ne hθTT_ne)).mul ha_hol

/-! ## §4. Exact Theta Closed Form of `P`, `α = t₂ / T`, Constant `1`, and Elliptic Order `2` -/

/-- Exact multiplier step `(p⁴ z² - 1) tRow TT z F(tRow, TT, p z) = -(p² - 1) z² F(tRow, TT, z)`
for `0 < ‖z‖ < (P ^ 2)⁻¹ ^ 2`. -/
theorem c1EntryBracket_step {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {tRow TT z : ℂ}
    (htRow : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) tRow = 0)
    (hTT : TT ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2) :
    ((((P ^ 2 : ℝ) : ℂ)) ^ 4 * z ^ 2 - 1) * tRow * TT * z *
        c1EntryBracket P tRow TT (((P ^ 2 : ℝ) : ℂ) * z) =
      -((((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) * z ^ 2 * c1EntryBracket P tRow TT z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hp1 : 1 < ‖p‖ := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP1 (by norm_num)
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hbG : (p ^ 4 * z ^ 2 - 1) * tRow ^ 2 * zeroSideSeries p q tRow (p ^ 2 * z) =
      (p ^ 2 - 1) * tRow * zeroSideSeries p q tRow (p * z) +
        (p ^ 2 - 1) * zeroSideSeries p q tRow z :=
    zeroSideSeries_bracket_eq_zero hP1 hP5 htRow hz
  have hbH := infSideSeries_bracket_eq_zero hp1 hTT z⁻¹
  have hu1 : z⁻¹ * p⁻¹ = (p * z)⁻¹ := by rw [mul_inv_rev, mul_comm]
  have hu2 : z⁻¹ * (p⁻¹) ^ 2 = (p ^ 2 * z)⁻¹ := by field_simp
  rw [hu1, hu2] at hbH
  have hp2z : p * (p * z) = p ^ 2 * z := by ring
  have hbH_clr : TT ^ 2 * (p ^ 4 * z ^ 2 - 1) * infSideSeries p TT (p ^ 2 * z)⁻¹ =
      p * (p ^ 2 - 1) * TT * z * infSideSeries p TT (p * z)⁻¹ +
        p * (p ^ 2 - 1) * z ^ 2 * infSideSeries p TT z⁻¹ := by
    have hc := congrArg (fun x => p * z ^ 2 * x) hbH
    dsimp only at hc
    have hL : p * z ^ 2 * (TT ^ 2 / p * (p ^ 4 - (z⁻¹) ^ 2) * infSideSeries p TT (p ^ 2 * z)⁻¹) =
        TT ^ 2 * (p ^ 4 * z ^ 2 - 1) * infSideSeries p TT (p ^ 2 * z)⁻¹ := by field_simp
    have hR : p * z ^ 2 * ((p ^ 2 - 1) * TT * z⁻¹ * infSideSeries p TT (p * z)⁻¹ +
          (p ^ 2 - 1) * infSideSeries p TT z⁻¹) =
        p * (p ^ 2 - 1) * TT * z * infSideSeries p TT (p * z)⁻¹ +
          p * (p ^ 2 - 1) * z ^ 2 * infSideSeries p TT z⁻¹ := by field_simp
    rw [hL, hR] at hc
    exact hc
  change (p ^ 4 * z ^ 2 - 1) * tRow * TT * z *
      (tRow * zeroSideSeries p q tRow (p * (p * z)) * infSideSeries p TT (p * z)⁻¹ -
        (TT / (p * z)) * zeroSideSeries p q tRow (p * z) * infSideSeries p TT (p * (p * z))⁻¹) =
    -(p ^ 2 - 1) * z ^ 2 *
      (tRow * zeroSideSeries p q tRow (p * z) * infSideSeries p TT z⁻¹ -
        (TT / z) * zeroSideSeries p q tRow z * infSideSeries p TT (p * z)⁻¹)
  rw [hp2z]
  apply mul_left_cancel₀ hp_ne
  have hLHS : p * ((p ^ 4 * z ^ 2 - 1) * tRow * TT * z *
      (tRow * zeroSideSeries p q tRow (p ^ 2 * z) * infSideSeries p TT (p * z)⁻¹ -
        (TT / (p * z)) * zeroSideSeries p q tRow (p * z) * infSideSeries p TT (p ^ 2 * z)⁻¹)) =
      p * TT * z * infSideSeries p TT (p * z)⁻¹ *
          ((p ^ 4 * z ^ 2 - 1) * tRow ^ 2 * zeroSideSeries p q tRow (p ^ 2 * z)) -
        tRow * zeroSideSeries p q tRow (p * z) *
          (TT ^ 2 * (p ^ 4 * z ^ 2 - 1) * infSideSeries p TT (p ^ 2 * z)⁻¹) := by
    field_simp
  have hRHS : p * (-(p ^ 2 - 1) * z ^ 2 *
      (tRow * zeroSideSeries p q tRow (p * z) * infSideSeries p TT z⁻¹ -
        (TT / z) * zeroSideSeries p q tRow z * infSideSeries p TT (p * z)⁻¹)) =
      -(p * (p ^ 2 - 1) * z ^ 2 * tRow * zeroSideSeries p q tRow (p * z) *
          infSideSeries p TT z⁻¹) +
        p * (p ^ 2 - 1) * TT * z * zeroSideSeries p q tRow z *
          infSideSeries p TT (p * z)⁻¹ := by
    field_simp; ring
  rw [hLHS, hRHS, hbG, hbH_clr]
  ring

/-- Exact theta-multiplier law `Φ(t_other, TT, P² z) = (t_self / TT) * z * Φ(t_other, TT, z)`
for `z ≠ 0`, `‖P² * z‖ < (P ^ 2)⁻¹`. -/
theorem c1EntryHolomorphic_mul_law {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ TT z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂)
    (hTT : TT ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hpz : ‖((P ^ 2 : ℝ) : ℂ) * z‖ < (P ^ 2)⁻¹) :
    c1EntryHolomorphic P t₁ t₂ t₂ TT (((P ^ 2 : ℝ) : ℂ) * z) =
        (t₁ / TT) * z * c1EntryHolomorphic P t₁ t₂ t₂ TT z ∧
      c1EntryHolomorphic P t₁ t₂ t₁ TT (((P ^ 2 : ℝ) : ℂ) * z) =
        (t₂ / TT) * z * c1EntryHolomorphic P t₁ t₂ t₁ TT z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hz2 : ‖z‖ < (P ^ 2)⁻¹ ^ 2 := by
    rw [norm_mul, hp_norm] at hpz
    have hlt := mul_lt_mul_of_pos_left hpz (inv_pos.mpr (pow_pos hP0 2))
    have h1 : (P ^ 2)⁻¹ * (P ^ 2 * ‖z‖) = ‖z‖ := by field_simp
    rw [h1, ← sq] at hlt
    exact hlt
  have hz1 : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ := by
    rw [mem_ball, dist_zero_right]
    have hi1 : (P ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (one_lt_pow₀ hP1 (by norm_num))
    have hi2 : (P ^ 2)⁻¹ ^ 2 < (P ^ 2)⁻¹ := by
      rw [sq]; exact mul_lt_of_lt_one_right (by positivity) hi1
    exact lt_trans hz2 hi2
  have hpz1 : p * z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ := by
    simpa [mem_ball, dist_zero_right] using hpz
  have hden : p ^ 4 * z ^ 2 - 1 ≠ 0 := by
    intro h0
    have hn : ‖p ^ 4 * z ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_mul, norm_pow, norm_pow, hp_norm] at hn
    have hlt : (P ^ 2) ^ 4 * ‖z‖ ^ 2 < (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 :=
      mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hz2 (norm_nonneg z) (by norm_num)) (by positivity)
    have h1 : (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 = 1 := by field_simp
    linarith
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have ht₁_ne : t₁ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by
    obtain ⟨-, -, hn⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
    intro h0; rw [h0, norm_zero] at hn; nlinarith
  have hTT_ne : TT ≠ 0 := by
    intro h0; rw [h0, sq, zero_mul, zero_mul] at hTT
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this] at hTT
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hTT.symm)
  have hprod : t₁ * t₂ = p ^ 2 - 1 := by
    have hv := ((C1ZeroSide.vieta ((P ^ 4 : ℝ) : ℂ) t₁ t₂).mp hfac).2
    have hqp : ((P ^ 4 : ℝ) : ℂ) = p ^ 2 := by rw [hpdef]; push_cast; ring
    rwa [hqp] at hv
  have hBstep := zeroCasoratianBracket_step hP1 hP5 hfac hz2
  have hBz : zeroCasoratianBracket P t₁ t₂ z ≠ 0 :=
    zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hz1
  have hBpz : zeroCasoratianBracket P t₁ t₂ (p * z) ≠ 0 :=
    zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hpz1
  have hF2 := c1EntryBracket_step hP1 hP5 ht₂_ind hTT hz0 hz2
  have hF1 := c1EntryBracket_step hP1 hP5 ht₁_ind hTT hz0 hz2
  unfold c1EntryHolomorphic
  refine ⟨?_, ?_⟩
  · rw [div_eq_iff hBpz]
    apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (mul_ne_zero hden ht₂_ne) hTT_ne) hz0)
    have hrwL : (p ^ 4 * z ^ 2 - 1) * t₂ * TT * z * c1EntryBracket P t₂ TT (p * z) =
        -(t₁ * t₂) * z ^ 2 * c1EntryBracket P t₂ TT z := by
      rw [hF2, ← hprod]
    have hrwR : (p ^ 4 * z ^ 2 - 1) * t₂ * TT * z *
        (t₁ / TT * z * (c1EntryBracket P t₂ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          zeroCasoratianBracket P t₁ t₂ (p * z)) =
        t₁ * t₂ * z ^ 2 * (c1EntryBracket P t₂ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          ((p ^ 4 * z ^ 2 - 1) * zeroCasoratianBracket P t₁ t₂ (p * z)) := by
      field_simp
    rw [hrwL, hrwR, hBstep]
    field_simp
  · rw [div_eq_iff hBpz]
    apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (mul_ne_zero hden ht₁_ne) hTT_ne) hz0)
    have hrwL : (p ^ 4 * z ^ 2 - 1) * t₁ * TT * z * c1EntryBracket P t₁ TT (p * z) =
        -(t₁ * t₂) * z ^ 2 * c1EntryBracket P t₁ TT z := by
      rw [hF1, ← hprod]
    have hrwR : (p ^ 4 * z ^ 2 - 1) * t₁ * TT * z *
        (t₂ / TT * z * (c1EntryBracket P t₁ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          zeroCasoratianBracket P t₁ t₂ (p * z)) =
        t₁ * t₂ * z ^ 2 * (c1EntryBracket P t₁ TT z / zeroCasoratianBracket P t₁ t₂ z) *
          ((p ^ 4 * z ^ 2 - 1) * zeroCasoratianBracket P t₁ t₂ (p * z)) := by
      field_simp
    rw [hrwL, hrwR, hBstep]
    field_simp

/-- Non-vanishing derivative `deriv (qThetaC P) (-1) ≠ 0` from simple order `1` at `-1`. -/
theorem deriv_qThetaC_neg_one_ne_zero {P : ℝ} (hP : 1 < P) :
    deriv (qThetaC P) (-1) ≠ 0 := by
  have hord := qThetaC_analyticOrderAt_neg_zpow P hP 0
  simp only [mul_zero, zpow_zero, Complex.ofReal_one] at hord
  have han : AnalyticAt ℂ (qThetaC P) (-1) :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton (-1) (by norm_num)
  have hord_nat : analyticOrderAt (qThetaC P) (-1) = ((1 : ℕ) : ℕ∞) := by simpa using hord
  obtain ⟨g, hg_an, hg_ne, hfeq⟩ := (han.analyticOrderAt_eq_natCast).mp hord_nat
  have hev : qThetaC P =ᶠ[𝓝 (-1)] fun z => (z - (-1)) * g z := by
    filter_upwards [hfeq] with z hz
    simpa [pow_one, smul_eq_mul] using hz
  have hd : HasDerivAt (fun z : ℂ => (z - (-1)) * g z)
      (1 * g (-1) + ((-1 : ℂ) - (-1)) * deriv g (-1)) (-1) :=
    ((hasDerivAt_id (-1)).sub_const (-1)).mul hg_an.differentiableAt.hasDerivAt
  rw [hev.deriv_eq, hd.deriv]
  simpa using hg_ne

/-- **Exact theta closed form of all four entries of `c1ConnMatrix` (`qou-c1ln` Row 6a):**
There exist nonzero constants `c₀₀, c₁₀ : ℂ` (`c₀₀ ≠ 0`, `c₁₀ ≠ 0`) such that on
`Metric.ball 0 (P ^ 2)⁻¹ \ {0}` off the theta zero orbits:
* `P₀₀(z) = c₀₀ · θ_P(z/t₁) θ_P(t₁ z / T) / (θ_P(z) θ_P(z/T))`,
* `P₀₁(z) = c₀₀ · θ_P(z/t₁) θ_P(-t₁ z / T) / (θ_P(z) θ_P(-z/T))`,
* `P₁₀(z) = c₁₀ · θ_P(z/t₂) θ_P(t₂ z / T) / (θ_P(z) θ_P(z/T))`,
* `P₁₁(z) = c₁₀ · θ_P(z/t₂) θ_P(-t₂ z / T) / (θ_P(z) θ_P(-z/T))`. -/
theorem c1ConnMatrix_theta_closedForm {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ T : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂)
    (hT_real : T.im = 0)
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) :
    ∃ c₀₀ c₁₀ : ℂ, c₀₀ ≠ 0 ∧ c₁₀ ≠ 0 ∧
      ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
        qThetaC P z ≠ 0 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 →
        c1ConnMatrix P t₁ t₂ T z 0 0 =
            c₀₀ * (qThetaC P (z / t₁) * qThetaC P ((t₁ / T) * z)) /
              (qThetaC P z * qThetaC P (z / T)) ∧
          c1ConnMatrix P t₁ t₂ T z 0 1 =
            c₀₀ * (qThetaC P (z / t₁) * qThetaC P (-(t₁ / T) * z)) /
              (qThetaC P z * qThetaC P (z / (-T))) ∧
          c1ConnMatrix P t₁ t₂ T z 1 0 =
            c₁₀ * (qThetaC P (z / t₂) * qThetaC P ((t₂ / T) * z)) /
              (qThetaC P z * qThetaC P (z / T)) ∧
          c1ConnMatrix P t₁ t₂ T z 1 1 =
            c₁₀ * (qThetaC P (z / t₂) * qThetaC P (-(t₂ / T) * z)) /
              (qThetaC P z * qThetaC P (z / (-T))) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  obtain ⟨ht₁_re, ht₁_im, ht₁_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
  obtain ⟨ht₂_re, ht₂_im, ht₂_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
  have ht₁_ne : t₁ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₁_norm; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₂_norm; nlinarith
  have hT_ne : T ≠ 0 := by
    intro h0; rw [h0, sq, zero_mul, zero_mul] at hT
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this] at hT
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hT.symm)
  -- Helper packaging `qThetaC P (m * z)` for `eq_const_mul_of_same_theta_multiplier_puncturedBall`.
  have htheta_scaled : ∀ m : ℂ, m ≠ 0 →
      DifferentiableOn ℂ (fun z => qThetaC P (m * z)) {(0 : ℂ)}ᶜ ∧
      (∀ z : ℂ, z ≠ 0 → qThetaC P (m * (p * z)) = m * z * qThetaC P (m * z)) ∧
      (∀ z : ℂ, z ≠ 0 → (qThetaC P (m * z) = 0 ↔ ∃ k : ℤ, z = p ^ k * (-m⁻¹))) ∧
      deriv (fun z => qThetaC P (m * z)) (-m⁻¹) ≠ 0 := by
    intro m hm
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro z hz
      have hmz : m * z ∈ {(0 : ℂ)}ᶜ := Set.mem_compl_singleton_iff.mpr (mul_ne_zero hm hz)
      exact ((differentiableOn_qThetaC P hP1 _ hmz).comp z
        (differentiableWithinAt_id.const_mul m) fun w hw =>
          Set.mem_compl_singleton_iff.mpr (mul_ne_zero hm hw))
    · intro z hz
      have hrew : m * (p * z) = ((P ^ 2 : ℝ) : ℂ) * (m * z) := by rw [← hpdef]; ring
      rw [hrew]
      exact qThetaC_fe_p hP0 (mul_ne_zero hm hz)
    · intro z hz
      rw [qThetaC_eq_zero_iff P hP1 (m * z) (mul_ne_zero hm hz)]
      have hpzpow : ∀ k : ℤ, ((P ^ (2 * k) : ℝ) : ℂ) = p ^ k := by
        intro k
        have h1 : P ^ (2 * k) = (P ^ 2) ^ k := by
          rw [← zpow_natCast P 2, ← zpow_mul]; norm_num
        rw [h1, hpdef, Complex.ofReal_zpow]
      constructor
      · rintro ⟨k, hk⟩
        refine ⟨k, ?_⟩
        rw [hpzpow k] at hk
        apply mul_left_cancel₀ hm
        rw [hk]
        field_simp
      · rintro ⟨k, rfl⟩
        refine ⟨k, ?_⟩
        rw [hpzpow k]
        field_simp
    · rw [deriv_comp_mul_left, smul_eq_mul, mul_neg, mul_inv_cancel₀ hm]
      exact mul_ne_zero hm (deriv_qThetaC_neg_one_ne_zero hP1)
  have hm1 : t₁ / T ≠ 0 := div_ne_zero ht₁_ne hT_ne
  have hm2 : t₂ / T ≠ 0 := div_ne_zero ht₂_ne hT_ne
  obtain ⟨hdΘ1, hmulΘ1, hzeroΘ1, hderΘ1⟩ := htheta_scaled (t₁ / T) hm1
  obtain ⟨hdΘ2, hmulΘ2, hzeroΘ2, hderΘ2⟩ := htheta_scaled (t₂ / T) hm2
  have hR0 : (0 : ℝ) < (P ^ 2)⁻¹ := by positivity
  obtain ⟨c₀, hc₀⟩ := eq_const_mul_of_same_theta_multiplier_puncturedBall hR0 hp1 hm1
    (neg_ne_zero.mpr (inv_ne_zero hm1))
    (analyticOnNhd_c1EntryHolomorphic hP1 hP5 hfac hne ht₂_ne).differentiableOn
    hdΘ1
    (fun z hz hpz => (c1EntryHolomorphic_mul_law hP1 hP5 hfac hne hT hz hpz).1)
    hmulΘ1 hzeroΘ1 hderΘ1
  obtain ⟨c₁, hc₁⟩ := eq_const_mul_of_same_theta_multiplier_puncturedBall hR0 hp1 hm2
    (neg_ne_zero.mpr (inv_ne_zero hm2))
    (analyticOnNhd_c1EntryHolomorphic hP1 hP5 hfac hne ht₁_ne).differentiableOn
    hdΘ2
    (fun z hz hpz => (c1EntryHolomorphic_mul_law hP1 hP5 hfac hne hT hz hpz).2)
    hmulΘ2 hzeroΘ2 hderΘ2
  -- Prove `c₀ ≠ 0` and `-c₁ ≠ 0` by evaluating `det P(z₀) ≠ 0` at `z₀ = ((P ^ 2)⁻¹ / 2) * I`.
  set y₀ : ℝ := (P ^ 2)⁻¹ / 2 with hy₀def
  have hy₀_pos : 0 < y₀ := by positivity
  set z₀ : ℂ := (y₀ : ℂ) * Complex.I with hz₀def
  have hz₀_ne : z₀ ≠ 0 := mul_ne_zero (by exact_mod_cast hy₀_pos.ne') Complex.I_ne_zero
  have hz₀D : z₀ ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)} := by
    refine ⟨?_, hz₀_ne⟩
    rw [mem_ball, dist_zero_right, hz₀def, norm_mul, Complex.norm_I, mul_one,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos hy₀_pos, hy₀def]
    linarith [hR0]
  have hno_real_zero : ∀ w : ℂ, w.im ≠ 0 → qThetaC P w ≠ 0 := by
    intro w hwim h0
    have hw0 : w ≠ 0 := fun h => hwim (by rw [h]; rfl)
    obtain ⟨k, rfl⟩ := (qThetaC_eq_zero_iff P hP1 w hw0).mp h0
    rw [← Complex.ofReal_neg, Complex.ofReal_im] at hwim
    exact hwim rfl
  have hθz₀ : qThetaC P z₀ ≠ 0 := hno_real_zero z₀ (by simp [hz₀def, hy₀_pos.ne'])
  have hT_re_eq : T = (T.re : ℂ) := Complex.ext rfl hT_real
  have hT_re_ne : T.re ≠ 0 := fun hr => hT_ne (by rw [hT_re_eq, hr]; rfl)
  have hθz₀_Tp : qThetaC P (z₀ / T) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, hT_re_eq]
    have : ((y₀ : ℂ) * Complex.I) / (T.re : ℂ) = ((y₀ / T.re : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this]; simp [div_ne_zero hy₀_pos.ne' hT_re_ne]
  have hθz₀_Tm : qThetaC P (z₀ / (-T)) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, hT_re_eq]
    have : ((y₀ : ℂ) * Complex.I) / -(T.re : ℂ) = ((y₀ / (-T.re) : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this]
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      mul_one, zero_mul, add_zero]
    exact div_ne_zero hy₀_pos.ne' (neg_ne_zero.mpr hT_re_ne)
  have hθz₀_t1 : qThetaC P (z₀ / t₁) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, Complex.div_im]
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, sub_zero, mul_one, zero_mul, add_zero]
    have hns : 0 < Complex.normSq t₁ := Complex.normSq_pos.mpr ht₁_ne
    have htre : t₁.re ≠ 0 := by rw [ht₁_re]; linarith
    rw [zero_div, sub_zero]
    exact div_ne_zero (mul_ne_zero hy₀_pos.ne' htre) hns.ne'
  have hθz₀_t2 : qThetaC P (z₀ / t₂) ≠ 0 := by
    apply hno_real_zero
    rw [hz₀def, Complex.div_im]
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, sub_zero, mul_one, zero_mul, add_zero]
    have hns : 0 < Complex.normSq t₂ := Complex.normSq_pos.mpr ht₂_ne
    have htre : t₂.re ≠ 0 := by rw [ht₂_re]; linarith
    rw [zero_div, sub_zero]
    exact div_ne_zero (mul_ne_zero hy₀_pos.ne' htre) hns.ne'
  -- Helper applying `hc₀` and `hc₁` at `-z` as well via `c1EntryHolomorphic_deck_symm`.
  have hneg_mem : ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      -z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)} := by
    intro z hz; exact ⟨by simpa using hz.1, neg_ne_zero.mpr (by simpa using hz.2)⟩
  have hc₀_neg : ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      c1EntryHolomorphic P t₁ t₂ t₂ (-T) z = c₀ * qThetaC P (-(t₁ / T) * z) := by
    intro z hz
    have hsym := c1EntryHolomorphic_deck_symm P t₁ t₂ t₂ T (-z)
    rw [neg_neg] at hsym
    rw [hsym, hc₀ (-z) (hneg_mem z hz)]
    congr 2; ring
  have hc₁_neg : ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      c1EntryHolomorphic P t₁ t₂ t₁ (-T) z = c₁ * qThetaC P (-(t₂ / T) * z) := by
    intro z hz
    have hsym := c1EntryHolomorphic_deck_symm P t₁ t₂ t₁ T (-z)
    rw [neg_neg] at hsym
    rw [hsym, hc₁ (-z) (hneg_mem z hz)]
    congr 2; ring
  -- Non-vanishing of `det (c1ConnMatrix P t₁ t₂ T z₀)`.
  have hdetY0_ne : (c1FundZero P t₁ t₂ z₀).det ≠ 0 := by
    rw [det_c1FundZero_eq hP1 ht₁_ne ht₂_ne hz₀_ne hθz₀_t1 hθz₀_t2]
    exact mul_ne_zero (div_ne_zero (pow_ne_zero 2 hθz₀) (mul_ne_zero hθz₀_t1 hθz₀_t2))
      (zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hz₀D.1)
  have hdetYi_ne : (c1FundInf P T z₀).det ≠ 0 := by
    rw [det_c1FundInf_eq hP1 hT_ne hz₀_ne]
    have hz₀_inv : z₀⁻¹ = ((-y₀⁻¹ : ℝ) : ℂ) * Complex.I := by
      rw [hz₀def, mul_inv_rev, Complex.inv_I]; push_cast; ring
    rw [hz₀_inv]
    exact div_ne_zero (mul_ne_zero (neg_ne_zero.mpr (div_ne_zero hT_ne hz₀_ne))
      (infCasoratianBracket_ne_zero_imag hP1 hT (-y₀⁻¹))) (mul_ne_zero hθz₀_Tp hθz₀_Tm)
  have hdetP_ne : (c1ConnMatrix P t₁ t₂ T z₀).det ≠ 0 := by
    intro h0
    apply hdetYi_ne
    have hmul : c1FundZero P t₁ t₂ z₀ * c1ConnMatrix P t₁ t₂ T z₀ = c1FundInf P T z₀ := by
      unfold c1ConnMatrix
      rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (Ne.isUnit hdetY0_ne), Matrix.one_mul]
    rw [← hmul, Matrix.det_mul, h0, mul_zero]
  obtain ⟨he00, he01, he10, he11⟩ :=
    c1ConnMatrix_entries_eq hP1 hP5 hfac hne hT_ne hz₀D hθz₀ hθz₀_t1 hθz₀_t2
  have hc₀_ne : c₀ ≠ 0 := by
    intro hc0
    rw [hc₀ z₀ hz₀D, hc0, zero_mul, mul_zero] at he00
    rw [hc₀_neg z₀ hz₀D, hc0, zero_mul, mul_zero] at he01
    apply hdetP_ne
    rw [Matrix.det_fin_two, he00, he01, zero_mul, zero_mul, sub_zero]
  have hmc₁_ne : -c₁ ≠ 0 := by
    intro hmc1
    have hc1 : c₁ = 0 := neg_eq_zero.mp hmc1
    rw [hc₁ z₀ hz₀D, hc1, zero_mul, mul_zero] at he10
    rw [hc₁_neg z₀ hz₀D, hc1, zero_mul, mul_zero] at he11
    apply hdetP_ne
    rw [Matrix.det_fin_two, he10, he11, mul_zero, mul_zero, sub_zero]
  refine ⟨c₀, -c₁, hc₀_ne, hmc₁_ne, fun z hzD hθz hθ₁ hθ₂ => ?_⟩
  obtain ⟨e00, e01, e10, e11⟩ := c1ConnMatrix_entries_eq hP1 hP5 hfac hne hT_ne hzD hθz hθ₁ hθ₂
  rw [e00, e01, e10, e11, hc₀ z hzD, hc₀_neg z hzD, hc₁ z hzD, hc₁_neg z hzD]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Closed-form theta cross-ratio
`χ_closed(P, α, z) = θ_P(z/α) θ_P(-z/ᾱ) / (θ_P(-z/α) θ_P(z/ᾱ))`. -/
noncomputable def c1ChiClosedForm (P : ℝ) (α z : ℂ) : ℂ :=
  (qThetaC P (z / α) * qThetaC P (-z / (starRingEnd ℂ) α)) /
    (qThetaC P (-z / α) * qThetaC P (z / (starRingEnd ℂ) α))

/-- Three-step `qThetaC` functional identity `θ_P(P⁶ w) = P⁶ w³ θ_P(w)`. -/
theorem qThetaC_three_steps {P : ℝ} (hP : 1 < P) {w : ℂ} (hw : w ≠ 0) :
    qThetaC P ((((P ^ 2 : ℝ) : ℂ)) ^ 3 * w) =
      (((P ^ 2 : ℝ) : ℂ)) ^ 3 * w ^ 3 * qThetaC P w := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_ne : p ≠ 0 := by
    rw [hpdef]; exact_mod_cast (pow_pos hP0 2).ne'
  have h1 : qThetaC P (p * w) = w * qThetaC P w := by rw [hpdef]; exact qThetaC_fe_p hP0 hw
  have h2 : qThetaC P (p * (p * w)) = p * w ^ 2 * qThetaC P w := by
    have he2 : qThetaC P (p * (p * w)) = (p * w) * qThetaC P (p * w) := by
      rw [hpdef]; exact qThetaC_fe_p hP0 (mul_ne_zero hp_ne hw)
    rw [he2, h1]; ring
  have h3 : p ^ 3 * w = p * (p * (p * w)) := by ring
  have he3 : qThetaC P (p * (p * (p * w))) = (p * (p * w)) * qThetaC P (p * (p * w)) := by
    nth_rewrite 1 [hpdef]
    exact qThetaC_fe_p hP0 (mul_ne_zero hp_ne (mul_ne_zero hp_ne hw))
  rw [h3, he3, h2]
  ring

/-- **THE HEADLINE THEOREM (`qou-c1ln` Row 6 — Exact Closed Form of `χ` Derived Analytically):**
For `1 < P` with `P ^ 4 < 5`, conjugate `0`-side exponents `t₁, t₂` (`t₂ = conj t₁`), real
canonical `∞`-side parameter `T` (`T² P⁶ = P⁴ - 1`), and `α := t₂ / T`, the analytic connection
cross-ratio `connChi (c1ConnMatrix P t₁ t₂ T z)` equals `c1ChiClosedForm P α z` **with constant
`C = 1` identically** on `Metric.ball 0 (P ^ 2)⁻¹ \ {0}` off the discrete zero/pole orbits. -/
theorem connChi_c1ConnMatrix_eq_closedForm {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ T : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hconj : (starRingEnd ℂ) t₂ = t₁)
    (hT_real : T.im = 0)
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) :
    let α : ℂ := t₂ / T
    ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      qThetaC P z ≠ 0 →
      qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 →
      qThetaC P (z / T) ≠ 0 → qThetaC P (z / (-T)) ≠ 0 →
      qThetaC P (-z / α) ≠ 0 → qThetaC P (z / (starRingEnd ℂ) α) ≠ 0 →
      connChi (c1ConnMatrix P t₁ t₂ T z) = c1ChiClosedForm P α z := by
  intro α
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  obtain ⟨-, ht₁_im, ht₁_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
  obtain ⟨-, -, ht₂_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
  have ht₁_ne : t₁ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₁_norm; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₂_norm; nlinarith
  have hne : t₁ ≠ t₂ := by
    intro heq
    have him := congrArg Complex.im hconj
    rw [Complex.conj_im, heq] at him
    exact ht₁_im (by rw [heq]; linarith)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_ne : p ≠ 0 := by rw [hpdef]; exact_mod_cast (pow_pos hP0 2).ne'
  have hT_ne : T ≠ 0 := by
    intro h0; rw [h0, sq, zero_mul, zero_mul] at hT
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this] at hT
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hT.symm)
  have hT_conj : (starRingEnd ℂ) T = T := by
    apply Complex.ext <;> simp [hT_real]
  have hα_conj : (starRingEnd ℂ) α = t₁ / T := by
    dsimp only [α]
    rw [map_div₀, hconj, hT_conj]
  have hα_ne : α ≠ 0 := div_ne_zero ht₂_ne hT_ne
  have hαb_ne : (starRingEnd ℂ) α ≠ 0 := by rw [hα_conj]; exact div_ne_zero ht₁_ne hT_ne
  have hprod : t₁ * t₂ = T ^ 2 * p ^ 3 := by
    have hv := ((C1ZeroSide.vieta ((P ^ 4 : ℝ) : ℂ) t₁ t₂).mp hfac).2
    have hqp : ((P ^ 4 : ℝ) : ℂ) = p ^ 2 := by rw [hpdef]; push_cast; ring
    rw [hqp, ← hT] at hv
    exact hv
  have hrel1 : t₁ / T = p ^ 3 / α := by
    dsimp only [α]
    rw [div_div_eq_mul_div, div_eq_div_iff hT_ne ht₂_ne]
    linear_combination hprod
  have hrel2 : t₂ / T = p ^ 3 / (starRingEnd ℂ) α := by
    rw [hα_conj, div_div_eq_mul_div, div_eq_div_iff hT_ne ht₁_ne]
    linear_combination hprod
  obtain ⟨c₀₀, c₁₀, hc₀₀_ne, hc₁₀_ne, hcf⟩ :=
    c1ConnMatrix_theta_closedForm hP1 hP5 hfac hne hT_real hT
  intro z hzD hθz hθ₁ hθ₂ hθTp hθTm hθmα hθpαb
  have hz0 : z ≠ 0 := by simpa using hzD.2
  obtain ⟨h00, h01, h10, h11⟩ := hcf z hzD hθz hθ₁ hθ₂
  unfold connChi c1ChiClosedForm
  rw [Ring.inverse_eq_inv, ← div_eq_mul_inv, h00, h01, h10, h11]
  have ha1 : (t₁ / T) * z = p ^ 3 * (z / α) := by rw [hrel1]; ring
  have ha2 : -(t₁ / T) * z = p ^ 3 * (-z / α) := by rw [hrel1]; ring
  have hb1 : t₂ / T * z = p ^ 3 * (z / (starRingEnd ℂ) α) := by rw [hrel2]; ring
  have hb2 : -(t₂ / T) * z = p ^ 3 * (-z / (starRingEnd ℂ) α) := by rw [hrel2]; ring
  rw [ha1, ha2, hb1, hb2,
    qThetaC_three_steps hP1 (div_ne_zero hz0 hα_ne),
    qThetaC_three_steps hP1 (div_ne_zero (neg_ne_zero.mpr hz0) hα_ne),
    qThetaC_three_steps hP1 (div_ne_zero hz0 hαb_ne),
    qThetaC_three_steps hP1 (div_ne_zero (neg_ne_zero.mpr hz0) hαb_ne)]
  have hp_raw : ((P ^ 2 : ℝ) : ℂ) ≠ 0 := hpdef ▸ hp_ne
  set A1 := qThetaC P (z / t₁)
  set A2 := qThetaC P (z / t₂)
  set Bz := qThetaC P z
  set BTp := qThetaC P (z / T)
  set BTm := qThetaC P (z / (-T))
  set N1 := qThetaC P (z / α)
  set N2 := qThetaC P (-z / (starRingEnd ℂ) α)
  set D1 := qThetaC P (-z / α)
  set D2 := qThetaC P (z / (starRingEnd ℂ) α)
  set u1 := z / α
  set u2 := z / (starRingEnd ℂ) α
  have hu1_0 : u1 ≠ 0 := div_ne_zero hz0 hα_ne
  have hu2_0 : u2 ≠ 0 := div_ne_zero hz0 hαb_ne
  have hneg1 : (-z / α) ^ 3 = -u1 ^ 3 := by dsimp [u1]; ring
  have hneg2 : (-z / (starRingEnd ℂ) α) ^ 3 = -u2 ^ 3 := by dsimp [u2]; ring
  rw [hneg1, hneg2]
  field_simp

/-- **Exact Elliptic Order `2` on the Fundamental Annulus `P² < ‖z‖ < P⁴` (`qou-c1ln` Row 6b):**
For `1 < P` with `P ^ 4 < 5`, `T > 0` satisfying `T² P⁶ = P⁴ - 1`, and root `t₂` of
`zeroSideIndicial (P ^ 4) t₂ = 0`, set `α = t₂ / T`. Then:
1. All four divisor representatives `{-α, conj α, α, -conj α}` have exact modulus `P ^ 3`, sitting
   strictly inside the fundamental annulus `P ^ 2 < ‖z‖ < P ^ 4`;
2. All four points are pairwise distinct (`card = 4`), so zero-pole cancellation is impossible;
3. On `P ^ 2 ≤ ‖z‖ ≤ P ^ 4`, the numerator `θ_P(z/α) θ_P(-z/ᾱ)` vanishes **iff**
   `z ∈ {-α, conj α}` (two distinct simple zeros) and the denominator `θ_P(-z/α) θ_P(z/ᾱ)`
   vanishes **iff** `z ∈ {α, -conj α}` (two distinct simple poles), establishing exact elliptic
   order `2`. -/
theorem c1ChiClosedForm_fundamental_annulus_order_two {P T : ℝ} {t₂ : ℂ}
    (hP1 : 1 < P) (hP5 : P ^ 4 < 5) (hT_pos : 0 < T)
    (hT_eq : T ^ 2 * P ^ 6 = P ^ 4 - 1)
    (ht₂ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0) :
    let α : ℂ := t₂ / (T : ℂ)
    ‖α‖ = P ^ 3 ∧ P ^ 2 < P ^ 3 ∧ P ^ 3 < P ^ 4 ∧
      ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card = 4 ∧
      (∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 →
        (qThetaC P (z / α) * qThetaC P (-z / (starRingEnd ℂ) α) = 0 ↔
          z = -α ∨ z = (starRingEnd ℂ) α)) ∧
      (∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 →
        (qThetaC P (-z / α) * qThetaC P (z / (starRingEnd ℂ) α) = 0 ↔
          z = α ∨ z = -(starRingEnd ℂ) α)) := by
  classical
  intro α
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨ht₂_re, ht₂_im, ht₂_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂
  have hnorm_α : ‖α‖ = P ^ 3 := by
    dsimp only [α]
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hT_pos]
    have hsq : (‖t₂‖ / T) ^ 2 = (P ^ 3) ^ 2 := by
      rw [div_pow, ht₂_norm, ← hT_eq]
      field_simp
    have hnn1 : 0 ≤ ‖t₂‖ / T := div_nonneg (norm_nonneg _) hT_pos.le
    have hnn2 : 0 ≤ P ^ 3 := by positivity
    nlinarith [sq_nonneg (‖t₂‖ / T - P ^ 3)]
  have hP23 : P ^ 2 < P ^ 3 := by nlinarith [sq_pos_of_pos hP0]
  have hP34 : P ^ 3 < P ^ 4 := by nlinarith [pow_pos hP0 3]
  have hα_re : α.re = -(P ^ 4 - 1) / (2 * T) := by
    dsimp only [α]
    have hdiv : t₂ / (T : ℂ) = t₂ * ((T⁻¹ : ℝ) : ℂ) := by push_cast; ring
    rw [hdiv, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero, ht₂_re]
    ring
  have hα_im_ne : α.im ≠ 0 := by
    dsimp only [α]
    have hdiv : t₂ / (T : ℂ) = t₂ * ((T⁻¹ : ℝ) : ℂ) := by push_cast; ring
    rw [hdiv, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, mul_zero, zero_add]
    exact mul_ne_zero ht₂_im (inv_ne_zero hT_pos.ne')
  have hα_re_ne : α.re ≠ 0 := by
    rw [hα_re]
    exact div_ne_zero (by linarith) (by positivity)
  have hα_ne : α ≠ 0 := fun h => hα_im_ne (by rw [h]; rfl)
  -- Pairwise distinctness of `{-α, conj α, α, -conj α}`.
  have hd_mα_cα : -α ≠ (starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.re h
    simp only [Complex.neg_re, Complex.conj_re] at this
    exact hα_re_ne (by linarith)
  have hd_mα_α : -α ≠ α := fun h => hα_re_ne (by have := congrArg Complex.re h; simp at this; linarith)
  have hd_mα_mcα : -α ≠ -(starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.im (neg_inj.mp h)
    simp only [Complex.conj_im] at this
    exact hα_im_ne (by linarith)
  have hd_cα_α : (starRingEnd ℂ) α ≠ α := by
    intro h
    have := congrArg Complex.im h
    simp only [Complex.conj_im] at this
    exact hα_im_ne (by linarith)
  have hd_cα_mcα : (starRingEnd ℂ) α ≠ -(starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.re h
    simp only [Complex.conj_re, Complex.neg_re] at this
    exact hα_re_ne (by linarith)
  have hd_α_mcα : α ≠ -(starRingEnd ℂ) α := by
    intro h
    have := congrArg Complex.re h
    simp only [Complex.neg_re, Complex.conj_re] at this
    exact hα_re_ne (by linarith)
  have hcard4 : ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [hd_mα_cα, hd_mα_α, hd_mα_mcα]),
      Finset.card_insert_of_notMem (by simp [hd_cα_α, hd_cα_mcα]),
      Finset.card_insert_of_notMem (by simp [hd_α_mcα]),
      Finset.card_singleton]
  -- Single-orbit window lemma: for `‖u‖ = P ^ 3` and `P ^ 2 ≤ ‖z‖ ≤ P ^ 4`, `qThetaC P (z / (-u)) = 0 ↔ z = u`.
  have horbit_win : ∀ u : ℂ, ‖u‖ = P ^ 3 → ∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 →
      (qThetaC P (z / (-u)) = 0 ↔ z = u) := by
    intro u hu z hzlo hzhi
    have hu_ne : u ≠ 0 := by intro h; rw [h, norm_zero] at hu; nlinarith [pow_pos hP0 3]
    have hz_ne : z ≠ 0 := by intro h; rw [h, norm_zero] at hzlo; nlinarith [sq_pos_of_pos hP0]
    rw [qThetaC_eq_zero_iff P hP1 (z / (-u)) (div_ne_zero hz_ne (neg_ne_zero.mpr hu_ne))]
    constructor
    · rintro ⟨k, hk⟩
      have hzeq : z = u * ((P ^ (2 * k) : ℝ) : ℂ) := by
        have := (div_eq_iff (neg_ne_zero.mpr hu_ne)).mp hk
        linear_combination this
      have hzn : ‖z‖ = P ^ 3 * P ^ (2 * k) := by
        rw [hzeq, norm_mul, hu, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (zpow_pos hP0 _)]
      have hk0 : k = 0 := by
        rcases lt_trichotomy k 0 with hlt | rfl | hgt
        · have hle : P ^ (2 * k) ≤ P ^ (-2 : ℤ) := zpow_le_zpow_right₀ hP1.le (by omega)
          have hub : P ^ 3 * P ^ (2 * k) ≤ P := by
            calc P ^ 3 * P ^ (2 * k) ≤ P ^ 3 * P ^ (-2 : ℤ) :=
                  mul_le_mul_of_nonneg_left hle (by positivity)
              _ = P := by
                have : P ^ (-2 : ℤ) = (P ^ 2)⁻¹ := by rw [zpow_neg, zpow_ofNat]
                rw [this]; field_simp
          have hP_lt_P2 : P < P ^ 2 := by nlinarith
          linarith
        · rfl
        · have hge : P ^ (2 : ℤ) ≤ P ^ (2 * k) := zpow_le_zpow_right₀ hP1.le (by omega)
          have hlb : P ^ 5 ≤ P ^ 3 * P ^ (2 * k) := by
            calc P ^ 5 = P ^ 3 * P ^ (2 : ℤ) := by rw [zpow_two]; ring
              _ ≤ P ^ 3 * P ^ (2 * k) := mul_le_mul_of_nonneg_left hge (by positivity)
          have hp45 : P ^ 4 < P ^ 5 := by nlinarith [pow_pos hP0 4]
          linarith
      rw [hzeq, hk0]; simp
    · rintro rfl
      refine ⟨0, ?_⟩
      simp [div_neg, div_self hu_ne]
  have hn_mα : ‖-α‖ = P ^ 3 := by rw [norm_neg, hnorm_α]
  have hn_cα : ‖(starRingEnd ℂ) α‖ = P ^ 3 := by rw [RCLike.norm_conj, hnorm_α]
  have hn_mcα : ‖-(starRingEnd ℂ) α‖ = P ^ 3 := by rw [norm_neg, hn_cα]
  refine ⟨hnorm_α, hP23, hP34, hcard4, ?_, ?_⟩
  · intro z hzlo hzhi
    rw [mul_eq_zero]
    have h1 : z / α = z / (-(-α)) := by rw [neg_neg]
    have h2 : -z / (starRingEnd ℂ) α = z / (-(starRingEnd ℂ) α) := by ring
    rw [h1, h2, horbit_win (-α) hn_mα z hzlo hzhi, horbit_win _ hn_cα z hzlo hzhi]
  · intro z hzlo hzhi
    rw [mul_eq_zero]
    have h1 : -z / α = z / (-α) := by ring
    have h2 : z / (starRingEnd ℂ) α = z / (-(-(starRingEnd ℂ) α)) := by rw [neg_neg]
    rw [h1, h2, horbit_win α hnorm_α z hzlo hzhi, horbit_win _ hn_mcα z hzlo hzhi]

end QOU.QBeta.C1Analytic
