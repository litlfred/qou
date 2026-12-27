/-
  Results that need only rank two, made conditional on the coamenability principle
  `FibreKestenCoamenable` instead of on N46 (owner, 2026-12-13: "see what we can make
  conditional on this in N table").

  Each theorem below takes `[FibreKestenCoamenable n]` (no instance; a principle, not a theorem)
  and discharges the rank-two input of an existing result:

  * `polyBounded_of_coamenable`: coamenability gives N46's polynomial growth, so every result
    proved from N46 (`FibreRankGrowthDischarge`) holds under coamenability;
  * `volume_from_rigidity_of_coamenable` (`lem:volume-from-rigidity`);
  * `su2_emergence_rank_of_coamenable` (`thm:su2-emergence`, the rank half);
  * `ranks_of_coamenable`: the Clebsch–Gordan ranks are `k + 1`;
  * `gauge_dim_of_coamenable`: `n² − 1 = 3`;
  * `nucleon_charges_of_coamenable` (G9 `charge_Q`): with the determinant condition written
    for a rank-`n` doublet, `n·y_V + 3·y_W = 0` (doubled `y = 2Y`, `Q = T₃ + Y`), the nucleon charges are `(1, 0)`. For a general
    `n` the same hypotheses give `3(y_W + y_V) = 3 − n` (`baryon_hypercharge_general`), so the
    charges depend on the rank and coamenability is what fixes them. N12 and N34 stay.

  -- Ref: [leitner2026] register rows N12, N34, N46; `def:coulomb-charge`.
  -- Ref: [banicavergnioux2009] https://arxiv.org/abs/math/0611232 Prop 2.1.
-/
import QOU.BraidsAndKnots.FibreCoamenability
import QOU.BraidsAndKnots.FibreRankGrowthDischarge
import QOU.StandardModel.NucleonChargeFromStabiliser

namespace QOU.BraidsAndKnots.FibreCoamenabilityDischarge

open QOU.BraidsAndKnots.FibreRankGrowth QOU.BraidsAndKnots.FibreRankMinimality
  QOU.BraidsAndKnots.FibreCoamenability

/-- Coamenability gives N46 (polynomial growth of the fibre ranks). -/
theorem polyBounded_of_coamenable (n : ℕ) [h : FibreKestenCoamenable n] :
    PolyBounded (ranks (n : ℤ)) :=
  (kestenCoamenable_iff_polyBounded h.admissible).mp h.kesten

/-- The Clebsch–Gordan ranks are `k + 1` under coamenability. -/
theorem ranks_of_coamenable (n : ℕ) [FibreKestenCoamenable n] (k : ℕ) :
    ranks (n : ℤ) k = (k : ℤ) + 1 := by
  have h2 : n = 2 := rank_eq_two n
  subst h2
  exact eq_succ_of_two (ranks_fibreRanks 2) k

/-- **Volume form from rigidity, under coamenability.** -/
theorem volume_from_rigidity_of_coamenable {R M : Type*} [CommRing R]
    (h2 : ∀ x : R, (2 : R) * x = 0 → x = 0)
    (B : M → M → R) (hskew : ∀ v w, B w v = -B v w) (n : ℕ) [h : FibreKestenCoamenable n] :
    (∀ v, B v v = 0) ∧ n = 2 ∧ _root_.QOU.exteriorSquareDim n = 1 :=
  volume_from_rigidity_of_growth h2 B hskew (ranks_fibreRanks _) h.admissible
    (polyBounded_of_coamenable n)

/-- **Rank half of `thm:su2-emergence`, under coamenability.** -/
theorem su2_emergence_rank_of_coamenable (N : ℕ) [h : FibreKestenCoamenable N] :
    N = 2 ∧ _root_.QOU.BraidsAndKnots.exteriorSquareDim N = 1 ∧ N ≠ 3 :=
  su2_emergence_rank_of_growth (ranks_fibreRanks _) h.admissible (polyBounded_of_coamenable N)

/-- **`dim su(n) = n² − 1 = 3`, under coamenability.** -/
theorem gauge_dim_of_coamenable (n : ℕ) [FibreKestenCoamenable n] : n ^ 2 - 1 = 3 := by
  rw [rank_eq_two n]; norm_num

section Charge

variable {R : Type*} [CommRing R]

/-- For a rank-`n` doublet the stabiliser and determinant conditions give the doubled baryon
hypercharge `3(y_W + y_V) = 3 − n`, with `y = 2Y` and `Q = T₃ + Y` (so `2Q = 2T₃ + y`): the
charges depend on the rank. -/
theorem baryon_hypercharge_general (n : ℕ) (yV yW : R) (hstab : -1 + yV = 0)
    (hdet : (n : R) * yV + 3 * yW = 0) : 3 * (yW + yV) = 3 - (n : R) := by
  have hV : yV = 1 := by linear_combination hstab
  rw [hV] at hdet ⊢
  linear_combination hdet

/-- **G9 `charge_Q` under coamenability.** With the stabiliser condition (N12) and the
determinant condition for the rank-`n` doublet (N34), coamenability fixes the nucleon charges
`(Q_p, Q_n) = (1, 0)`. -/
theorem nucleon_charges_of_coamenable (n : ℕ) [FibreKestenCoamenable n]
    (h2 : ∀ x : R, (2 : R) * x = 0 → x = 0) (yV yW Qp Qn : R)
    (hstab : -1 + yV = 0) (hdet : (n : R) * yV + 3 * yW = 0)
    (hp : 2 * Qp = 1 + 3 * (yW + yV)) (hn : 2 * Qn = -1 + 3 * (yW + yV)) :
    Qp = 1 ∧ Qn = 0 := by
  have hn2 : n = 2 := rank_eq_two n
  have hY := baryon_hypercharge_general n yV yW hstab hdet
  rw [hn2] at hY
  push_cast at hY
  refine ⟨?_, ?_⟩
  · have : 2 * (Qp - 1) = 0 := by linear_combination hp + hY
    linear_combination h2 _ this
  · exact h2 Qn (by linear_combination hn + hY)

end Charge

end QOU.BraidsAndKnots.FibreCoamenabilityDischarge
