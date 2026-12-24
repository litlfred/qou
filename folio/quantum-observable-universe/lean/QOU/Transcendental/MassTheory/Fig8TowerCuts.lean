import QOU.Transcendental.MassTheory.Fig8TowerCuts.NotLinearRelationIffRefutedAtLevel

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

The earlier steps of this file are a chain of modules under `Fig8TowerCuts/`, one
archimedean step each (issue #12834).

Archimedean step: T3 irrational_iff_each_rational_refuted
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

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
