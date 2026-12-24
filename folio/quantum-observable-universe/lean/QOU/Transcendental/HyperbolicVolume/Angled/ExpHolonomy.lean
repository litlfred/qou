import QOU.Core.AngledGluingWalk
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# The holonomy as a product of shape parameters

Archimedean step: T3 exp_holonomy
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- The exponential of the holonomy of a curve that is given as a walk. -/
theorem exp_holonomy {n : ℕ} {G : Gluing n} (h : G.WellFormed) {z : Fin n × Fin 3 → ℂ}
    (hz : ∀ d : Side n, d.2.1 ≠ d.2.2 → z (sideKey d) ≠ 0) {d : Side n} (hd : d.2.1 ≠ d.2.2)
    {b : ℕ → Bool} {N : ℕ} {s : ℕ → Seg n}
    (hs : ∀ j < N, s j = segOf (b j) (walk (step G) d b j) (walk_ne h hd b j)) :
    Complex.exp (holonomy (fun x => Complex.log (z x)) s N) =
      ∏ j ∈ Finset.range N, z (sideKey (exitSide (!b j) (walk (step G) d b j))) ^ sgn (b j) := by
  rw [holonomy, Complex.exp_sum]
  refine Finset.prod_congr rfl fun j hj => ?_
  rw [hs j (Finset.mem_range.1 hj), segOf_turn, segOf_corner, zsmul_eq_mul, Complex.exp_int_mul,
    Complex.exp_log (hz _ (exitSide_ne _ (walk_ne h hd b j)))]

end QOU.HyperbolicVolume.Angled
