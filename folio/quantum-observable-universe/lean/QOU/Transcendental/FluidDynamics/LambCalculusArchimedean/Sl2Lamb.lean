import QOU.Core.Sl2Cross
import QOU.FluidDynamics.LambCalculus
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcNsExact

/-!
# `LambCalculusArchimedean`, step 1 of 2: `sl2_lamb`

Split from `QOU.Transcendental.FluidDynamics.LambCalculusArchimedean` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LambCalculusArchimedean.lean`.

Archimedean step: T3 sl2_lamb
-/

namespace QOU.FluidDynamics.LambCalculusArchimedean

open QOU.FluidDynamics BeltramiSteadyEuler

/-! ## Coordinates on ℝ³ -/

/-- Read a coordinate vector of scalar fields as a `VField`. -/
def toV (u : Fin 3 → SField) : VField := ⟨u 0, u 1, u 2⟩

/-- **The coordinate Lamb calculus on ℝ³.** -/
noncomputable def coord : LambCalculus SField (Fin 3 → SField) where
  good u := (toV u).SlicesDiff
  adv u := ![(toV u).adv (u 0), (toV u).adv (u 1), (toV u).adv (u 2)]
  ke u := (toV u).ke
  grad f := ![px f, py f, pz f]
  curl u := ![(toV u).curl₁, (toV u).curl₂, (toV u).curl₃]
  cross := LambCalculus.crossLin
  cross_self := LambCalculus.crossLin_self
  grad_neg f := by
    ext i x y z
    fin_cases i
    · exact deriv_neg_fun (fun a => f a y z) x
    · exact deriv_neg_fun (fun b => f x b z) y
    · exact deriv_neg_fun (fun c => f x y c) z
  lamb u hu := by
    ext i x y z
    fin_cases i
    · simpa [LambCalculus.crossLin_apply, toV] using lamb₁ (toV u) hu x y z
    · simpa [LambCalculus.crossLin_apply, toV] using lamb₂ (toV u) hu x y z
    · simpa [LambCalculus.crossLin_apply, toV] using lamb₃ (toV u) hu x y z

end QOU.FluidDynamics.LambCalculusArchimedean
