import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Core.CutLimit

/-!
# Where analysis enters the continuation of `ζ`

Archimedean step: T1 QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationInputs.strip_bound

`QOU.Transcendental.Zeta.HasseConvergence` continues `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`
through the Hasse–Sondow series `Σ_n 2^{−n−1} Δ_n(s)`. This file separates that proof into
its analytic inputs and its algebra.

`ContinuationInputs` packages every analytic fact the argument uses, one field each:

* **(H1) one strip estimate** (`B`, `B_cont`, `strip_bound`): for `Re t > 0`,
  `‖Δ_n(t)‖ ≤ B(t)` uniformly in `n`, with `B` continuous on the half-plane. Filled by the
  Γ-integral bound `Γ(Re t)/‖Γ(t)‖` (`norm_delta_le`).
* **(H2) holomorphic limits** (`holo_tsum`): a series of holomorphic functions with a
  summable majorant on an open set is holomorphic there. Filled by Weierstrass' theorem
  (`Complex.differentiableOn_tsum_of_summable_norm`).
* **(H3) the identity principle** (`identity`): two holomorphic functions on a connected open
  set that agree near one point agree everywhere on it. Filled by
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (with Cauchy: holomorphic ⇒ analytic).
* **(H4) the Dirichlet region** (`dirichlet`): for `Re s > 1` the series sums to
  `(1 − 2^{1−s}) ζ(s)`. Filled by summing the Newton kernels under the Mellin integral
  (`hasSum_hasse_zeta`). This is where the series is identified with `ζ` at all.
* **(H5) Mathlib's own continuation of `ζ`** (`zeta_holo`): `ζ` is holomorphic off `1`. Used
  *only* to compare with Mathlib's `riemannZeta`. Without it, (H1)–(H4) already define the
  continuation: the Hasse sum is entire and agrees with `(1 − 2^{1−s}) ζ(s)` on `Re s > 1`.

Everything else is algebra: the binomial shift recurrence
`Δ_n(s − 1) = (n+1) Δ_n(s) − n Δ_{n−1}(s)` (`QOU.Core.NewtonDifferenceStep.newtonDiff_succ_natMul`) moves the one strip
estimate to every `s`, at the cost of a polynomial factor `(n+1)^i`, which the weight `2^{−n}`
absorbs. The values at `s = −m` are finite sums, with no analysis at all
(`hasSum_hasse_neg_nat`).

The three conclusions below each name the fields they use:

* `ContinuationInputs.summable`: convergence for every `s` uses (H1) only.
* `ContinuationInputs.differentiable`: the sum is entire, using (H1) and (H2).
* `ContinuationInputs.continuation`: the identity for every `s ≠ 1`, using (H1)–(H5).

`standardInputs` fills every field from Mathlib, so `continuation_of_mathlib` recovers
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
  /-- (H1) The strip bound. -/
  B : ℂ → ℝ
  /-- (H1) The bound is continuous on the half-plane, hence locally uniform. -/
  B_cont : ContinuousOn B {t : ℂ | 0 < t.re}
  /-- (H1) `‖Δ_n(t)‖ ≤ B(t)` uniformly in `n` for `Re t > 0`. -/
  strip_bound : ∀ {t : ℂ}, 0 < t.re → ∀ n : ℕ, ‖delta n t‖ ≤ B t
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

namespace ContinuationInputs

variable (I : ContinuationInputs)
include I

