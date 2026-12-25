import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceCrossing
import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceFirstFactor
import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceLogSplit
import QOU.Transcendental.MassTheory.ArchimedeanLimitBand
import QOU.Transcendental.MathlibExt.DilogPartAConvergence.ArchimedeanLimitIoo

/-!
# The Faddeev limit above `x = 1`, off the resonances (beans `qou-rgmv`, `qou-lpl9`)

This file proves the conjecture class `OffResonanceArchimedeanLimit x η` for every `x > 1`
and `η > 0`: as `q → 1⁻` and `n (1 - q) → ∞`,
`(1 - q) log Φ_n(x; q) → Re Li₂(x) = π²/3 - (log x)²/2 - Li₂(1/x)`, uniformly over the
`q` with `|1 - x qᵏ| ≥ η (1 - q)` for all `k < n`.

**Why it holds.** The factors `1 - x qᵏ` are negative up to an index `K` and positive after
it. Put `z = x q^(K+1)` and `w = (x qᴷ)⁻¹`; both lie in `[q, 1]`.

The exact form of this split is `log_partialProductLocal_split`.

* The factors after the crossing are `1 - z` and a product with argument `z q ∈ [q², q]`.
  That product contributes `π²/6` by the band limit (`archimedeanLimit_band`).
* The factors up to the crossing, in reversed order, are a monomial times `∏ (1 - w qʲ)`.
  The monomial `∏_{k≤K} x qᵏ` contributes `-(log x)²/2`.
* `∏_{j≤K} (1 - w qʲ)` stops where `w qʲ` reaches `1/x`. Since `w q^(K+1) = q/x`, it is a
  quotient of two products of full length: one with argument `w q ∈ [q², q]`, which
  contributes `π²/6`, and one with argument `q/x < 1`, which contributes `-Li₂(1/x)` by the
  limit already proved below `1`.
* The single factors `1 - z` and `1 - w` are at least of size `(η/2)(1 - q)` and contribute
  nothing (`rescaled_log_factor_small`).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer
open QOU.QPochhammer.ResonanceSplit
open Filter Topology Finset

/-- **The Faddeev limit above `1`, off the resonances.** For `x > 1` and `η > 0` the
    rescaled log partial product tends to `Re Li₂(x)`, uniformly over the scaling window
    restricted to `|1 - x qᵏ| ≥ η (1 - q)` for `k < n`. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
