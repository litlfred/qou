import QOU.Transcendental.MathlibExt.RealizationAttach.RadialApply

/-!
# RealizationAttach: `continuous_radial`

* `continuous_radial`

Archimedean step: T3 `continuous_radial`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem continuous_radial :
    Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => radial p.1 p.2 := by
  refine continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
  have c1 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => p.2.1.down.1 i :=
    (continuous_coord i).comp (continuous_subtype_val.comp continuous_snd)
  have c2 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => minCoord p.2.1 :=
    continuous_minCoord.comp (continuous_subtype_val.comp continuous_snd)
  have c3 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => (scale p.2.1)⁻¹ :=
    (continuous_scale.comp (continuous_subtype_val.comp continuous_snd)).inv₀
      fun p => scale_ne_zero p.2.2
  have c4 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => toNNReal p.1 :=
    toNNReal_continuous.comp continuous_fst
  have c5 : Continuous fun p : I × {t : simplex.{u} m // t ≠ bary m} => toNNReal (σ p.1) :=
    toNNReal_continuous.comp (continuous_symm.comp continuous_fst)
  exact (c5.mul c1).add (c4.mul ((c1.sub c2).mul c3))

end SSet
