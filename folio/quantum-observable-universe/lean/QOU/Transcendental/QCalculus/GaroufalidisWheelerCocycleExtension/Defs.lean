import QCalculus.GaroufalidisWheelerCutPlane
import QOU.Transcendental.QCalculus.GaroufalidisWheelerSlashReal
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Normed.Module.Basic

/-!
# `GaroufalidisWheelerCocycleExtension`: definitions

The overview is in `GaroufalidisWheelerCocycleExtension.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open Complex
open scoped MatrixGroups

noncomputable section


variable {P A ι : Type*} [NormedAddCommGroup P] [NormedSpace ℂ P]

/-- The action on `(z, u, τ)`. -/
def actPt (γ : SL(2, ℤ)) (x : ℂ × P × ℂ) : ℂ × P × ℂ :=
  (x.1 / jfac γ x.2.2, (jfac γ x.2.2)⁻¹ • x.2.1, actT γ x.2.2)

/-- `F` is analytic at `x` if `x` is good, and meromorphic in `z` there if `mer x`. -/
def RegularAt (entry : ι → ι → A → ℂ) (good mer : ℂ × P × ℂ → Prop) (F : ℂ × P × ℂ → A)
    (x : ℂ × P × ℂ) : Prop :=
  (good x → ∀ i k, AnalyticAt ℂ (fun y => entry i k (F y)) x) ∧
    (mer x → ∀ i k, MeromorphicAt (fun z => entry i k (F (z, x.2))) x.1)

end

end QOU.QCalculus.GaroufalidisWheelerSlash
