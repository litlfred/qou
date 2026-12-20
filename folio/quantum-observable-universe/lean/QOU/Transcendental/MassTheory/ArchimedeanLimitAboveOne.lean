import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints
import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints.ArchimedeanLimitShiftedOnePiSqDivSix

/-!
# No uniform Faddeev limit above `x = 1` (bean `qou-adgd`, issue #7942)

The last open case of `ArchimedeanLimit x` is `x > 1`. Bean `qou-adgd` asked for the
class to be restated there with a different target (`Re Li₂(x)` in place of the `tsum`,
which is `0` for `|x| > 1`). This file shows that **no** real target works for the
uniform statement the class makes.

**Reason (resonance).** For `x > 1` the denominator
`D_n(x; q) = ∏_{k<n} (1 - x qᵏ)` has a zero at `q₀ = x^{-1/k}` whenever `k < n`, and these
zeros accumulate at `q = 1`. Near such a `q₀` with `D_n(q) ≠ 0`,
`(1 - q) · log Φ_n(x; q) = -(1 - q) · log |D_n(q)|` is as large as we like, while
`1 - q` stays bounded below. Every window `1 - δ < q < 1`, `n (1 - q) > δ⁻¹` contains
such points. So the uniform limit fails for every target `c`
(`no_uniformFaddeevLimit_of_one_lt`), and in particular for `LiTwo x` and for
`Re Li₂(x)`.

The argument never evaluates `log 0` or `0⁻¹`: it uses only points where `D_n(q) ≠ 0`.

What survives is the limit off the resonances, stated as the conjecture
`OffResonanceArchimedeanLimit` below (no instance; the class is the conjecture).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer
open Filter Topology

/-- The uniform Faddeev scaling limit of the rescaled log partial product, with an
    arbitrary real target `c`. `ArchimedeanLimit x` is this statement with `c = LiTwo x`
    (its field `faddeev_limit` has exactly this type). -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
def UniformFaddeevLimit (x c : ℝ) : Prop :=
  ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
    (1 - δ < q) ∧ (q < 1) ∧ (n : ℝ) * (1 - q) > δ⁻¹ →
      ‖(1 - q) * Real.log (partialProductLocal q x n) - c‖ < ε

/-- **No uniform Faddeev limit above `1`.** For every `x > 1` the uniform scaling limit
    of `(1 - q) · log Φ_n(x; q)` fails for every real target `c`; in particular
    `ArchimedeanLimit x` (the target `LiTwo x`) is false, and so is the restatement with
    `Re Li₂(x)`.

    The proof is self-contained: the facts it needs about `D_n(x; q)` (continuity in `q`,
    its zeros are the zeros of its factors, finitely many of them are positive, and one
    lies in every left neighbourhood of `q = 1`) are proved inline. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
