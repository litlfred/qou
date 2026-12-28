import QOU.BringsSurface.NonabelianStokesTrace
import QOU.BraidsAndKnots.QTetFoldRibbon

/-!
# The ribbon walk: orientation flips per step, non-abelian Stokes, and the pure-braid period

Issue #21165, PR #21166 (owner, 2026-12-28: "you walk the edges of the lightning not as edges but
as a ribbon twist meeting at the center"; "flipping each time, .. gets to non-abelian stokes").
Over any group `G` (§7c). No measured value enters.

1. **Flip per step is the Stokes cancellation.** A fan of cells around the centre, cell `i` read as
   `h_{i+1} · g_i · h_i⁻¹` (spoke `i+1` out, boundary edge, spoke `i` back: each spoke is used once
   in each orientation), has ordered product `h_n · hol g · h_0⁻¹`; on a closed fan that is a
   conjugate of the boundary holonomy (corpus `NonabelianStokesTrace.gaugeHol_closed`). If the
   orientation does not flip, so a spoke is used twice the same way, the spokes do not cancel:
   `noflip_fails` gives an `S₃` example.
2. **The fold chain flips** (`QTetFoldRibbon.fold_orientation`); its readout signs alternate and an
   even chain has writhe `0` (`ruleQ_writhe_even`).
3. **Pure braids have period 3.** The even fold chain `(σ₀σ₁⁻¹)^m` has trivial strand permutation
   exactly when `3 ∣ m` (`ruleQ_pure_iff`). This is the lattice `3ℤ` on which the reading-3 q-ILP's
   strand counts are feasible (probe `qilp_lnat_convexity`).

-- Ref: [leitner2026] docs/audits/2026-12-28-wick-step-quantum-pressure.md §9
-/

namespace QOU.FluidDynamics.RibbonFlipStokes

open QOU.BringsSurface.NonabelianStokesTrace QOU.BraidsAndKnots.QTetFoldRibbon
  QOU.BraidsAndKnots.TaitGraphTower Equiv

/-- **Fan Stokes, flipped spokes.** The ordered product of the cells of a closed fan is a conjugate
of the boundary holonomy, whatever the spoke holonomies are. -/
theorem fan_stokes {G : Type*} [Group G] (h g : ℕ → G) (n : ℕ) (hc : h n = h 0) :
    hol (gauge h g) n = h 0 * hol g n * (h 0)⁻¹ :=
  gaugeHol_closed h g n hc

/-- Same-orientation cells `h_{i+1} · g_i · h_i` (no flip). -/
def noflip {G : Type*} [Group G] (h g : ℕ → G) (i : ℕ) : G := h (i + 1) * g i * h i

/-- **Without the flip, Stokes fails.** Two cells, trivial boundary, one interior spoke carrying a
3-cycle: the cell product is the 3-cycle squared, not the (trivial) boundary holonomy. -/
theorem noflip_fails :
    ∃ (h g : ℕ → Perm (Fin 3)), h 2 = h 0 ∧ hol g 2 = 1 ∧
      hol (noflip h g) 2 ≠ h 0 * hol g 2 * (h 0)⁻¹ := by
  refine ⟨fun i => if i = 1 then swap 0 1 * swap 1 2 else 1, fun _ => 1, rfl, ?_, ?_⟩
  · simp [hol]
  · simp only [hol, noflip]; decide

/-- The fold chain's readout signs alternate. -/
theorem ruleQ_sign_alternates (t : ℕ) : ((-1 : ℤ) ^ (t + 1)) = -((-1 : ℤ) ^ t) := by
  rw [pow_succ]; ring

/-- **An even fold chain has writhe zero.** -/
theorem ruleQ_writhe_even (m : ℕ) : ((ruleQ (2 * m)).map Prod.snd).sum = 0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [ruleQ_add_two, List.map_append, List.sum_append, ih]
    decide

/-- **Pure-braid period.** The even fold chain closes every strand on itself exactly when the
number of units is a multiple of `3`. -/
theorem ruleQ_pure_iff (m : ℕ) : perm3 (ruleQ (2 * m)) = 1 ↔ 3 ∣ m := by
  rw [ruleQ_even_perm]
  constructor
  · intro h
    have hm : unitPerm ^ (m % 3) = 1 := by
      rw [← Nat.mod_add_div m 3, pow_add, pow_mul, unitPerm_cube, one_pow, mul_one] at h
      exact h
    have h3 : m % 3 < 3 := Nat.mod_lt _ (by norm_num)
    interval_cases hr : m % 3
    · exact Nat.dvd_of_mod_eq_zero hr
    · exact absurd (congrArg (· (0 : Fin 3)) hm) (by simpa using (unitPerm_fixedFree 0).1)
    · exact absurd (congrArg (· (0 : Fin 3)) hm) (by simpa using (unitPerm_fixedFree 0).2)
  · rintro ⟨k, rfl⟩
    rw [pow_mul, unitPerm_cube, one_pow]

end QOU.FluidDynamics.RibbonFlipStokes
