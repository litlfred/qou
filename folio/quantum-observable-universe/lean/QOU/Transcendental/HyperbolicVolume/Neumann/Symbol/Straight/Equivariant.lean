import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Point
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ProjTriangle
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt

/-!
# The group acts on straight triangles by projective maps of the parameters

Archimedean step: T1 smul_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- The vector of a point `(x, y, t)` with `t ≥ 0` in the space of Hermitian matrices. -/
noncomputable def hermVec (p : Fin 3 → ℝ) : ℝ × ℂ × ℝ := (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2, ⟨p 0, p 1⟩, 1)

/-- **The action on a straight triangle.** If `g` maps the vectors of the vertices `v` to positive multiples `w i` of the vectors of the points
`v'`, then it maps the straight triangle on `v` to the straight triangle on `v'`, with a projective change of the parameters. -/
theorem smul_straightPt (g : SL2) {v v' : Fin 3 → Fin 3 → ℝ} {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i)
    (h : ∀ i, hermAct (ent g) (hermVec (v i)) = w i • hermVec (v' i)) :
    (∀ q ∈ corner ℝ 2, 0 < projDen w q) ∧
      ∀ q, 0 < projDen w q → 0 < rad v q → toSL2C g • straightPt v q = straightPt v' (proj w q) := by
  have hsum : ∀ (v : Fin 3 → Fin 3 → ℝ) (q : Fin 2 → ℝ), ∑ i, baryCoord q i • hermVec (v i) = (rad v q + meanCoord v q 0 ^ 2 + meanCoord v q 1 ^ 2, ⟨meanCoord v q 0, meanCoord v q 1⟩, 1) := fun v q => by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · rw [Prod.fst_sum]
      show ∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) = _
      simp only [rad]; ring
    · rw [Prod.snd_sum, Prod.fst_sum]
      refine Complex.ext ?_ ?_
      · rw [Complex.re_sum]
        show _ = ∑ i, baryCoord q i * v i 0
        refine Finset.sum_congr rfl fun i _ => ?_
        show (baryCoord q i • (⟨v i 0, v i 1⟩ : ℂ)).re = _
        rw [Complex.smul_re]; rfl
      · rw [Complex.im_sum]
        show _ = ∑ i, baryCoord q i * v i 1
        refine Finset.sum_congr rfl fun i _ => ?_
        show (baryCoord q i • (⟨v i 0, v i 1⟩ : ℂ)).im = _
        rw [Complex.smul_im]; rfl
    · rw [Prod.snd_sum, Prod.snd_sum]
      show ∑ i, baryCoord q i * 1 = 1
      simp only [mul_one, sum_baryCoord]
  refine ⟨fun q hq => ?_, fun q hD hr => ?_⟩
  · have h0 := baryCoord_nonneg hq
    have h1 : projDen w q = ∑ i, w i * baryCoord q i := by
      rw [Fin.sum_univ_three]
      show w 0 * (1 - q 0 - q 1) + w 1 * q 0 + w 2 * q 1 = w 0 * (1 - ∑ j, q j) + w 1 * q 0 + w 2 * q 1
      rw [Fin.sum_univ_two]; ring
    rw [h1]
    refine Finset.sum_pos' (fun i _ => mul_nonneg (hw i).le (h0 i)) ?_
    by_contra hc
    push_neg at hc
    have : ∑ i, baryCoord q i = 0 := Finset.sum_eq_zero fun i hi => le_antisymm (nonpos_of_mul_nonpos_right (hc i hi) (hw i)) (h0 i)
    rw [sum_baryCoord] at this
    exact one_ne_zero this
  let P : H3 := ⟨⟨meanCoord v q 0, meanCoord v q 1⟩, Real.sqrt (rad v q), Real.sqrt_pos.2 hr⟩
  have hP : liftH P = ∑ i, baryCoord q i • hermVec (v i) := by
    rw [hsum, liftH]
    refine Prod.ext ?_ rfl
    show ‖(⟨meanCoord v q 0, meanCoord v q 1⟩ : ℂ)‖ ^ 2 + Real.sqrt (rad v q) ^ 2 = _
    rw [Real.sq_sqrt hr.le, Complex.sq_norm, Complex.normSq_mk]; ring
  obtain ⟨ρ, hρ, e⟩ := liftH_smulH g P
  have hb : ∀ i, baryCoord q i * w i = projDen w q * baryCoord (proj w q) i := fun i => by
    have := hD.ne'
    fin_cases i
    · show (1 - ∑ j, q j) * w 0 = projDen w q * (1 - ∑ j, proj w q j)
      rw [Fin.sum_univ_two, Fin.sum_univ_two]
      show (1 - (q 0 + q 1)) * w 0 = projDen w q * (1 - (w 1 * q 0 / projDen w q + w 2 * q 1 / projDen w q))
      field_simp
      unfold projDen; ring
    · show q 0 * w 1 = projDen w q * (w 1 * q 0 / projDen w q)
      field_simp
    · show q 1 * w 2 = projDen w q * (w 2 * q 1 / projDen w q)
      field_simp
  have e2 : liftH (smulH g P) = (ρ * projDen w q) • ∑ i, baryCoord (proj w q) i • hermVec (v' i) := by
    rw [e, hP, hermAct_fsum, mul_smul, Finset.smul_sum (r := projDen w q)]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [h, smul_smul, smul_smul, hb]
  rw [hsum] at e2
  have e3 : ρ * projDen w q = 1 := by
    have := congrArg (fun X => X.2.2) e2
    have : (1 : ℝ) = ρ * projDen w q * 1 := this
    linarith
  rw [e3, one_smul] at e2
  have ez : (smulH g P).z = ⟨meanCoord v' (proj w q) 0, meanCoord v' (proj w q) 1⟩ := congrArg (fun X => X.2.1) e2
  have et : (smulH g P).t ^ 2 = rad v' (proj w q) := by
    have : ‖(smulH g P).z‖ ^ 2 + (smulH g P).t ^ 2 = _ := congrArg (fun X => X.1) e2
    rw [ez, Complex.sq_norm, Complex.normSq_mk] at this
    linarith
  have key : toSL2C g • coordPt P = coordPt (smulH g P) := (mobiusSMul_of_mem (coordPt_mem P)).trans (poincareExt_smulH g P)
  have c1 : coordPt P = straightPt v q := rfl
  rw [c1] at key
  rw [key]
  funext k
  fin_cases k
  · show (smulH g P).z.re = meanCoord v' (proj w q) 0; rw [ez]
  · show (smulH g P).z.im = meanCoord v' (proj w q) 1; rw [ez]
  · show (smulH g P).t = Real.sqrt (rad v' (proj w q)); rw [← et, Real.sqrt_sq (smulH g P).pos.le]

end QOU.HyperbolicVolume.Neumann
