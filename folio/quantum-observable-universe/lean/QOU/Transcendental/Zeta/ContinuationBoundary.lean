import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Core.CutLimit

/-!
# Where analysis enters the continuation of `ζ`

Archimedean step: T1 QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationInputs.sondow

`QOU.Transcendental.Zeta.HasseConvergence` continues `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`
through the Hasse–Sondow series `Σ_n 2^{−n−1} Δ_n(s)`. This file separates that proof into
its analytic inputs and its algebra.

`ContinuationInputs` packages every analytic fact the argument uses, one field each:

* **(H1) one elementary estimate** (`sondow`): Sondow's bound
  `‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ ∏_{l<k} ‖s + l‖ · x^{−(Re s + k)}` for `x > 0`, `Re s + k ≥ 0`
  (Sondow, Proc. AMS 120 (1994) §3). Filled by the fundamental theorem of calculus
  (`QOU.Transcendental.Zeta.SondowBound`). No Γ-function and no Mellin transform.
* **(H1′) Euler's transform** (`euler`): `Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i` for absolutely
  summable `a`. Filled by rearranging an absolutely convergent double series
  (`QOU.Transcendental.Core.EulerTransform`).
* **(H2) holomorphic limits** (`holo_tsum`): a series of holomorphic functions with a
  summable majorant on an open set is holomorphic there. Filled by Weierstrass' theorem
  (`Complex.differentiableOn_tsum_of_summable_norm`).
* **(H3) the identity principle** (`identity`): two holomorphic functions on a connected open
  set that agree near one point agree everywhere on it. Filled by
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (with Cauchy: holomorphic ⇒ analytic).
* **(H4) the Dirichlet region** (`dirichlet`): for `Re s > 1` the series sums to
  `(1 − 2^{1−s}) ζ(s)`. Filled by Euler's transform of the alternating Dirichlet series
  (`hasSum_hasse_zeta`). This is where the series is identified with `ζ` at all.
* **(H5) Mathlib's own continuation of `ζ`** (`zeta_holo`): `ζ` is holomorphic off `1`. Used
  *only* to compare with Mathlib's `riemannZeta`. Without it, (H1)–(H4) already define the
  continuation: the Hasse sum is entire and agrees with `(1 − 2^{1−s}) ζ(s)` on `Re s > 1`.

Everything else is algebra: differences compose, `Δ_{j+k} = Δ_j ∘ Δ_k`
(`QOU.Core.NewtonDifference.fwdDiff_add`), so the tail of the Hasse series from `k` on is the
Euler transform of `b_i(s) = Δ_k (l ↦ (i+1+l)^{−s})`, which (H1) makes absolutely summable once
`Re s + k > 1`; the triangle inequality gives the majorant (`norm_term_le`). The values at
`s = −m` are finite sums, with no analysis at all (`hasSum_hasse_neg_nat`).

The three conclusions below each name the fields they use:

* `ContinuationInputs.summable`: convergence for every `s` uses (H1) and (H1′).
* `ContinuationInputs.differentiable`: the sum is entire, using (H1), (H1′) and (H2).
* `ContinuationInputs.continuation`: the identity for every `s ≠ 1`, using (H1)–(H5).

`standardInputs` fills every field (H1 and H1′ from `SondowBound` and `EulerTransform`, the rest
from Mathlib), so `continuation_of_mathlib` recovers
`hasseZetaIdentity`.

**Not covered here.** The functional equation `s ↦ 1 − s` is a separate analytic input
(Poisson summation for `θ`); see `MathlibExt.ZetaTwoCusps` for its algebraic polar part.

Sorry-free, no new axioms.
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary

open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- The Hasse–Sondow series as a function of `s`. -/
noncomputable def hasse (s : ℂ) : ℂ := ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s

