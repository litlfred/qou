import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6
import QOU.Transcendental.MathlibExt.DotSphereSimplyConnected

/-!
# The model `S⁶` is simply connected

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.simplyConnected_modelS6`
-/

namespace QOU.Eightfold.ButruilleNK.S6

/-- **The model `S⁶` is simply connected.** -/
theorem simplyConnected_modelS6 : SimplyConnectedSpace modelS6.X.M :=
  simplyConnectedSpace_dotSphere (ι := Fin 7) (Homeomorph.refl _) (by simp)

end QOU.Eightfold.ButruilleNK.S6
