/-
  q-Gevrey order of a formal power series — the analytic "slope" (theta order)
  that Mathlib v4.24.0 lacks (grep-confirmed absent).

  MOTIVATION (epic qou-7b7v, brick MI-1). The abstract slope arithmetic of
  `QOU.Mass.ThetaSlopeArithmetic` manipulates a rational slope `s` as an opaque
  ℚ: product adds it, the bar involution `q ↦ q⁻¹` negates it. This file GROUNDS
  those abstractions for actual coefficient sequences `a : ℕ → K`: the slope `s`
  becomes the leading Gaussian exponent of `‖a n‖`, and the product/bar/geometric
  laws become theorems about the growth of real sequences.

  DEFINITION. A sequence `a : ℕ → K` (K a normed field) has q-Gevrey order `s`
  against base `q` (`q > 1`) when `‖a n‖` grows like `C^n · q^{s·n²/2}` — i.e. the
  Gaussian (theta) exponent `s·n²/2` dominates `log_q ‖a n‖`. Precisely we take
  the limit of the m²-coefficient:

      `IsQGevreyOrder q s a  :⟺  (2 · log_q ‖a n‖) / n² → s`.

  The factor `2` makes `s` read directly off the exponent `q^{s·n²/2}`; the
  `C^n` (order-0) prefactor and the finitely many small-`n` terms are washed out
  by the `n²` denominator and the `atTop` filter. When the limit exists it is
  unique (`order_unique`), so this is a genuine valuation-like invariant.

  ALTERNATIVE (bound form). One may instead ask that `‖a n‖ ≤ C^n q^{s n²/2}` for
  some `C` while no smaller `s` bounds it. The limit form above implies a bound
  form and is cleaner for the slope algebra; the bound-form equivalence is an
  MI-2/MI-3 refinement.

  SCOPE (honest). MI-1 = the definition + the elementary slope algebra, proved
  sorry-free: (i) the pointwise product adds order — the analogue of the theta
  exponent multiplication `q^{s n²/2}·q^{t n²/2}=q^{(s+t)n²/2}` and of
  `ThetaSlopeArithmetic.prodSlope`; (ii) the bar involution `q ↦ q⁻¹` negates
  order (`ThetaSlopeArithmetic.bar`); (iii) a geometric sequence `C^n` has order
  0. The genuinely-analytic Cauchy-CONVOLUTION law (Newton-polygon / dominant
  balance) is stated precisely with a cited `sorry`, deferred to MI-2 — it is
  NOT elementary and NOT vacuous. §7c: the growth is archimedean, so `ℝ` for the
  base and target is genuine (`Real.log`).

  -- Ref: [ramis-sauloy-zhang2013] q-difference Newton-polygon slopes / q-Gevrey

  RING-LEVEL PART. `cauchyMul`, its positivity lemmas, the C1 `∞`-side coefficients
  `c1InfMult`/`c1InfCoeff` with their two-sided bounds, and `slopeKCoeff` are stated over a
  (strictly ordered) commutative ring in `QOU.Core.QGevreyOrder`, under the same names.
-/

import Mathlib.Tactic
import QOU.Core.QGevreyOrder
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Field.Lemmas

/-! The other archimedean steps of this file are split into a chain under `QGevreyOrder/`
(strangler ratchet `transcendental-per-theorem`); each chain module carries one. This
root holds the definitions, the algebraic lemmas and the steps they need, and is the
first link: import the chain end for the whole file. Names and namespaces are unchanged.

Archimedean step: T2 order_of_rpow_gaussian -/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- `log_q x := log x / log q`, the base-`q` logarithm written inline (this file
    deliberately avoids `Real.logb` so it depends only on the QOU-cached
    `Log.Basic`; the two agree definitionally). -/
noncomputable def logb (q x : ℝ) : ℝ := Real.log x / Real.log q