/-- **Algebra moves the strip bound everywhere** (uses (H1) and the shift recurrence):
`‖Δ_n(t − i)‖ ≤ 2^i B(t) (n+1)^i` for `Re t > 0`. -/
theorem norm_delta_sub_nat_le {t : ℂ} (ht : 0 < t.re) (i n : ℕ) :
    ‖delta n (t - i)‖ ≤ 2 ^ i * I.B t * ((n : ℝ) + 1) ^ i := by
  induction i generalizing n with
  | zero => simpa using I.strip_bound ht n
  | succ i ih =>
    have := QOU.Core.NewtonDifferenceStep.size_newtonDiff_succ_natMul_le (R := ℂ) (S := ℝ)
      (fun z => ‖z‖) (fun _ => norm_nonneg _) (fun a b => norm_sub_le a b)
      (fun m a => le_of_eq (by dsimp only; rw [norm_mul, Complex.norm_natCast]))
      (f := fun k : ℕ => ((k : ℂ) + 1) ^ (-(t - i))) (C := 2 ^ i * I.B t) ih n
    have hf : (fun k : ℕ => ((k : ℂ) + 1) * ((k : ℂ) + 1) ^ (-(t - i))) =
        fun k : ℕ => ((k : ℂ) + 1) ^ (-(t - i - 1)) := funext fun k => by
      rw [show -(t - i - 1) = 1 + -(t - i) by ring, Complex.cpow_add _ _ (by norm_cast),
        Complex.cpow_one]
    rw [hf] at this
    change ‖delta n (t - i - 1)‖ ≤ _ at this
    rw [show t - ((i + 1 : ℕ) : ℂ) = t - i - 1 by push_cast; ring, pow_succ]
    linarith

/-- **Convergence for every `s`**, from (H1) alone plus algebra. -/
theorem summable (s : ℂ) :
    Summable fun n : ℕ => ‖(1 / 2 : ℂ) ^ (n + 1) * delta n s‖ := by
  obtain ⟨i, hi⟩ := exists_nat_gt (-s.re)
  have ht : 0 < (s + i).re := by simp; linarith
  refine (summable_majorant (2 ^ i * I.B (s + i)) i).of_nonneg_of_le
    (fun _ => norm_nonneg _) fun n => ?_
  rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
  have := I.norm_delta_sub_nat_le ht i n
  rw [add_sub_cancel_right] at this
  exact mul_le_mul_of_nonneg_left this (by positivity)

/-- **The Hasse sum is entire**, from (H1) and (H2). -/
theorem differentiable : Differentiable ℂ hasse := by
  intro s₀
  obtain ⟨i, hi⟩ := exists_nat_gt (1 - s₀.re)
  set c : ℂ := s₀ + i
  have hK : Metric.closedBall c (1 / 2) ⊆ {t : ℂ | 0 < t.re} := fun t ht => by
    have h1 := Complex.abs_re_le_norm (t - c)
    rw [← dist_eq_norm] at h1
    have h2 : dist t c ≤ 1 / 2 := ht
    have hc : c.re = s₀.re + i := by simp [c]
    simp only [Set.mem_setOf_eq, Complex.sub_re] at h1 ⊢
    rw [abs_le] at h1
    linarith [h1.1]
  obtain ⟨A, hA⟩ := (isCompact_closedBall c (1 / 2)).exists_bound_of_continuousOn
    (I.B_cont.mono hK)
  have hU : DifferentiableOn ℂ hasse (Metric.ball s₀ (1 / 2)) := by
    refine I.holo_tsum _ _ _ Metric.isOpen_ball (summable_majorant (2 ^ i * A) i)
      (fun n => ((differentiable_delta n).const_mul _).differentiableOn) fun n w hw => ?_
    have hwK : w + i ∈ Metric.closedBall c (1 / 2) := by
      rw [Metric.mem_closedBall, dist_add_right]; exact le_of_lt hw
    have hpos : 0 < (w + i).re := hK hwK
    have hb := I.norm_delta_sub_nat_le hpos i n
    rw [add_sub_cancel_right] at hb
    have hg : I.B (w + i) ≤ A := (le_abs_self _).trans (by simpa using hA _ hwK)
    rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
    refine mul_le_mul_of_nonneg_left (hb.trans ?_) (by positivity)
    gcongr
  exact hU.differentiableAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (by norm_num)))

/-- **The continuation of `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`**, from (H1)–(H5) plus the
shift recurrence. -/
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

/-- **Every field filled from Mathlib.** (H1) by the Γ-integral, (H2) by Weierstrass, (H3) by
the identity principle, (H4) by the Mellin transform of the Newton kernels, (H5) by
`differentiableAt_riemannZeta`. -/
noncomputable def standardInputs : ContinuationInputs where
  B := gammaRatio
  B_cont := continuousOn_gammaRatio
  strip_bound := fun ht n => by simpa [gammaRatio] using norm_delta_le n ht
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
