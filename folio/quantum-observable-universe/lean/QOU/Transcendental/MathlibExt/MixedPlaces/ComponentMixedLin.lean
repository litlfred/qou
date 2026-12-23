import MathlibExt.NumberFieldReduction
import QOU.Transcendental.MathlibExt.NumberFieldComparison
import QOU.Transcendental.MathlibExt.SiegelRadii

/-!
# Frames over the mixed space and their components at the archimedean places, step 1 of 8: `component_mixedLin`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.component_mixedLin`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

/-- The component of a vector. -/
noncomputable def vecAt (w : Places K) (v : Fin N → mixedSpace K) :
    EuclideanSpace (PlaceField w) (Fin N) := WithLp.toLp 2 fun j => component w (v j)

variable [NumberField K]

/-- The operator at a place. -/
noncomputable def opAt (a : PlacePoints K (Fin N)) (w : Places K) : Op (PlaceField w) N :=
  place (fun w : Places K => PlaceField w) N w a

/-- The action on the vectors over the mixed space. -/
noncomputable def mixedLin (a : PlacePoints K (Fin N)) :
    (Fin N → mixedSpace K) →ₗ[mixedSpace K] (Fin N → mixedSpace K) where
  toFun v i := ofComponents fun w => opAt a w (vecAt w v) i
  map_add' v v' := funext fun i => component_ext fun w => by
    have h : vecAt w (v + v') = vecAt w v + vecAt w v' :=
      congrArg (WithLp.toLp 2) (funext fun j => map_add (component w) _ _)
    rw [Pi.add_apply, map_add, component_ofComponents, component_ofComponents,
      component_ofComponents, h, map_add]
    rfl
  map_smul' c v := funext fun i => component_ext fun w => by
    have h : vecAt w (c • v) = component w c • vecAt w v :=
      congrArg (WithLp.toLp 2) (funext fun j => map_mul (component w) _ _)
    rw [RingHom.id_apply, Pi.smul_apply, smul_eq_mul, map_mul, component_ofComponents,
      component_ofComponents, h, map_smul]
    rfl

omit [NumberField K] in
theorem component_mixedLin (a : PlacePoints K (Fin N)) (v : Fin N → mixedSpace K) (i : Fin N)
    (w : Places K) :
    component w (mixedLin a v i) = opAt a w (vecAt w v) i :=
  component_ofComponents (fun w => opAt a w (vecAt w v) i) w

end MathlibExt.GeneralLinear