/-- The q-Gevrey order of a coefficient sequence `a : ℕ → K`, measured against a
    base `q` (`q > 1`).  `a` has order `s` when `‖a n‖ ∼ C^n · q^{s·n²/2}`, made
    precise as the limit of the leading Gaussian coefficient
    `(2·log_q ‖a n‖)/n² → s`.  The `atTop` filter and the `n²` denominator wash
    out the `C^n` prefactor and the finitely many `n = 0,1` terms. -/
def IsQGevreyOrder (q : ℝ) (s : ℝ) (a : ℕ → K) : Prop :=
  Tendsto (fun n : ℕ => 2 * logb q ‖a n‖ / (n : ℝ) ^ 2) atTop (𝓝 s)

/-- **[MI-3(b), sorry-free] Explicit Gaussian sequence has its named order.**
    The real sequence `n ↦ q^{s n²/2}` (`Real.rpow`) has q-Gevrey order exactly
    `s`, for any `q > 1`.  This is the concrete realiser that turns the abstract
    slope `s` into an actual coefficient sequence: `logb q (q^{s n²/2}) = s n²/2`,
    so the leading coefficient `2·log_q‖a n‖/n² = s` for every `n ≥ 1`, a
    constant sequence whose limit is `s`. -/
theorem order_of_rpow_gaussian (q s : ℝ) (hq : 1 < q) :
    IsQGevreyOrder q s (fun n : ℕ => q ^ (s * (n : ℝ) ^ 2 / 2)) := by
  have hq0 : 0 < q := by linarith
  have hlogq : Real.log q ≠ 0 := ne_of_gt (Real.log_pos hq)
  unfold IsQGevreyOrder
  refine Tendsto.congr' ?_ (tendsto_const_nhds (x := s))
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hnpos : 0 < n := by omega
  have hn0 : (n : ℝ) ≠ 0 := by
    have : (0 : ℝ) < n := by exact_mod_cast hnpos
    exact ne_of_gt this
  have hpos : (0 : ℝ) < q ^ (s * (n : ℝ) ^ 2 / 2) := Real.rpow_pos_of_pos hq0 _
  rw [Real.norm_eq_abs, abs_of_pos hpos]
  unfold logb
  rw [Real.log_rpow hq0]
  field_simp

/-- **[MI-3(b), sorry-free] Route-B kernel has q-Gevrey order ½.**  The proved
    Route-B growth `q^{m²/4}` is q-Gevrey order `½`, since
    `q^{m²/4} = q^{(½)·m²/2}` matches the order-`½` Gaussian.  This grounds
    `ThetaSlopeArithmetic.c1Slope = ½` for the actual coefficient sequence. -/
theorem routeB_gaussian_order_half (q : ℝ) (hq : 1 < q) :
    IsQGevreyOrder q (1 / 2) (fun n : ℕ => q ^ ((n : ℝ) ^ 2 / 4)) := by
  have hfun : (fun n : ℕ => q ^ ((n : ℝ) ^ 2 / 4))
      = (fun n : ℕ => q ^ ((1 / 2) * (n : ℝ) ^ 2 / 2)) := by
    funext n; congr 1; ring
  rw [hfun]
  exact order_of_rpow_gaussian q (1 / 2) hq

/-- **The Cauchy-product q-Gevrey envelope** `E(s,t) = sup_{θ∈[0,1]}(sθ²+t(1−θ)²)`
    in closed form: the harmonic combination `s·t/(s+t)` when both slopes are
    `≤ 0` (concave, interior saddle — the convergent-q-Gevrey regime), and
    `max s t` otherwise (convex, endpoint-dominated).  At `s = t = 0` both
    branches give `0` (`0/0 = 0` in Lean).  Replaces the incorrect additive
    `s + t` of the MI-1 stub. -/
noncomputable def cauchyEnvelope (s t : ℝ) : ℝ :=
  if s ≤ 0 ∧ t ≤ 0 then s * t / (s + t) else max s t

