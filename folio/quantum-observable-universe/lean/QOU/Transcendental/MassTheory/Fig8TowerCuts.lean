import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# The 4₁ rungs restated on the q-tower: each failed relation is refuted at a finite level

Owner request (2026-12-04): "restate on the q-tower", instead of as limits.

The tower: at level `N` (`q = ζ_N`) the Kashaev value `J_N` gives the explicit cut
`I_N = [lo N, hi N]` (`KashaevLevelCut.vol41_mem_level_cut`, every `N ≥ 6`):

  `lo N = (2π/N)·log J_N − (2π/N)·log N − 4E(N)`,
  `hi N = (2π/N)·log J_N + 4E(N) + (10π/3N)·log 2`,

and `Vol(4₁) ∈ I_N` at **every** level. The width `hi N − lo N` is explicit and goes to `0`
(`tendsto_levelWidth`, the one limit statement in the file).

**Exact tower statements** (no rate, no limit in the statements themselves):

* `eq_vol_iff_mem_all_levels`: a real `ρ` equals `Vol(4₁)` iff `ρ ∈ I_N` at every level `N ≥ 6`.
* `linear_relation_iff_mem_all_levels`: for rationals with `c ≠ 0`, `a + bπ + c·Vol = 0` iff the
  circle-only value `ρ = −a/c − (b/c)π` lies in every level cut. Equivalently
  (`not_linear_relation_iff_refuted_at_level`): **a relation fails iff some finite level of the
  tower excludes it.**
* `irrational_iff_each_rational_refuted`: `Vol(4₁)` is irrational iff **every rational is
  excluded at some finite level**.

So each small rung is a statement about the tower level by level: a rung holds iff every
candidate relation is refuted at a finite stage. No candidate is refuted or confirmed here;
the levels needed are not bounded (that bound would be an irrationality measure).

Archimedean step: T2 eq_vol_iff_mem_all_levels
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- Lower end of the level-`N` cut. -/
noncomputable def levelLo (N : ℕ) : ℝ :=
  (2 * π / (N : ℝ)) * Real.log (kashaev N) - (2 * π / N) * Real.log N - 4 * masterErr N

/-- Upper end of the level-`N` cut. -/
noncomputable def levelHi (N : ℕ) : ℝ :=
  (2 * π / (N : ℝ)) * Real.log (kashaev N) + 4 * masterErr N + 10 * π / (3 * N) * Real.log 2

/-- `Vol(4₁)` lies in every level cut. -/
theorem vol_mem_level {N : ℕ} (hN : 6 ≤ N) : levelLo N ≤ VOL_4_1 ∧ VOL_4_1 ≤ levelHi N :=
  vol41_mem_level_cut hN

/-- The width of the level-`N` cut, in closed form. -/
theorem levelHi_sub_levelLo (N : ℕ) :
    levelHi N - levelLo N
      = (2 * π / N) * Real.log N + 8 * masterErr N + 10 * π / (3 * N) * Real.log 2 := by
  unfold levelHi levelLo; ring

/-- The widths shrink to `0`. -/
theorem tendsto_levelWidth : Tendsto (fun N : ℕ => levelHi N - levelLo N) atTop (nhds 0) := by
  have hlogN : Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N) atTop (nhds 0) := by
    have h1 : Tendsto (fun x : ℝ => Real.log x / x) atTop (nhds 0) :=
      Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Tendsto.const_mul (2 * π) (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    refine h2.congr (fun N => ?_)
    simp only [Function.comp_apply]
    ring
  have hinv : Tendsto (fun N : ℕ => 10 * π / (3 * N) * Real.log 2) atTop (nhds 0) := by
    have h := (tendsto_const_div_atTop_nhds_zero_nat (10 * π / 3)).mul_const (Real.log 2)
    rw [zero_mul] at h
    refine h.congr (fun N => ?_)
    rw [div_div]
  have h := (hlogN.add (tendsto_masterErr.const_mul 8)).add hinv
  simp only [mul_zero, add_zero] at h
  exact h.congr (fun N => (levelHi_sub_levelLo N).symm)

/-- **Tower characterisation of `Vol(4₁)`.** `ρ = Vol(4₁)` iff `ρ` lies in every level cut. -/
theorem eq_vol_iff_mem_all_levels (ρ : ℝ) :
    ρ = VOL_4_1 ↔ ∀ N, 6 ≤ N → levelLo N ≤ ρ ∧ ρ ≤ levelHi N := by
  constructor
  · rintro rfl N hN; exact vol_mem_level hN
  · intro h
    have hbound : ∀ᶠ N in atTop, |ρ - VOL_4_1| ≤ levelHi N - levelLo N := by
      filter_upwards [eventually_ge_atTop 6] with N hN
      obtain ⟨h1, h2⟩ := h N hN
      obtain ⟨v1, v2⟩ := vol_mem_level hN
      rw [abs_le]; constructor <;> linarith
    have hle : |ρ - VOL_4_1| ≤ 0 := ge_of_tendsto tendsto_levelWidth hbound
    have := abs_nonneg (ρ - VOL_4_1)
    have h0 : |ρ - VOL_4_1| = 0 := le_antisymm hle this
    exact sub_eq_zero.mp (abs_eq_zero.mp h0)

/-- **A linear relation, on the tower.** -/
theorem linear_relation_iff_mem_all_levels {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0 ↔
      ∀ N, 6 ≤ N → levelLo N ≤ -(a : ℝ) / c - ((b : ℝ) / c) * π
        ∧ -(a : ℝ) / c - ((b : ℝ) / c) * π ≤ levelHi N := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  rw [← eq_vol_iff_mem_all_levels]
  constructor
  · intro h; field_simp; linear_combination -h
  · intro h; rw [← h]; field_simp; ring

/-- **A failed relation is refuted at a finite level.** -/
theorem not_linear_relation_iff_refuted_at_level {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 ≠ 0 ↔
      ∃ N, 6 ≤ N ∧ ¬ (levelLo N ≤ -(a : ℝ) / c - ((b : ℝ) / c) * π
        ∧ -(a : ℝ) / c - ((b : ℝ) / c) * π ≤ levelHi N) := by
  rw [Ne, linear_relation_iff_mem_all_levels hc]
  push_neg
  rfl

/-- **Irrationality, on the tower.** `Vol(4₁)` is irrational iff every rational is excluded
at some finite level. -/
theorem irrational_iff_each_rational_refuted :
    Irrational VOL_4_1 ↔
      ∀ r : ℚ, ∃ N, 6 ≤ N ∧ ¬ (levelLo N ≤ (r : ℝ) ∧ (r : ℝ) ≤ levelHi N) := by
  unfold Irrational
  constructor
  · intro h r
    by_contra hcon
    push_neg at hcon
    apply h
    exact ⟨r, (eq_vol_iff_mem_all_levels r).2 (fun N hN => hcon N hN)⟩
  · rintro h ⟨r, hr⟩
    obtain ⟨N, hN, hout⟩ := h r
    exact hout ((eq_vol_iff_mem_all_levels r).1 hr N hN)

end QOU.Archimedean.Fig8Motive
