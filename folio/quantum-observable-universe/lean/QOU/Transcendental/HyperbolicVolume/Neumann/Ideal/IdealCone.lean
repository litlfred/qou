import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Cusp.CuspBounds
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Orientation
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt

/-!
# Neighbourhoods of an ideal point that are convex cones

A cone `C` of Hermitian matrices that is convex and stable under the addition of the null vector `(1, 0, 0)` of `∞` gives a neighbourhood of
an ideal point `c = h⁻¹ ∞`: the points of the upper half space whose matrix is moved to `C` by `h`. A straight simplex with first vertex `c` and
the other vertices in the neighbourhood lies in it, except for `c`. Horoballs and the tubes around the geodesics that end in `c` are of this form.

Archimedean step: T1 straightPt_mem_idealNbhd
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- A convex cone of Hermitian matrices, stable under the addition of the null vector of `∞`. -/
structure IsIdealCone (C : Set (ℝ × ℂ × ℝ)) : Prop where
  smul : ∀ {r : ℝ} {X}, 0 < r → X ∈ C → r • X ∈ C
  add : ∀ {X Y}, X ∈ C → Y ∈ C → X + Y ∈ C
  top : ∀ {r : ℝ} {X}, 0 ≤ r → X ∈ C → r • (1, 0, 0) + X ∈ C

/-- The neighbourhood of the ideal point `h⁻¹ ∞` given by a cone. -/
def idealNbhd (h : SL2) (C : Set (ℝ × ℂ × ℝ)) : Set (Fin 3 → ℝ) := {p | p ∈ upperHalfSpace ∧ hermAct (ent h) (hermVec p) ∈ C}

/-- **The neighbourhood is a cone from its ideal point.** -/
theorem straightPt_mem_idealNbhd {C : Set (ℝ × ℂ × ℝ)} (hC : IsIdealCone C) (h : SL2) {n : ℕ} {v : Fin (n + 1) → Fin 3 → ℝ} {r : ℝ} (hr : 0 ≤ r)
    (h0 : hermAct (ent h) (hermVec (v 0)) = r • (1, 0, 0)) (hv : ∀ j : Fin n, v j.succ ∈ idealNbhd h C) :
    ∀ q ∈ corner ℝ n \ {0}, straightPt v q ∈ idealNbhd h C := by
  intro q hq
  obtain ⟨m, K, -, -, hb⟩ := straightPt_cusp_bounds fun j => (hv j).1
  have hrad := (hb q hq).2.1
  have hs : hermVec (straightPt v q) = ∑ i, baryCoord q i • hermVec (v i) := by
    have hh : straightPt v q 2 ^ 2 = rad v q := Real.sq_sqrt hrad.le
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · rw [Prod.fst_sum]
      show meanCoord v q 0 ^ 2 + meanCoord v q 1 ^ 2 + straightPt v q 2 ^ 2 = ∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2)
      rw [hh, rad]; ring
    · rw [Prod.snd_sum, Prod.fst_sum]
      refine Complex.ext ?_ ?_
      · rw [Complex.re_sum]
        show ∑ i, baryCoord q i * v i 0 = _
        refine Finset.sum_congr rfl fun i _ => ?_
        show _ = (baryCoord q i • (⟨v i 0, v i 1⟩ : ℂ)).re
        rw [Complex.smul_re]; rfl
      · rw [Complex.im_sum]
        show ∑ i, baryCoord q i * v i 1 = _
        refine Finset.sum_congr rfl fun i _ => ?_
        show _ = (baryCoord q i • (⟨v i 0, v i 1⟩ : ℂ)).im
        rw [Complex.smul_im]; rfl
    · rw [Prod.snd_sum, Prod.snd_sum]
      show 1 = ∑ i, baryCoord q i * 1
      simp only [mul_one, sum_baryCoord]
  refine ⟨Real.sqrt_pos.2 hrad, ?_⟩
  have hn := baryCoord_nonneg hq.1
  rw [hs, hermAct_fsum, Fin.sum_univ_succ, h0, smul_smul]
  refine hC.top (mul_nonneg (hn 0) hr) ?_
  obtain ⟨j, hj⟩ : ∃ j, q j ≠ 0 := Function.ne_iff.1 hq.2
  have hsum : ∀ s : Finset (Fin n), (∃ j ∈ s, q j ≠ 0) → ∑ j ∈ s, baryCoord q j.succ • hermAct (ent h) (hermVec (v j.succ)) ∈ C := fun s => by
    refine Finset.cons_induction (fun h => ?_) (fun a s ha ih h => ?_) s
    · obtain ⟨j, hj, -⟩ := h
      exact absurd hj (Finset.notMem_empty j)
    rw [Finset.sum_cons]
    by_cases hs' : ∃ j ∈ s, q j ≠ 0
    · rcases (hq.1.1 a).eq_or_lt with h1 | h1
      · rw [show baryCoord q a.succ = 0 from h1.symm, zero_smul, zero_add]; exact ih hs'
      · exact hC.add (hC.smul h1 (hv a).2) (ih hs')
    · push_neg at hs'
      rw [Finset.sum_eq_zero fun j hj => by rw [show baryCoord q j.succ = 0 from hs' j hj, zero_smul], add_zero]
      obtain ⟨k, hk, hk'⟩ := h
      rcases Finset.mem_cons.1 hk with rfl | hk
      · exact hC.smul ((hq.1.1 k).lt_of_ne' hk') (hv k).2
      · exact absurd (hs' k hk) hk'
  exact hsum _ ⟨j, Finset.mem_univ _, hj⟩

end QOU.HyperbolicVolume.Neumann