/-- **[MI-2 core] Dominant-balance inequality (proved sorry-free).**  For
    `k, j ≥ 0` the raw Gaussian exponent is bounded by the envelope:
    `s·k² + t·j² ≤ cauchyEnvelope s t · (k + j)²`.  This is the analytic heart
    of the `≤` direction of the convolution order law — a completing-the-square
    identity in each regime:

    * both `s,t ≤ 0`, `s+t < 0`:
      `(s k²+t j²)(s+t) − s t (k+j)² = (s k − t j)² ≥ 0`, and dividing by
      `s+t < 0` flips to `s k²+t j² ≤ s t/(s+t)·(k+j)²`;
    * otherwise: `max s t ≥ 0`, and
      `max s t·(k+j)² − (s k²+t j²) = (max−s)k² + (max−t)j² + max·2kj ≥ 0`. -/
theorem exponent_le_envelope (s t : ℝ) {k j : ℝ} (hk : 0 ≤ k) (hj : 0 ≤ j) :
    s * k ^ 2 + t * j ^ 2 ≤ cauchyEnvelope s t * (k + j) ^ 2 := by
  unfold cauchyEnvelope
  split_ifs with h
  · -- both ≤ 0 : harmonic (concave, interior saddle)
    obtain ⟨hs, ht⟩ := h
    rcases (add_nonpos hs ht).lt_or_eq with hlt | heq
    · -- s + t < 0
      rw [div_mul_eq_mul_div, le_div_iff_of_neg hlt]
      nlinarith [sq_nonneg (s * k - t * j)]
    · -- s + t = 0 with s,t ≤ 0 forces s = t = 0
      have hs0 : s = 0 := by linarith
      have ht0 : t = 0 := by linarith
      subst hs0; subst ht0; simp
  · -- not both ≤ 0 : max (convex, endpoint-dominated)
    have hmax : 0 ≤ max s t := by
      rcases le_or_gt 0 (max s t) with h1 | h1
      · exact h1
      · exact absurd ⟨(le_max_left s t).trans h1.le, (le_max_right s t).trans h1.le⟩ h
    have hsk : s ≤ max s t := le_max_left s t
    have htk : t ≤ max s t := le_max_right s t
    nlinarith [mul_nonneg (sub_nonneg.mpr hsk) (sq_nonneg k),
               mul_nonneg (sub_nonneg.mpr htk) (sq_nonneg j),
               mul_nonneg hmax (mul_nonneg hk hj)]

/-- **[MI-2, sorry-free] Envelope shift bound.**  Raising both slopes by the same
    `δ ≥ 0` raises the envelope by at most `δ`.

    This is the algebraic core of the `ε`-`δ` step: passing from the limit form
    to a bound costs an `ε` in each slope, and this lemma says that costs at most
    `ε` in the envelope — so the two forms have the same envelope in the limit.
    Conceptually it is `sup_θ((s+δ)θ² + (t+δ)(1−θ)²) ≤ sup_θ(sθ² + t(1−θ)²) + δ`,
    since `θ² + (1−θ)² ≤ 1` on `[0,1]`; proved here directly from the closed
    form, which is why it is a four-way case split rather than one line. -/
