import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import Mathlib.Data.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Analysis.Calculus.Deriv.Slope


/-!
# QOU.Archimedean.QMomentum — q-Momentum from braid writhe

The q-momentum of a particle is the Hecke-weighted writhe of its
braid representative.  At q=1 this reduces to the classical writhe.

LaTeX label: `def:q-momentum`

## References
- [jones1987] https://doi.org/10.2307/1971403
- [leitner2026] §6/q-momentum

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

namespace QOU.Archimedean

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. -/
abbrev R_q := LaurentPolynomial ℤ
noncomputable def q_param : R_q := LaurentPolynomial.T 1
noncomputable def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- The `q`-integer `[ε]_q = (q^ε − q^{−ε}) / (q − q⁻¹)` at an integer `ε`. -/
def qBracketZ (q : ℝ) (ε : ℤ) : ℝ := (q ^ ε - q ^ (-ε)) / (q - q⁻¹)

/-- The q-momentum of a braid, computed from its crossing signs:
    `p_q(β) = Σ_j [ε_j]_q`, `[ε]_q = (q^ε − q^{−ε}) / (q − q⁻¹)`.
    Since `[±1]_q = ±1` for `q ≠ ±1`, on a `±1` word it is the writhe. -/
-- Ref: [leitner2026] §6/q-momentum
noncomputable def qMomentum (q : ℝ) (crossingSigns : List ℤ) : ℝ :=
  crossingSigns.foldl (fun acc ε => acc + qBracketZ q ε) 0

/-- `[1]_q = 1` whenever `q − q⁻¹ ≠ 0`. -/
theorem qBracketZ_one {q : ℝ} (hq : q - q⁻¹ ≠ 0) : qBracketZ q 1 = 1 := by
  unfold qBracketZ; rw [zpow_one, zpow_neg_one, div_self hq]

/-- `[−1]_q = −1` whenever `q − q⁻¹ ≠ 0` (not `−q⁻²`). -/
theorem qBracketZ_neg_one {q : ℝ} (hq : q - q⁻¹ ≠ 0) : qBracketZ q (-1) = -1 := by
  unfold qBracketZ
  rw [neg_neg, zpow_one, zpow_neg_one, ← neg_sub, neg_div, div_self hq]

/-- For `q ≠ 0`, `[s]_q = q^{1−s} · (q^{2s} − 1)/(q² − 1)` (both sides are `0`
    when `q² = 1`). -/