/-- **The analytic inputs to the continuation of `ζ`**, one field per analytic fact. -/
structure ContinuationInputs where
  /-- (H1) Sondow's bound on the inner differences: for `x > 0` and `Re s + k ≥ 0`,
  `‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ ∏_{l<k} ‖s + l‖ · x^{−(Re s + k)}`. -/
  sondow : ∀ (k : ℕ) {s : ℂ} {x : ℝ}, 0 < x → 0 ≤ s.re + k →
    ‖QOU.Core.NewtonDifference.fwdDiff k (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))‖
      ≤ (∏ l ∈ Finset.range k, ‖s + l‖) * x ^ (-(s.re + k))
  /-- (H1′) Euler's transform of an absolutely convergent series:
  `Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i`. -/
  euler : ∀ {a : ℕ → ℂ}, Summable (fun i => ‖a i‖) →
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * QOU.Core.NewtonDifference.fwdDiff n a)
      (∑' i, (-1 : ℂ) ^ i * a i)
  /-- (H2) Weierstrass: a series of holomorphic functions with a summable majorant is
  holomorphic. -/
  holo_tsum : ∀ (F : ℕ → ℂ → ℂ) (u : ℕ → ℝ) (U : Set ℂ), IsOpen U → Summable u →
    (∀ n, DifferentiableOn ℂ (F n) U) → (∀ n, ∀ w ∈ U, ‖F n w‖ ≤ u n) →
      DifferentiableOn ℂ (fun w => ∑' n, F n w) U
  /-- (H3) The identity principle for holomorphic functions on a connected open set. -/
  identity : ∀ (f g : ℂ → ℂ) (U : Set ℂ) (z₀ : ℂ), IsOpen U → IsPreconnected U → z₀ ∈ U →
    DifferentiableOn ℂ f U → DifferentiableOn ℂ g U → f =ᶠ[nhds z₀] g → EqOn f g U
  /-- (H4) The Dirichlet region: for `Re s > 1` the series sums to `(1 − 2^{1−s}) ζ(s)`. -/
  dirichlet : ∀ {s : ℂ}, 1 < s.re →
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s) ((1 - 2 ^ (1 - s)) * riemannZeta s)
  /-- (H5) Mathlib's `ζ` is holomorphic off `1` (only for comparison with `riemannZeta`). -/
  zeta_holo : ∀ {s : ℂ}, s ≠ 1 → DifferentiableAt ℂ riemannZeta s

/-- **The tail term bound, by the triangle inequality** (no analysis): if `‖b_i(w)‖ ≤ M_i`
then `‖2^{−j−k−1} Δ_{j+k}(w)‖ ≤ 2^{−k} · 2^{−j−1} Σ_{i ≤ j} C(j,i) M_i`, since
`Δ_{j+k}(w) = Δ_j b(w)`. -/
theorem norm_term_le (k : ℕ) {w : ℂ} {M : ℕ → ℝ} (hb : ∀ i, ‖tailTerm k w i‖ ≤ M i) (j : ℕ) :
    ‖(1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) w‖
      ≤ (1 / 2 : ℝ) ^ k * ((1 / 2 : ℝ) ^ (j + 1) *
        ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * M i) := by
  have hd : delta (j + k) w = QOU.Core.NewtonDifference.fwdDiff j (tailTerm k w) := by
    rw [delta, QOU.Core.NewtonDifference.fwdDiff_add]
    refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) j) (funext fun i => ?_)
    simp only [tailTerm]
    refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) k) (funext fun l => ?_)
    push_cast; ring_nf
  rw [hd, show j + k + 1 = k + (j + 1) by omega, pow_add, mul_assoc, norm_mul, norm_mul,
    norm_pow, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
  refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (by positivity)) (by positivity)
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_natCast]
  exact mul_le_mul_of_nonneg_left (hb i) (by positivity)

namespace ContinuationInputs

variable (I : ContinuationInputs)
include I

/-- (H1) at the Hasse points `x = i + 1`. -/
theorem norm_tailTerm_le (k : ℕ) {s : ℂ} (hk : 0 ≤ s.re + k) (i : ℕ) :
    ‖tailTerm k s i‖ ≤ (∏ l ∈ Finset.range k, ‖s + l‖) * ((i : ℝ) + 1) ^ (-(s.re + k)) :=
  I.sondow k (by positivity) hk

/-- **The Euler majorant is summable** (uses (H1′)): for `M ≥ 0` summable,
`j ↦ 2^{−j−1} Σ_{i ≤ j} C(j,i) M_i` is summable. -/
theorem summable_eulerMajorant {M : ℕ → ℝ} (hM0 : ∀ i, 0 ≤ M i) (hM : Summable M) :
    Summable fun j : ℕ => (1 / 2 : ℝ) ^ (j + 1) *
      ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * M i := by
  have hMs : Summable fun i : ℕ => ‖(-1 : ℂ) ^ i * (M i : ℂ)‖ := hM.congr fun i => by
    rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg (hM0 i)]
  have hterm : ∀ j : ℕ, (1 / 2 : ℂ) ^ (j + 1) *
      QOU.Core.NewtonDifference.fwdDiff j (fun i => (-1 : ℂ) ^ i * (M i : ℂ))
      = (((1 / 2 : ℝ) ^ (j + 1) * ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * M i : ℝ) : ℂ) := by
    intro j
    rw [QOU.Core.NewtonDifference.fwdDiff]
    push_cast
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have : (-1 : ℂ) ^ i * (-1 : ℂ) ^ i = 1 := by rw [← mul_pow]; norm_num
    linear_combination ((1 / 2 : ℂ) ^ (j + 1) * (j.choose i : ℂ) * (M i : ℂ)) * this
  have hE := (I.euler hMs).summable
  simp only [hterm] at hE
  exact Complex.summable_ofReal.1 hE

