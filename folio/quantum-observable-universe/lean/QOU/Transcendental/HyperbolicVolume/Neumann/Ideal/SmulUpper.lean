import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SimplexIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt

/-!
# The action of the upper triangular matrices

Archimedean step: T1 smul_of_upper
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

open scoped ComplexConjugate

attribute [local instance] mobiusAction

/-- **An upper triangular matrix** acts by `z ↦ a (a z + b)` and multiplies the height by `|a|²`. -/
theorem smul_of_upper {g : SL2C} (hg : g 1 0 = 0) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    (⟨(g • p) 0, (g • p) 1⟩ : ℂ) = g 0 0 * (g 0 0 * ⟨p 0, p 1⟩ + g 0 1) ∧ (g • p) 2 = Complex.normSq (g 0 0) * p 2 := by
  obtain ⟨g', rfl⟩ := exists_toSL2C g
  obtain ⟨y, rfl⟩ := exists_coordPt hp
  have hact : toSL2C g' • coordPt y = coordPt (smulH g' y) := (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g' y)
  rw [hact]
  obtain ⟨r, hr, e⟩ := liftH_smulH g' y
  have hdet : toSL2C g' 0 0 * toSL2C g' 1 1 = 1 := by have := sl_det (toSL2C g'); rwa [hg, mul_zero, sub_zero] at this
  set a := toSL2C g' 0 0 with ha
  set b := toSL2C g' 0 1 with hb
  set d := toSL2C g' 1 1 with hd
  have e0 : e00 (ent g') = a := rfl
  have e1 : e01 (ent g') = b := rfl
  have e2 : e10 (ent g') = 0 := hg
  have e3 : e11 (ent g') = d := rfl
  have h3 : (1 : ℝ) = r * (A11 (ent g') (liftH y)).re := congrArg (fun X => X.2.2) e
  have h2 : (smulH g' y).z = r • A01 (ent g') (liftH y) := congrArg (fun X => X.2.1) e
  have h1 : ‖(smulH g' y).z‖ ^ 2 + (smulH g' y).t ^ 2 = r * (A00 (ent g') (liftH y)).re := congrArg (fun X => X.1) e
  have c3 : (1 : ℂ) = r * (d * conj d) := by
    have : ((1 : ℝ) : ℂ) = r * A11 (ent g') (liftH y) := by rw [← re_A11, ← Complex.ofReal_mul, ← h3]
    rw [Complex.ofReal_one] at this
    rw [this, A11, e2, e3, liftH]; simp
  have hra : (r : ℂ) * conj d = a := by linear_combination -a * c3 - r * conj d * hdet
  have hz : (smulH g' y).z = a * (a * y.z + b) := by
    rw [h2, Complex.real_smul, A01, e0, e1, e2, e3, liftH, ← hra]
    simp only [map_zero, mul_zero, zero_mul, zero_add, Complex.ofReal_one, one_mul]; ring
  have hr2 : (r : ℂ) = a * conj a := by
    have := congrArg conj hra
    rw [map_mul, Complex.conj_conj, Complex.conj_ofReal] at this
    linear_combination a * this - r * hdet
  have ht : ((smulH g' y).t : ℂ) ^ 2 = (a * conj a * y.t) ^ 2 := by
    have e4 : ((‖(smulH g' y).z‖ ^ 2 + (smulH g' y).t ^ 2 : ℝ) : ℂ) = r * A00 (ent g') (liftH y) := by rw [h1, Complex.ofReal_mul, re_A00]
    have n : ∀ w : ℂ, ((‖w‖ : ℂ)) ^ 2 = w * conj w := fun w => by rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; ring
    push_cast at e4
    rw [n, hz, A00, e0, e1, liftH, hr2] at e4
    simp only [map_mul, map_add] at e4
    push_cast at e4
    rw [n] at e4
    linear_combination e4
  refine ⟨hz, ?_⟩
  have h5 : (smulH g' y).t ^ 2 = (Complex.normSq a * y.t) ^ 2 := by
    apply Complex.ofReal_injective
    push_cast
    rw [ht, Complex.mul_conj]
  exact (pow_left_inj₀ (smulH g' y).pos.le (mul_nonneg (Complex.normSq_nonneg _) y.pos.le) two_ne_zero).1 h5

end QOU.HyperbolicVolume.Neumann