private lemma qBracketZ_eq_mul (q : ℝ) (hq0 : q ≠ 0) (s : ℤ) :
    qBracketZ q s = q ^ (1 - s) * ((q ^ (2 * s) - 1) / (q ^ 2 - 1)) := by
  unfold qBracketZ
  have hx : q ^ s ≠ 0 := zpow_ne_zero s hq0
  have h2s : q ^ (2 * s) = (q ^ s) ^ 2 := by
    rw [mul_comm, zpow_mul]; norm_cast
  have hns : q ^ (-s) = (q ^ s)⁻¹ := zpow_neg q s
  have h1s : q ^ (1 - s) = q * (q ^ s)⁻¹ := by
    rw [sub_eq_add_neg, zpow_add₀ hq0, zpow_one, zpow_neg]
  rw [h2s, hns, h1s]
  by_cases h : q ^ 2 - 1 = 0
  · have h' : q - q⁻¹ = 0 := by
      have : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
      rw [this, h, zero_div]
    rw [h, h', div_zero, div_zero, mul_zero]
  · have h' : q - q⁻¹ ≠ 0 := by
      intro h0; apply h
      have : q ^ 2 - 1 = q * (q - q⁻¹) := by field_simp
      rw [this, h0, mul_zero]
    field_simp

/-- Helper: foldl with additive function decomposes over cons. -/
private lemma foldl_qMomentum_acc (q : ℝ) (acc : ℝ) (signs : List ℤ) :
    List.foldl (fun a ε => a + qBracketZ q ε) acc signs =
    acc + List.foldl (fun a ε => a + qBracketZ q ε) 0 signs := by
  induction signs generalizing acc with
  | nil => simp [List.foldl]
  | cons s ss ih =>
    simp only [List.foldl]
    rw [ih, ih (0 + _)]
    ring

/-- Helper: the integer sum foldl decomposes over cons similarly. -/
private lemma foldl_intSum_acc (acc : ℝ) (signs : List ℤ) :
    List.foldl (fun (a : ℝ) (s : ℤ) => a + (s : ℝ)) acc signs =
    acc + List.foldl (fun (a : ℝ) (s : ℤ) => a + (s : ℝ)) (0 : ℝ) signs := by
  induction signs generalizing acc with
  | nil => simp [List.foldl]
  | cons s ss ih =>
    simp only [List.foldl]
    rw [ih, ih (0 + _)]
    ring

/-- Key single-term limit: (q^{2s} - 1)/(q² - 1) → s as q → 1.

    For s ≥ 0: the geometric sum identity gives
      (q^{2s} - 1)/(q² - 1) = Σ_{k=0}^{s-1} q^{2k}
    which is a polynomial in q, continuous at q=1, evaluating to s.
    For s < 0: multiply numerator and denominator by q^{-2s} and reduce
    to the positive case.

    Since crossing signs are always ±1 in practice:
      s = +1: (q²-1)/(q²-1) = 1 for q ≠ ±1
      s = -1: (q⁻²-1)/(q²-1) = -q⁻² → -1 as q → 1 -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- Ref: [leitner2026] Ch. 6, §q-momentum
private lemma single_term_limit_pos_one :
    ∀ ε > 0, ∃ δ > 0, ∀ q : ℝ, 0 < |q - 1| → |q - 1| < δ →
      |(q ^ (2 * (1 : ℤ)) - 1) / (q ^ 2 - 1) - ↑(1 : ℤ)| < ε := by
  intro ε hε
  refine ⟨1, one_pos, fun q hq hq_lt => ?_⟩
  -- `|q - 1| > 0` gives q ≠ 1; `|q - 1| < 1` confines q ∈ (0, 2), excluding q = -1.
  have hq_ne : q ≠ 1 := by
    intro heq; rw [heq, sub_self, abs_zero] at hq; linarith
  have habs : |q - 1| < 1 := hq_lt
  rw [abs_lt] at habs
  -- Normalise the integer power `q ^ (2 * (1 : ℤ))` to the natural power `q ^ 2`.
  have hzpow : q ^ (2 * (1 : ℤ)) = q ^ 2 := by
    rw [show (2 * (1 : ℤ)) = ((2 : ℕ) : ℤ) by norm_num, zpow_natCast]
  have hne : q ^ 2 - 1 ≠ 0 := by
    intro h
    have hsq : q ^ 2 = 1 := by linarith
    have hfac : (q - 1) * (q + 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp hfac with h | h
    · exact hq_ne (by linarith)
    · -- q = -1 would force q ∈ (0, 2); contradiction with q + 1 = 0.
      linarith [habs.1]
  rw [hzpow, Int.cast_one, div_self hne, sub_self, abs_zero]
  exact hε

/- Key single-term limit: (q^{2s} - 1)/(q² - 1) → s as q → 1.

    For s = +1: (q²-1)/(q²-1) = 1 identically (for q ≠ ±1).
    For s = -1: (q⁻²-1)/(q²-1) = -1/q² → -1.
    General s: geometric sum (q^{2s}-1)/(q²-1) = Σ_{k=0}^{s-1} q^{2k}
    is a polynomial, continuous at q=1, evaluating to s.

    The general proof requires Mathlib's polynomial continuity or
    Filter.Tendsto infrastructure. With `lake build`, use:
      Polynomial.eval_geom_sum + Polynomial.continuous_eval -/
section SingleTermLimit
open Filter Topology

/-- **The q-bracket limit (proved; was an external axiom until 2026-12-05)
    `(q^{2s} − 1) / (q² − 1) → s` as `q → 1`.**

    Standard ε-δ statement; the limit is the derivative of
    `x ↦ x ^ s` at `x = 1`, composed with `q ↦ q²`. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- Ref: [leitner2026] Ch. 6, §q-momentum
-- (Was a `private axiom` until 2026-12-05; proved from the derivative of
-- `x ↦ x ^ s` at `1`, bean `qou-i6cn`.)
private theorem single_term_limit (s : ℤ) :
    ∀ ε > 0, ∃ δ > 0, ∀ q : ℝ, 0 < |q - 1| → |q - 1| < δ →
      |(q ^ (2 * s) - 1) / (q ^ 2 - 1) - ↑s| < ε := by
  -- derivative of x ↦ x^s at 1 is s
  have hd : HasDerivAt (fun x : ℝ => x ^ s) ((s : ℝ) * (1 : ℝ) ^ (s - 1)) 1 :=
    hasDerivAt_zpow s 1 (Or.inl one_ne_zero)
  simp only [one_zpow, mul_one] at hd
  have hslope := hasDerivAt_iff_tendsto_slope.mp hd
  -- q ↦ q² tends to 1 within the punctured neighbourhood
  have hsq : Tendsto (fun q : ℝ => q ^ 2) (𝓝[≠] 1) (𝓝[≠] 1) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun q : ℝ => q ^ 2) (𝓝 1) (𝓝 (1 ^ 2)) :=
        (continuous_pow 2).tendsto 1
      simpa using this.mono_left nhdsWithin_le_nhds
    · have hpos : ∀ᶠ q in 𝓝[≠] (1 : ℝ), 0 < q :=
        nhdsWithin_le_nhds (lt_mem_nhds (by norm_num : (0 : ℝ) < 1))
      filter_upwards [self_mem_nhdsWithin, hpos] with q hq hq0
      simp only [Set.mem_compl_iff, Set.mem_singleton_iff] at hq ⊢
      intro h
      have : (q - 1) * (q + 1) = 0 := by nlinarith
      rcases mul_eq_zero.mp this with h1 | h1
      · exact hq (by linarith)
      · linarith
  have hcomp := hslope.comp hsq
  intro ε hε
  rw [Metric.tendsto_nhdsWithin_nhds] at hcomp
  obtain ⟨δ, hδ, h⟩ := hcomp ε hε
  refine ⟨δ, hδ, fun q hq0 hqδ => ?_⟩
  have hq1 : q ≠ 1 := by
    intro h1; rw [h1] at hq0; simp at hq0
  have := h (x := q) (by simpa using hq1) (by rwa [Real.dist_eq])
  rw [Real.dist_eq] at this
  simp only [Function.comp, slope_def_field, one_zpow] at this
  rwa [zpow_mul, show ((2 : ℤ)) = ((2 : ℕ) : ℤ) by norm_num, zpow_natCast]

/-- **The q-integer limit** `[s]_q → s` as `q → 1`: the factor `q^{1−s} → 1`
    times `(q^{2s} − 1)/(q² − 1) → s`. -/
private theorem qBracketZ_limit (s : ℤ) :
    ∀ ε > 0, ∃ δ > 0, ∀ q : ℝ, 0 < |q - 1| → |q - 1| < δ →
      |qBracketZ q s - ↑s| < ε := by
  have hold : Tendsto (fun q : ℝ => (q ^ (2 * s) - 1) / (q ^ 2 - 1)) (𝓝[≠] 1) (𝓝 (s : ℝ)) := by
    rw [Metric.tendsto_nhdsWithin_nhds]
    intro ε hε
    obtain ⟨δ, hδ, h⟩ := single_term_limit s ε hε
    refine ⟨δ, hδ, fun q hq hqδ => ?_⟩
    rw [Real.dist_eq] at hqδ ⊢
    have hq1 : q ≠ 1 := by simpa using hq
    exact h q (abs_pos.mpr (sub_ne_zero.mpr hq1)) hqδ
  have hpow : Tendsto (fun q : ℝ => q ^ (1 - s)) (𝓝[≠] 1) (𝓝 1) := by
    have hc : ContinuousAt (fun q : ℝ => q ^ (1 - s)) 1 :=
      continuousAt_zpow₀ 1 (1 - s) (Or.inl one_ne_zero)
    simpa using hc.tendsto.mono_left nhdsWithin_le_nhds
  have hprod := hpow.mul hold
  rw [one_mul] at hprod
  have heq : ∀ᶠ q in 𝓝[≠] (1 : ℝ),
      q ^ (1 - s) * ((q ^ (2 * s) - 1) / (q ^ 2 - 1)) = qBracketZ q s := by
    have hpos : ∀ᶠ q in 𝓝[≠] (1 : ℝ), 0 < q :=
      nhdsWithin_le_nhds (lt_mem_nhds (by norm_num : (0 : ℝ) < 1))
    filter_upwards [hpos] with q hq
    exact (qBracketZ_eq_mul q hq.ne' s).symm
  have hlim := hprod.congr' heq
  rw [Metric.tendsto_nhdsWithin_nhds] at hlim
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := hlim ε hε
  refine ⟨δ, hδ, fun q hq0 hqδ => ?_⟩
  have hq1 : q ≠ 1 := by intro h1; rw [h1] at hq0; simp at hq0
  have := h (x := q) (by simpa using hq1) (by rwa [Real.dist_eq])
  rwa [Real.dist_eq] at this

end SingleTermLimit

/-- At q = 1, q-momentum equals the writhe (sum of signs). -/
-- Ref: [leitner2026] §6/q-momentum
-- The limit q → 1 of [ε]_q = (q^ε − q^{−ε})/(q − q⁻¹) is ε.
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
theorem qMomentum_classical_limit (signs : List ℤ) :
    -- In the q → 1 limit, each term [ε]_q → ε
    -- So q-momentum → writhe = Σε
    ∀ ε > 0, ∃ δ > 0, ∀ q : ℝ, 0 < |q - 1| → |q - 1| < δ →
      |qMomentum q signs - (signs.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ))| < ε := by
  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  -- Each term [ε]_q → ε as q → 1
  -- Ref: [leitner2026] Ch. 6, §q-momentum
  induction signs with
  | nil =>
    -- Base case: qMomentum q [] = 0 and foldl ... [] = 0
    intro ε hε
    exact ⟨1, one_pos, fun q _ _ => by
      simp only [qMomentum, List.foldl, sub_self, abs_zero]; exact hε⟩
  | cons s ss ih =>
    -- Inductive step: decompose foldl over (s :: ss)
    intro ε hε
    -- Get δ₁ from the inductive hypothesis for the tail with ε/2
    have hε2 : (0 : ℝ) < ε / 2 := by linarith
    obtain ⟨δ₁, hδ₁_pos, hδ₁⟩ := ih (ε / 2) hε2
    -- Get δ₂ from single_term_limit for the head with ε/2
    obtain ⟨δ₂, hδ₂_pos, hδ₂⟩ := qBracketZ_limit s (ε / 2) hε2
    -- Take δ = min δ₁ δ₂
    refine ⟨min δ₁ δ₂, lt_min hδ₁_pos hδ₂_pos, fun q hq_pos hq_lt => ?_⟩
    have hq_lt₁ : |q - 1| < δ₁ := lt_of_lt_of_le hq_lt (min_le_left δ₁ δ₂)
    have hq_lt₂ : |q - 1| < δ₂ := lt_of_lt_of_le hq_lt (min_le_right δ₁ δ₂)
    -- Get bounds from hypotheses
    have h_tail := hδ₁ q hq_pos hq_lt₁
    have h_head := hδ₂ q hq_pos hq_lt₂
    -- Reduce to foldl form
    show |qMomentum q (s :: ss) -
          List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) (s :: ss)| < ε
    -- Key decomposition lemmas for qMomentum and the integer sum
    have hq_decomp : qMomentum q (s :: ss) =
        qBracketZ q s + qMomentum q ss := by
      simp only [qMomentum, List.foldl]
      rw [foldl_qMomentum_acc]
      ring
    have hint_decomp : List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) (s :: ss) =
        (s : ℝ) + List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) ss := by
      simp only [List.foldl]
      rw [foldl_intSum_acc]
      ring
    rw [hq_decomp, hint_decomp]
    -- Goal: |(term_s + qMom_tail) - (↑s + int_tail)| < ε
    -- = |(term_s - ↑s) + (qMom_tail - int_tail)| < ε
    have hrearrange :
        qBracketZ q s + qMomentum q ss -
        ((s : ℝ) + List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) ss) =
        (qBracketZ q s - (s : ℝ)) +
        (qMomentum q ss - List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) ss) := by
      ring
    rw [hrearrange]
    calc |(qBracketZ q s - (s : ℝ)) +
          (qMomentum q ss - List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) ss)|
        ≤ |qBracketZ q s - (s : ℝ)| +
          |qMomentum q ss - List.foldl (fun (acc : ℝ) (s : ℤ) => acc + (s : ℝ)) (0 : ℝ) ss| :=
        abs_add_le _ _
      _ < ε / 2 + ε / 2 := add_lt_add h_head h_tail
      _ = ε := by ring