/-- **Convergence for every `s`**, from (H1) and (H1′) plus algebra: fix `k` with
`Re s + k > 1`; the first `k` terms are finite and the tail is dominated by the Euler majorant
of Sondow's bound. -/
theorem summable (s : ℂ) :
    Summable fun n : ℕ => ‖(1 / 2 : ℂ) ^ (n + 1) * delta n s‖ := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 - s.re)
  set M : ℕ → ℝ := fun i => (∏ l ∈ Finset.range k, ‖s + l‖) * ((i : ℝ) + 1) ^ (-(s.re + k))
    with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg (Finset.prod_nonneg fun _ _ => norm_nonneg _)
    (by positivity)
  have hMs : Summable M := by
    have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-(s.re + k)) :=
      ((Real.summable_one_div_nat_add_rpow 1 (s.re + k)).2 (by linarith)).congr fun i => by
        rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
    exact hp.mul_left _
  refine (summable_nat_add_iff k).1 ?_
  exact ((I.summable_eulerMajorant hM0 hMs).mul_left ((1 / 2 : ℝ) ^ k)).of_nonneg_of_le
    (fun _ => norm_nonneg _) fun j => norm_term_le k (I.norm_tailTerm_le k (by linarith)) j

/-- **The Hasse sum is entire**, from (H1), (H1′) and (H2). On the ball of radius `1/2` about
`s₀`, Sondow's bound is uniform once `Re s₀ − 1/2 + k > 1`. -/
theorem differentiable : Differentiable ℂ hasse := by
  intro s₀
  obtain ⟨k, hk⟩ := exists_nat_gt (3 / 2 - s₀.re)
  set c : ℝ := s₀.re - 1 / 2 + k with hc
  set A : ℝ := ∏ l ∈ Finset.range k, (‖s₀‖ + 1 + l) with hA
  set M : ℕ → ℝ := fun i => A * ((i : ℝ) + 1) ^ (-c) with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg (Finset.prod_nonneg fun _ _ => by positivity)
    (by positivity)
  have hMs : Summable M := by
    have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-c) :=
      ((Real.summable_one_div_nat_add_rpow 1 c).2 (by rw [hc]; linarith)).congr fun i => by
        rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
    exact hp.mul_left A
  have hball : ∀ w ∈ Metric.ball s₀ (1 / 2), ∀ i : ℕ, ‖tailTerm k w i‖ ≤ M i := fun w hw i => by
    have hwd : ‖w - s₀‖ < 1 / 2 := by rw [← dist_eq_norm]; exact hw
    have hre : s₀.re - 1 / 2 ≤ w.re := by
      have := Complex.abs_re_le_norm (w - s₀)
      rw [Complex.sub_re, abs_le] at this; linarith [this.1]
    have hP : ∏ l ∈ Finset.range k, ‖w + l‖ ≤ A := by
      refine Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun l _ => ?_
      have h1 : ‖w‖ ≤ ‖s₀‖ + 1 := by
        have := norm_le_norm_add_norm_sub' w s₀; linarith
      calc ‖w + l‖ ≤ ‖w‖ + ‖(l : ℂ)‖ := norm_add_le _ _
        _ ≤ ‖s₀‖ + 1 + l := by rw [Complex.norm_natCast]; linarith
    refine (I.norm_tailTerm_le k (by linarith) i).trans ?_
    refine mul_le_mul hP (Real.rpow_le_rpow_of_exponent_le (by
      have : (0 : ℝ) ≤ i := Nat.cast_nonneg i; linarith) (by rw [hc]; linarith))
      (by positivity) (Finset.prod_nonneg fun _ _ => by positivity)
  have hsplit : hasse = fun s =>
      ∑ n ∈ Finset.range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
        ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s := by
    funext s
    exact ((I.summable s).of_norm.sum_add_tsum_nat_add k).symm
  have hU : DifferentiableOn ℂ (fun s => ∑ n ∈ Finset.range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
      ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s) (Metric.ball s₀ (1 / 2)) := by
    refine DifferentiableOn.add ?_ ?_
    · exact (Differentiable.fun_sum fun n _ =>
        (differentiable_delta n).const_mul _).differentiableOn
    · exact I.holo_tsum _ _ _ Metric.isOpen_ball
        ((I.summable_eulerMajorant hM0 hMs).mul_left ((1 / 2 : ℝ) ^ k))
        (fun j => ((differentiable_delta (j + k)).const_mul _).differentiableOn)
        fun j w hw => norm_term_le k (hball w hw) j
  rw [hsplit]
  exact hU.differentiableAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (by norm_num)))

