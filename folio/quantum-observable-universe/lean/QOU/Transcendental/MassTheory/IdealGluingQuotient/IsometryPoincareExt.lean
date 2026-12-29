import QOU.Transcendental.MassTheory.IdealGluingQuotient.VecHomeo

/-!
# The space of an ideal gluing: `isometry_poincareExt`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `isometry_poincareExt`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.UnitSphereInversion

namespace QOU.HyperbolicVolume

/-- `g ∈ SL₂(ℂ)` acts on `H³` by isometries (Poincaré extension). -/
theorem isometry_poincareExt (g : SL2C) :
    Isometry fun p : H3 => vecHomeo.symm ⟨poincareExt (g : SL2C) (vecHomeo p).1, poincareExt_mapsTo g.2 (vecHomeo p).2⟩ := by
  refine Isometry.of_dist_eq fun p q => ?_
  have hc : ∀ p q : H3, Real.cosh (dist p q) =
      1 + nsq ((vecHomeo p).1 - (vecHomeo q).1) / (2 * ((vecHomeo p).1 2 * (vecHomeo q).1 2)) := by
    intro p q
    have hv (p : H3) : (vecHomeo p).1 = ![p.z.re, p.z.im, p.t] := rfl
    rw [H3.cosh_dist, Complex.sq_norm, Complex.normSq_apply, hv, hv]
    simp only [nsq, Pi.sub_apply, Complex.sub_re, Complex.sub_im,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    ring
  have hinj : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.cosh a = Real.cosh b → a = b := fun a b ha hb h => by
    have := Real.cosh_le_cosh.1 h.le
    have h2 := Real.cosh_le_cosh.1 h.ge
    rw [abs_of_nonneg ha, abs_of_nonneg hb] at this h2
    exact le_antisymm this h2
  refine hinj _ _ dist_nonneg dist_nonneg ?_
  rw [hc, hc, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
  have hp := (vecHomeo p).2
  have hq := (vecHomeo q).2
  have e := cqEmb.nsq_sub_poincareExt real_pos_isUnit complex_eq_zero_or_isUnit g.2 hp hq
  have h1 : 0 < (vecHomeo p).1 2 * (vecHomeo q).1 2 := mul_pos hp hq
  have h2 : 0 < poincareExt (g : SL2C) (vecHomeo p).1 2 * poincareExt (g : SL2C) (vecHomeo q).1 2 :=
    mul_pos (poincareExt_mapsTo g.2 hp) (poincareExt_mapsTo g.2 hq)
  congr 1
  rw [div_eq_div_iff (by positivity) (by positivity)]
  linear_combination 2 * e

end QOU.HyperbolicVolume