theorem no_uniformFaddeevLimit_of_one_lt {x : ℝ} (hx : 1 < x) :
    (∀ c : ℝ, ¬ UniformFaddeevLimit x c) ∧ ¬ ArchimedeanLimit x := by
  have continuous_denomPolyLocal : ∀ n : ℕ, Continuous fun q : ℝ => denomPolyLocal q x n := by
    intro n
    induction n with
    | zero => simpa [denomPolyLocal] using continuous_const
    | succ n ih =>
      simp only [denomPolyLocal]
      exact (continuous_const.sub (continuous_const.mul (continuous_pow n))).mul ih
  have denomPolyLocal_eq_zero_of_factor : ∀ {q : ℝ} {j n : ℕ}, j < n →
      x * q ^ j = 1 → denomPolyLocal q x n = 0 := by
    intro q j n hjn hj
    induction n with
    | zero => exact absurd hjn (Nat.not_lt_zero j)
    | succ n ih =>
      rw [denomPolyLocal]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hjn with h | h
      · rw [ih h, mul_zero]
      · subst h; rw [hj, sub_self, zero_mul]
  have exists_factor_of_denomPolyLocal_eq_zero : ∀ {q : ℝ} {n : ℕ},
      denomPolyLocal q x n = 0 → ∃ j < n, x * q ^ j = 1 := by
    intro q n h
    induction n with
    | zero => simp [denomPolyLocal] at h
    | succ n ih =>
      rw [denomPolyLocal, mul_eq_zero] at h
      rcases h with h | h
      · exact ⟨n, Nat.lt_succ_self n, by linarith⟩
      · obtain ⟨j, hj, hjx⟩ := ih h
        exact ⟨j, Nat.lt_succ_of_lt hj, hjx⟩
  have finite_pos_zeros_denomPolyLocal : ∀ n : ℕ,
      {q : ℝ | 0 < q ∧ denomPolyLocal q x n = 0}.Finite := by
    intro n
    have hsub : {q : ℝ | 0 < q ∧ denomPolyLocal q x n = 0} ⊆
        ⋃ j ∈ Finset.range n, {q : ℝ | 0 < q ∧ x * q ^ j = 1} := by
      intro q ⟨hq, hD⟩
      obtain ⟨j, hj, hjx⟩ := exists_factor_of_denomPolyLocal_eq_zero hD
      exact Set.mem_biUnion (Finset.mem_coe.2 (Finset.mem_range.2 hj)) ⟨hq, hjx⟩
    refine Set.Finite.subset (Set.Finite.biUnion (Finset.finite_toSet _) fun j _ => ?_) hsub
    refine Set.Subsingleton.finite ?_
    intro a ⟨ha, hax⟩ b ⟨hb, hbx⟩
    rcases Nat.eq_zero_or_pos j with hj | hj
    · subst hj; simp at hax; linarith
    · have hx0 : x ≠ 0 := by linarith
      have hab : a ^ j = b ^ j := by
        have := hax.trans hbx.symm
        exact mul_left_cancel₀ hx0 this
      exact (pow_left_inj₀ ha.le hb.le hj.ne').1 hab
  have exists_resonance_near_one : ∀ {δ' : ℝ}, 0 < δ' → δ' ≤ 1 / 2 →
      ∃ k : ℕ, ∃ q₀ : ℝ, 1 - δ' < q₀ ∧ q₀ < 1 ∧ x * q₀ ^ k = 1 := by
    intro δ' hδ0 hδ1
    have hb0 : 0 ≤ 1 - δ' := by linarith
    have hb1 : 1 - δ' < 1 := by linarith
    have ht : Tendsto (fun k : ℕ => x * (1 - δ') ^ k) atTop (𝓝 (x * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one hb0 hb1).const_mul x
    rw [mul_zero] at ht
    obtain ⟨k, hk⟩ := (ht.eventually (gt_mem_nhds (show (0 : ℝ) < 1 by norm_num))).exists
    have hcont : ContinuousOn (fun q : ℝ => x * q ^ k) (Set.Icc (1 - δ') 1) :=
      (continuous_const.mul (continuous_pow k)).continuousOn
    have hmem : (1 : ℝ) ∈ Set.Ioo (x * (1 - δ') ^ k) (x * 1 ^ k) := by
      simp only [one_pow, mul_one]; exact ⟨hk, hx⟩
    obtain ⟨q₀, ⟨hq₀1, hq₀2⟩, hq₀⟩ :=
      intermediate_value_Ioo (by linarith : 1 - δ' ≤ 1) hcont hmem
    exact ⟨k, q₀, hq₀1, hq₀2, hq₀⟩
  have main : ∀ c : ℝ, ¬ UniformFaddeevLimit x c := by
    intro c
    intro h
    obtain ⟨δ, hδ, hlim⟩ := h 1 one_pos
    -- a resonance `q₀` inside the window
    set δ' := min δ 1 / 2 with hδ'
    have hδ'0 : 0 < δ' := half_pos (lt_min hδ one_pos)
    have hδ'1 : δ' ≤ 1 / 2 := by
      have := min_le_right δ 1; simp only [hδ']; linarith
    have hδ'δ : δ' ≤ δ := by
      have := min_le_left δ 1; have := lt_min hδ one_pos; simp only [hδ']; linarith
    obtain ⟨k, q₀, hq₀l, hq₀u, hq₀⟩ := exists_resonance_near_one hδ'0 hδ'1
    set m := (1 - q₀) / 2 with hm
    have hm0 : 0 < m := by simp only [hm]; linarith
    obtain ⟨n₀, hn₀⟩ := exists_nat_gt (δ⁻¹ / m)
    set n := max n₀ (k + 1) with hn
    have hkn : k < n := Nat.lt_of_lt_of_le (Nat.lt_succ_self k) (le_max_right _ _)
    have hD0 : denomPolyLocal q₀ x n = 0 := denomPolyLocal_eq_zero_of_factor hkn hq₀
    -- `D_n` is small near `q₀`
    set η := Real.exp (-((|c| + 1) / m)) with hη
    have hη0 : 0 < η := Real.exp_pos _
    obtain ⟨r, hr0, hr⟩ := Metric.continuous_iff.1 (continuous_denomPolyLocal n) q₀ η hη0
    set r' := min r (min m (q₀ - (1 - δ'))) with hr'
    have hr'0 : 0 < r' := lt_min hr0 (lt_min hm0 (by linarith))
    -- pick `q` near `q₀` with `D_n(q) ≠ 0`
    have hr'm : r' ≤ m := (min_le_right _ _).trans (min_le_left _ _)
    have hr'w : r' ≤ q₀ - (1 - δ') := (min_le_right _ _).trans (min_le_right _ _)
    have hr'r : r' ≤ r := min_le_left _ _
    have hinf : (Set.Ioo (q₀ - r') (q₀ + r')).Infinite := Set.Ioo_infinite (by linarith)
    obtain ⟨q, ⟨hq1, hq2⟩, hqZ⟩ :=
      (hinf.diff (finite_pos_zeros_denomPolyLocal n)).nonempty
    have hq_lo : 1 - δ' < q := by linarith
    have hq_pos : 0 < q := by linarith
    have h1q : m < 1 - q := by simp only [hm] at hr'm ⊢; linarith
    have hq_lt : q < 1 := by linarith
    have hD : denomPolyLocal q x n ≠ 0 := fun h0 => hqZ ⟨hq_pos, h0⟩
    have hDsmall : |denomPolyLocal q x n| < η := by
      have hdist : dist q q₀ < r := by
        rw [Real.dist_eq, abs_lt]; constructor <;> linarith
      have := hr q hdist
      rwa [Real.dist_eq, hD0, sub_zero] at this
    -- the window condition
    have hwin : (n : ℝ) * (1 - q) > δ⁻¹ := by
      have hnn : (n₀ : ℝ) ≤ n := by exact_mod_cast le_max_left n₀ (k + 1)
      have h1 : δ⁻¹ < (n₀ : ℝ) * m := (div_lt_iff₀ hm0).1 hn₀
      have h2 : (n₀ : ℝ) * m ≤ (n : ℝ) * (1 - q) :=
        mul_le_mul hnn h1q.le hm0.le (by positivity)
      linarith
    have key := hlim q n ⟨by linarith, hq_lt, hwin⟩
    -- the rescaled log-product is large there
    have hlog : Real.log |denomPolyLocal q x n| < -((|c| + 1) / m) := by
      have := Real.log_lt_log (abs_pos.2 hD) hDsmall
      rwa [hη, Real.log_exp] at this
    have hval : (1 - q) * Real.log (partialProductLocal q x n)
        = -((1 - q) * Real.log |denomPolyLocal q x n|) := by
      rw [partialProductLocal, Real.log_inv, Real.log_abs]; ring
    have hbig : |c| + 1 < (1 - q) * Real.log (partialProductLocal q x n) := by
      rw [hval]
      have hA : 0 < (|c| + 1) / m := by positivity
      have : (1 - q) * ((|c| + 1) / m) < (1 - q) * (-Real.log |denomPolyLocal q x n|) :=
        mul_lt_mul_of_pos_left (by linarith) (by linarith)
      have h3 : m * ((|c| + 1) / m) < (1 - q) * ((|c| + 1) / m) :=
        mul_lt_mul_of_pos_right h1q hA
      rw [mul_div_cancel₀ _ hm0.ne'] at h3
      linarith
    rw [Real.norm_eq_abs] at key
    have := le_abs_self ((1 - q) * Real.log (partialProductLocal q x n) - c)
    have := le_abs_self c
    linarith
  exact ⟨main, fun h => main (LiTwo x) h.faddeev_limit⟩

/-- The real part of the dilogarithm above `1`:
    `Re Li₂(x) = π²/3 - (log x)²/2 - Li₂(1/x)` for `x > 1` (inversion formula;
    Zagier, *The dilogarithm function*, §I.1). Equivalently
    `-∫₀¹ log|1 - x t| dt / t`. -/
-- Ref: [zagier1986] conj:dilogarithm-archimedean-limit
noncomputable def reLiTwoAboveOne (x : ℝ) : ℝ :=
  Real.pi ^ 2 / 3 - Real.log x ^ 2 / 2 - LiTwo x⁻¹

/-- **Conjecture (off-resonance Faddeev limit above `1`).** For `x > 1` and `η > 0`,
    the rescaled log partial product tends to `Re Li₂(x)` uniformly over the scaling
    window restricted to `q` whose grid `x qᵏ` keeps a relative distance `η (1 - q)`
    from the resonance `x qᵏ = 1`.

    This is what survives `no_uniformFaddeevLimit_of_one_lt`: the uniform limit fails
    only because of the resonances, and this statement removes them. No instance is
    given; the class is the conjecture (§3b). Proof route recorded in
    `docs/audits/2026-12-07-archimedean-limit-above-one.md`: split the product at the
    resonance index, write `1 - x qᵏ = -x qᵏ (1 - x⁻¹ q⁻ᵏ)`, and reduce both halves
    to offset forms `∏ (1 - q^(j + θ))` of the proved shifted limit at `x = 1`. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
class OffResonanceArchimedeanLimit (x η : ℝ) : Prop where
  /-- The off-resonance uniform limit. -/
  off_resonance_limit :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
      (1 - δ < q) ∧ (q < 1) ∧ (n : ℝ) * (1 - q) > δ⁻¹ ∧
      (∀ k < n, η * (1 - q) ≤ |1 - x * q ^ k|) →
        ‖(1 - q) * Real.log (partialProductLocal q x n) - reLiTwoAboveOne x‖ < ε

end QOU.Archimedean
