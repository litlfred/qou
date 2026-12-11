import QOU.Core.Sl2Cross
import QOU.FluidDynamics.LambCalculus
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler

/-!
# `sl2_lamb`

One link of `QOU.Transcendental.FluidDynamics.LambCalculusArchimedean`:
The two archimedean Lamb calculi.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 sl2_lamb
-/

namespace QOU.FluidDynamics.LambCalculusArchimedean
open QOU.FluidDynamics BeltramiSteadyEuler

/-- Read a coordinate vector of scalar fields as a `VField`. -/
def toV (u : Fin 3 → SField) : VField := ⟨u 0, u 1, u 2⟩

end QOU.FluidDynamics.LambCalculusArchimedean

namespace QOU.FluidDynamics.LambCalculusArchimedean
open QOU.FluidDynamics BeltramiSteadyEuler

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
    · simpa [LambCalculus.crossLin_apply] using lamb₁ (toV u) hu x y z
    · simpa [LambCalculus.crossLin_apply] using lamb₂ (toV u) hu x y z
    · simpa [LambCalculus.crossLin_apply] using lamb₃ (toV u) hu x y z

/-! ## Left-invariant fields on `sl₂(ℝ)` -/

end QOU.FluidDynamics.LambCalculusArchimedean

namespace QOU.FluidDynamics.LambCalculusArchimedean
open QOU.FluidDynamics BeltramiSteadyEuler

/-- Coefficients `(a, b, c)` as an `L3`. -/
def toL3 (v : Fin 3 → ℝ) : L3 := ⟨v 0, v 1, v 2⟩

end QOU.FluidDynamics.LambCalculusArchimedean

namespace QOU.FluidDynamics.LambCalculusArchimedean
open QOU.FluidDynamics BeltramiSteadyEuler

/-- An `L3` as a coefficient vector. -/
def ofL3 (u : L3) : Fin 3 → ℝ := ![u.a, u.b, u.c]

end QOU.FluidDynamics.LambCalculusArchimedean

namespace QOU.FluidDynamics.LambCalculusArchimedean
open QOU.FluidDynamics BeltramiSteadyEuler

/-- **The left-invariant Lamb identity** on `(sl₂(ℝ), diag(1,1,s²))`:
`∇_u u = −u × curl u`. -/
theorem sl2_lamb {s : ℝ} (hs : s ≠ 0) (v : Fin 3 → ℝ) :
    ofL3 (L3.nab s (toL3 v) (toL3 v)) = 0 - sl2Cross s v (ofL3 (L3.curl s (toL3 v))) := by
  ext i
  fin_cases i <;>
    simp [ofL3, toL3, sl2Cross_apply, L3.nab, L3.K, L3.g, L3.br, L3.curl, L3.e3,
      L3.eX, L3.eY, L3.eV] <;> field_simp <;> ring

end QOU.FluidDynamics.LambCalculusArchimedean
