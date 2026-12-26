import QOU.Transcendental.HyperbolicVolume.Angled.LogShape

/-!
# The holonomy of a curve that is given as a walk

Its real part is a sum of differences of `log sin`, and its imaginary part is the signed sum of the
angles that the curve cuts off.

Archimedean step: T3 holonomy_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

/-- The holonomy of a curve that is given as a walk. -/
theorem holonomy_eq (h : G.WellFormed) (hp : IsAngled G Real.pi p) {d : Side n}
    (hd : d.2.1 ≠ d.2.2) {b : ℕ → Bool} {N : ℕ} {s : ℕ → Seg n}
    (hs : ∀ j < N, s j = segOf (b j) (walk (step G) d b j) (walk_ne h hd b j)) :
    holonomy (fun x => Complex.log (shape p x)) s N =
      ((∑ j ∈ Finset.range N, (logSin p (sideKey (exitSide (b j) (walk (step G) d b j))) -
        logSin p (sideKey (walk (step G) d b j))) : ℝ) : ℂ) +
      ((∑ j ∈ Finset.range N, sgn (b j) *
        p (sideKey (exitSide (!b j) (walk (step G) d b j))) : ℝ) : ℂ) * Complex.I := by
  rw [holonomy, Complex.ofReal_sum, Complex.ofReal_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [hs j (Finset.mem_range.1 hj), segOf_turn, segOf_corner, log_shape hp,
    ← sgn_mul_sub (b j) (logSin p) (walk_ne h hd b j), zsmul_eq_mul]
  push_cast
  ring

end QOU.HyperbolicVolume.Angled