theorem offResonanceArchimedeanLimit {x η : ℝ} (hx : 1 < x) (hη : 0 < η) :
    OffResonanceArchimedeanLimit x η := by
  constructor
  intro ε hε
  have hx0 : 0 < x := by linarith
  have hxi0 : 0 < x⁻¹ := inv_pos.2 hx0
  have hxi1 : x⁻¹ < 1 := inv_lt_one_of_one_lt₀ hx
  set l := Real.log x with hl
  have hl0 : 0 < l := Real.log_pos hx
  -- the four limits used
  obtain ⟨δ₁, hδ₁, band⟩ := archimedeanLimit_band (ε / 8) (by positivity)
  obtain ⟨δ₂, hδ₂, below⟩ := (archimedeanLimit_Ioo hxi0 hxi1).faddeev_limit (ε / 8) (by positivity)
  obtain ⟨δ₃, hδ₃, small⟩ := rescaled_log_factor_small (half_pos hη) (ε / 8) (by positivity)
  obtain ⟨δ₄, hδ₄, small'⟩ :=
    rescaled_log_factor_small (sub_pos.2 hxi1) (ε / 8) (by positivity)
  set C := l ^ 2 + l + 1 with hC
  have hC0 : 0 < C := by positivity
  set A := δ₁⁻¹ + δ₂⁻¹ + l + 3 with hA
  have hA0 : 0 < A := by positivity
  set δ := min (min (min δ₁ δ₂) (min δ₃ δ₄)) (min (min A⁻¹ (ε / (4 * C))) (1 / 2)) with hδ
  have hδ0 : 0 < δ := by
    refine lt_min (lt_min (lt_min hδ₁ hδ₂) (lt_min hδ₃ hδ₄)) (lt_min (lt_min ?_ ?_) ?_) <;>
      positivity
  have le1 : δ ≤ δ₁ := (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have le2 : δ ≤ δ₂ := (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have le3 : δ ≤ δ₃ := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have le4 : δ ≤ δ₄ := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  have leA : δ ≤ A⁻¹ := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have leC : δ ≤ ε / (4 * C) :=
    (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have leh : δ ≤ 1 / 2 := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨δ, hδ0, ?_⟩
  rintro q n ⟨hq, hq1, hn, hoff⟩
  have hqh : 1 / 2 < q := by linarith only [hq, leh]
  have hq0 : 0 < q := by linarith only [hqh]
  have hs0 : 0 < 1 - q := by linarith only [hq1]
  have hnA : A < n * (1 - q) := by
    have : A ≤ δ⁻¹ := by rw [← inv_inv A]; exact inv_anti₀ hδ0 leA
    exact this.trans_lt hn
  have hi1 : 0 < δ₁⁻¹ := inv_pos.2 hδ₁
  have hi2 : 0 < δ₂⁻¹ := inv_pos.2 hδ₂
  -- `L = -log q`, with `1 - q ≤ L ≤ (1 - q)/q`
  set L := -Real.log q with hL
  have hsL : 1 - q ≤ L := by linarith only [Real.log_le_sub_one_of_pos hq0, hL]
  have hL0 : 0 < L := hs0.trans_le hsL
  have hLq : L * q ≤ 1 - q := by
    have h := Real.log_le_sub_one_of_pos (inv_pos.2 hq0)
    rw [Real.log_inv, ← hL] at h
    have h' := mul_le_mul_of_nonneg_right h hq0.le
    rwa [sub_mul, inv_mul_cancel₀ hq0.ne', one_mul] at h'
  have hL1 : L ≤ 1 := by nlinarith only [hLq, hqh, hL0]
  have hLs : L - (1 - q) ≤ L * (1 - q) := by linarith only [hLq]
  -- the crossing index
  obtain ⟨K, hK1, hK2, hKl, hKu⟩ := exists_resonance_crossing hx hq0 hq1
  rw [← hl, ← hL] at hKl hKu
  have hKs : K * (1 - q) < l :=
    (mul_le_mul_of_nonneg_left hsL (Nat.cast_nonneg K)).trans_lt hKl
  have hKn : K + 2 ≤ n := by
    have h : ((K + 2 : ℕ) : ℝ) * (1 - q) < n * (1 - q) := by push_cast; linarith only [hKs, hnA, hA, hi1, hi2, hq0]
    exact_mod_cast (lt_of_mul_lt_mul_right h hs0.le).le
  obtain ⟨m, rfl⟩ : ∃ m, n = K + 1 + (m + 1) := ⟨n - (K + 2), by omega⟩
  have hm : δ₁⁻¹ < m * (1 - q) := by push_cast at hnA; linarith only [hKs, hnA, hA, hi2, hq0]
  -- the two arguments next to the crossing keep distance `(η/2)(1 - q)` from `1`
  obtain ⟨z, hz⟩ : ∃ z, z = x * q ^ (K + 1) := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = (x * q ^ K)⁻¹ := ⟨_, rfl⟩
  have hzP : x * q ^ K * q = z := by rw [hz, pow_succ, mul_assoc]
  rw [← hz] at hK2
  obtain ⟨⟨hw0, hwq, hw1, hw'⟩, hzq, hz'⟩ := crossing_neighbours (w := w) (f := η / 2) hK1
    (hzP.trans_le hK2) (by rw [hw]; exact mul_inv_cancel₀ (zero_lt_one.trans hK1).ne')
    (by linarith only [hqh]) hq1 (half_pos hη)
    (by
      have h := hoff K (by omega)
      rw [abs_of_neg (by linarith only [hK1])] at h
      linarith only [h])
    (by
      have h := hoff (K + 1) (by omega)
      rw [← hz, abs_of_nonneg (by linarith only [hK2])] at h
      rw [hzP]
      linarith only [h])
  rw [hzP] at hzq hz'
  have hz1 : z < 1 := by linarith only [hz', mul_pos (half_pos hη) hs0]
  set N := K + 1 + (m + 1) with hN
  have hsplit := log_partialProductLocal_split hx hq0 hq1 hz hw hK1 hz1 m N
  rw [← hN, ← hl, ← hL] at hsplit
  -- the six estimates
  have hq2 : ∀ {y : ℝ}, q ≤ y → y ≤ 1 → q ^ 2 ≤ y * q ∧ y * q ≤ q := fun h1 h2 =>
    ⟨by rw [sq]; exact mul_le_mul_of_nonneg_right h1 hq0.le, mul_le_of_le_one_left hq0.le h2⟩
  have hNq : A < N * (1 - q) := hnA
  have hKs0 : (0 : ℝ) ≤ K * (1 - q) := mul_nonneg (Nat.cast_nonneg K) hs0.le
  have b1 := band q (z * q) m ⟨by linarith only [hq, le1], hq1, hm, hq2 hzq hK2⟩
  have b2 := band q (w * q) (K + N) ⟨by linarith only [hq, le1], hq1, by
      rw [Nat.cast_add, add_mul]; linarith only [hNq, hA, hi2, hl0, hKs0], hq2 hwq hw1.le⟩
  have b3 := below q (N + 1) ⟨by linarith only [hq, le2], hq1, by
      rw [Nat.cast_add, Nat.cast_one, add_mul]; linarith only [hNq, hA, hi1, hl0, hs0]⟩
  have b4 := small q (1 - z) (by linarith only [hq, le3]) hq1 hz' (by linarith only [hq0, hzq])
  have b5 := small q (1 - w) (by linarith only [hq, le3]) hq1 hw' (by linarith only [hw0])
  have b6 := small' q (1 - x⁻¹) (by linarith only [hq, le4]) hq1
    (mul_le_of_le_one_right (sub_pos.2 hxi1).le (by linarith only [hq0]))
    (by linarith only [hxi0])
  obtain ⟨c1, c2⟩ := linear_part_bounds hs0.le hL0 hsL hL1 hLs hKl.le hKu
  have hCs : (1 - q) * C < ε / 4 := by
    have : 1 - q < ε / (4 * C) := by linarith only [hq, leC]
    calc (1 - q) * C < ε / (4 * C) * C := mul_lt_mul_of_pos_right this hC0
      _ = ε / 4 := by field_simp
  have hsl2 : 0 ≤ (1 - q) * l ^ 2 := mul_nonneg hs0.le (sq_nonneg l)
  have hsl : 0 ≤ (1 - q) * (l + 1) := mul_nonneg hs0.le (by linarith only [hl0])
  have hCe : (1 - q) * C = (1 - q) * l ^ 2 + (1 - q) * (l + 1) := by rw [hC]; ring
  have hval : (1 - q) * Real.log (partialProductLocal q x N)
      = (1 - q) * Real.log (partialProductLocal q (z * q) m)
        + ((1 - q) * Real.log (partialProductLocal q (w * q) (K + N))
            - ((1 - q) * Real.log (partialProductLocal q x⁻¹ (N + 1))
              + (1 - q) * Real.log (1 - x⁻¹)))
        - (1 - q) * Real.log (1 - z) - (1 - q) * Real.log (1 - w)
        - (1 - q) * ∑ k ∈ range (K + 1), (l - k * L) := by
    rw [hsplit]; ring
  rw [LiTwo_one] at b1 b2
  rw [hval, reLiTwoAboveOne, ← hl]
  rw [Real.norm_eq_abs, abs_lt] at b1 b2 b3 ⊢
  rw [abs_lt] at b4 b5 b6
  have e1 : (1 - q) * l ^ 2 < ε / 4 := by linarith only [hCe, hCs, hsl]
  have e2 : (1 - q) * (l + 1) < ε / 4 := by linarith only [hCe, hCs, hsl2]
  constructor
  · linarith only [hε, c2, e2, b1.1, b2.1, b3.2, b4.2, b5.2, b6.2]
  · linarith only [hε, c1, e1, b1.2, b2.2, b3.1, b4.1, b5.1, b6.1]

end QOU.Archimedean