theorem envelope_shift_le (s t δ : ℝ) (hδ : 0 ≤ δ) :
    cauchyEnvelope (s + δ) (t + δ) ≤ cauchyEnvelope s t + δ := by
  unfold cauchyEnvelope
  split_ifs with h1 h2 h2
  · -- both shifted ≤ 0 and both unshifted ≤ 0: harmonic vs harmonic
    obtain ⟨hu, hv⟩ := h1
    obtain ⟨hs, ht⟩ := h2
    rcases (add_nonpos hs ht).lt_or_eq with hd1 | hd1
    · -- s + t < 0
      rcases (by linarith : s + δ + (t + δ) ≤ 0).lt_or_eq with hd2 | hd2
      · have hne : s + t ≠ 0 := ne_of_lt hd1
        have hA : s * t / (s + t) * (s + t) = s * t := div_mul_cancel₀ _ hne
        rw [div_le_iff_of_neg (by linarith : s + δ + (t + δ) < 0)]
        nlinarith [mul_nonneg (neg_nonneg.mpr hv) (neg_nonneg.mpr hs),
                   mul_nonneg (neg_nonneg.mpr hu) (neg_nonneg.mpr ht), hA, hδ]
      · -- the shifted slopes sum to 0, so both are 0 and the LHS is 0/0 = 0
        have hu0 : s + δ = 0 := le_antisymm hu (by linarith)
        have hv0 : t + δ = 0 := le_antisymm hv (by linarith)
        have hδ0 : 0 < δ := by linarith
        have hst : s * t / (s + t) = -(δ / 2) := by
          have hs' : s = -δ := by linarith
          have ht' : t = -δ := by linarith
          rw [hs', ht', show (-δ) * (-δ) = δ * δ by ring,
            show (-δ) + (-δ) = -(2 * δ) by ring]
          field_simp
        rw [hu0, hv0, hst]
        norm_num
        linarith
    · -- s + t = 0 with s, t ≤ 0 forces s = t = 0, hence δ = 0
      have hs0 : s = 0 := by linarith
      have ht0 : t = 0 := by linarith
      have hδ0 : δ = 0 := by rw [hs0] at hu; linarith
      subst hs0; subst ht0; subst hδ0; simp
  · -- shifted both ≤ 0 but unshifted not: impossible, since δ ≥ 0
    exact absurd ⟨by linarith [h1.1], by linarith [h1.2]⟩ h2
  · -- shifted not both ≤ 0, unshifted both ≤ 0: max ≤ harmonic + δ
    obtain ⟨hs, ht⟩ := h2
    rcases (add_nonpos hs ht).lt_or_eq with hd1 | hd1
    · have hne : s + t ≠ 0 := ne_of_lt hd1
      have hA : s * t / (s + t) * (s + t) = s * t := div_mul_cancel₀ _ hne
      -- `s ≤ st/(s+t)`: multiplying by `s + t < 0` reduces it to `0 ≤ s²`.
      have hsA : s ≤ s * t / (s + t) := by nlinarith [hA, hd1, sq_nonneg s]
      have htA : t ≤ s * t / (s + t) := by nlinarith [hA, hd1, sq_nonneg t]
      rw [max_add_add_right]
      have := max_le hsA htA
      linarith
    · have hs0 : s = 0 := by linarith
      have ht0 : t = 0 := by linarith
      subst hs0; subst ht0; simp
  · -- neither both ≤ 0: max shifts by exactly δ
    rw [max_add_add_right]

/-- **The two `½`s in this corpus are `½` in reciprocal senses.**

* Route-B kernel `q^{m²/4}`: order `½`, level `2`.
* C1 `∞`-side `q^{n²}`: order `2`, level `½`.

Neither file was writing a wrong number; they were writing *different
quantities* under one word. `½ ≠ 2`, so with `order_unique` / `level_unique` no
single sequence carries both, and "the C1 slope is ½" is ambiguous until one
says *order* or *level*.

**Which one is the Newton-polygon slope is NOT settled here.** RSZ attaches the
**level** to the slope (§2.3.2, Ex. 3.3.3), which would favour the C1 `∞`-side
reading; but `theta_eq_half_gs_bridge` below grounds
`ThetaSlopeArithmetic.c1Slope = ½` through `routeB_gaussian_order_half`, an
**order**. Those cannot both be the slope. Deciding it needs the Newton polygon
of `L1` computed directly — bean `qou-slpd` item 4 — not a relabelling. -/
theorem routeB_and_c1Inf_are_reciprocal :
    ((1 : ℝ) / 2 ≠ 2) ∧ ((2 : ℝ)⁻¹ = 1 / 2) ∧ (((1 : ℝ) / 2)⁻¹ = 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

end QGevreyOrder
