import QOU.Transcendental.LayeredGluing.FoldedHyperbolic

/-!
# LayeredGluing: the hyperbolic volume of a 2-bridge word

* `IsFoldedVolume w v`: `v` is the largest volume of the angle structures of `folded w`.
* `folded_volume`: if `w` has both letters, there is exactly one such number. It is the volume of the hyperbolic structure of `folded_hyperbolic`: the sum of the volumes
  of ideal tetrahedra whose angles are the only angle structure at which the maximum is attained.

Archimedean step: T3 `folded_volume`

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.HyperbolicVolume.Angled
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- **The hyperbolic volume of a 2-bridge word**: `v` is the largest volume of an angle structure of its folded layers. -/
def IsFoldedVolume {m : ℕ} (w : Fin (m + 1) → Bool) (v : ℝ) : Prop := IsGreatest (volume '' {q | IsAngled (folded w) Real.pi q}) v

/-- **The largest volume is the hyperbolic one.** It exists, it is attained at one angle structure only, and it is the total volume of the ideal tetrahedra with these
angles. -/
theorem folded_volume {m : ℕ} {w : Fin (m + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃! v : ℝ, IsFoldedVolume w v ∧ ∃ (p : Fin (m * 2) × Fin 3 → ℝ) (φ : Fin (m * 2) → Point (Fin 4) ℝ 2 → H3), IsAngled (folded w) Real.pi p ∧
      (∀ t, IsIdealTet (fun j => p (t, j)) (φ t)) ∧ ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal v ∧
      volume p = v ∧ ∀ q, IsAngled (folded w) Real.pi q → q ≠ p → volume q < v := by
  obtain ⟨p, -, φ, hp, -, -, hφ, -, hv, hm⟩ := folded_hyperbolic hR hL
  have e : IsFoldedVolume w (volume p) := ⟨⟨p, hp, rfl⟩, by
    rintro _ ⟨q, hq, rfl⟩
    by_cases h : q = p
    · rw [h]
    · exact (hm q hq h).le⟩
  refine ⟨volume p, ⟨e, p, φ, hp, hφ, ?_, rfl, hm⟩, fun v hv => hv.1.unique e⟩
  have ps := fun t => QOU.Archimedean.BlochWignerPositive.lob_sum_pos (hp.pos t 0) (hp.pos t 1) (hp.pos t 2) ((Fin.sum_univ_three _).symm.trans (hp.tet t))
  rw [Finset.sum_congr rfl fun t _ => hv t, ← ENNReal.ofReal_sum_of_nonneg fun t _ => (ps t).le, volume, Fintype.sum_prod_type]
  exact congrArg ENNReal.ofReal (Finset.sum_congr rfl fun t _ => (Fin.sum_univ_three fun j => BlochWignerLobachevsky.Lob (p (t, j))).symm)

end QOU.Core.LayeredGluing