/-- **The continuation of `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`**, from (H1)–(H5) plus
algebra. -/
theorem continuation {s : ℂ} (hs : s ≠ 1) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  have hU : IsPreconnected ({1}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank (by simp) _).isPreconnected
  have hg : DifferentiableOn ℂ (fun s => (1 - 2 ^ (1 - s)) * riemannZeta s) {1}ᶜ :=
    fun z hz => (((differentiableAt_const _).sub ((differentiableAt_const _).sub
      differentiableAt_id |>.const_cpow (Or.inl two_ne_zero))).mul
      (I.zeta_holo hz)).differentiableWithinAt
  have hev : hasse =ᶠ[nhds (2 : ℂ)] fun s => (1 - 2 ^ (1 - s)) * riemannZeta s := by
    have : {s : ℂ | 1 < s.re} ∈ nhds (2 : ℂ) :=
      (isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num)
    filter_upwards [this] with z hz using (I.dirichlet hz).tsum_eq
  have := I.identity _ _ _ _ isOpen_compl_singleton hU (by norm_num)
    I.differentiable.differentiableOn hg hev hs
  rw [← this]
  exact (I.summable s).of_norm.hasSum

end ContinuationInputs

/-- **Every field filled.** (H1) by Sondow's bound (the fundamental theorem of calculus), (H1′)
by Euler's transform, (H2) by Weierstrass, (H3) by the identity principle, (H4) by Euler's
transform of the alternating Dirichlet series, (H5) by `differentiableAt_riemannZeta`. -/
noncomputable def standardInputs : ContinuationInputs where
  sondow := fun k _ _ hx hk => QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le k hx hk
  euler := fun ha => QOU.Transcendental.Core.EulerTransform.hasSum_euler ha
  holo_tsum := fun _ _ _ hU hu hF hle => Complex.differentiableOn_tsum_of_summable_norm hu hF hU hle
  identity := fun _ _ _ _ hU hc hz hf hg hev =>
    (hf.analyticOnNhd hU).eqOn_of_preconnected_of_eventuallyEq (hg.analyticOnNhd hU) hc hz hev
  dirichlet := hasSum_hasse_zeta
  zeta_holo := fun hs => differentiableAt_riemannZeta hs

/-- The continuation, with every analytic input discharged. -/
theorem continuation_of_mathlib {s : ℂ} (hs : s ≠ 1) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) :=
  standardInputs.continuation hs

/-! ## The Hasse value as a located cut

`hasse s` is defined as an infinite sum. It is not a new transcendental quantity: its real and
imaginary parts are the located cuts (`QOU.Core.CutLimit.ConvergesTo`) of the explicit
rational-coefficient partial sums, by the convergence proved above. -/

open QOU.Core.CutLimit in
/-- The real part of the Hasse value is the located limit of the real parts of its partial
sums. -/
theorem hasse_re_convergesTo (s : ℂ) :
    ConvergesTo (fun N : ℕ => (∑ n ∈ Finset.range N, (1 / 2 : ℂ) ^ (n + 1) * delta n s).re)
      (hasse s).re := by
  have hs : HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s) (hasse s) :=
    (standardInputs.summable s).of_norm.hasSum
  have ht := (Complex.continuous_re.tendsto _).comp hs.tendsto_sum_nat
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 ht ε hε
  exact ⟨N, fun n hn => by rw [← Real.dist_eq]; exact hN n hn⟩

open QOU.Core.CutLimit in
/-- The imaginary part of the Hasse value is the located limit of the imaginary parts of its
partial sums. -/
theorem hasse_im_convergesTo (s : ℂ) :
    ConvergesTo (fun N : ℕ => (∑ n ∈ Finset.range N, (1 / 2 : ℂ) ^ (n + 1) * delta n s).im)
      (hasse s).im := by
  have hs : HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s) (hasse s) :=
    (standardInputs.summable s).of_norm.hasSum
  have ht := (Complex.continuous_im.tendsto _).comp hs.tendsto_sum_nat
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 ht ε hε
  exact ⟨N, fun n hn => by rw [← Real.dist_eq]; exact hN n hn⟩

end QOU.Transcendental.Zeta.ContinuationBoundary