end  -- noncomputable section

/-- The writhe of a braid word (sum of crossing signs). -/
-- Ref: [leitner2026] §6/q-momentum
def writhe (crossingSigns : List ℤ) : ℤ :=
  crossingSigns.foldl (· + ·) 0

/-- Trefoil writhe = +3. -/
-- Ref: [leitner2026] §6/q-momentum
example : writhe [1, 1, 1] = 3 := by decide

/-- Figure-eight writhe = 0 (amphichiral). -/
-- Ref: [leitner2026] §6/q-momentum
example : writhe [1, -1, 1, -1] = 0 := by decide

/-- Mirror reversal negates the writhe. -/
-- Ref: [leitner2026] §6/q-momentum
theorem writhe_mirror (signs : List ℤ) :
    writhe (signs.map (· * (-1))) = -writhe signs := by
  unfold writhe
  induction signs with
  | nil => simp [List.foldl]
  | cons s ss ih =>
    simp only [List.map_cons, List.foldl]
    -- Need a helper: foldl (· + ·) a (map (· * -1) l) = -foldl (· + ·) (-a) l... not quite
    -- Actually let's try a different approach with a general accumulator
    suffices h : ∀ (acc : ℤ) (l : List ℤ),
      List.foldl (· + ·) acc (l.map (· * (-1))) = -(List.foldl (· + ·) (-acc) l) by
      simpa using h 0 (s :: ss)
    intro acc l
    induction l generalizing acc with
    | nil => simp [List.foldl]
    | cons x xs ih =>
      simp only [List.map_cons, List.foldl]
      rw [ih]
      ring_nf

end QOU.Archimedean
