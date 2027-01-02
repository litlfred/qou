import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.IntegralSquare
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.SolidFormEq

/-!
# Pontryagin's invariant of three-component links: `sliceInt_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `sliceInt_eq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The integral over a slice, in terms of the degree integral of the first theorem. -/
lemma sliceInt_eq {g : E3 → E3} (hg : ContDiff ℝ 1 g) (h1 : ∀ x, nrm (g x) = 1) (i : Fin 3) (s : ℝ) {P : ℝ → ℝ → E3}
    (hP : P = (fun a b => i.insertNth s ![a, b]) ∨ P = fun a b => i.insertNth s ![b, a])
    (da : ∀ a b, HasDerivAt (fun a => P a b) (Pi.single (i + 1) 1) a) (db : ∀ a b, HasDerivAt (P a) (Pi.single (i + 2) 1) b) :
    sliceInt (fun x => qI (g x)) i s = 4 * π * degInt 1 1 fun a b => g (P a b) := by
  have hd := fun x => (hg.differentiable one_ne_zero x)
  have pt : ∀ x, vol3 (qI (g x)) (pDer (fun x => qI (g x)) (i + 1) x) (pDer (fun x => qI (g x)) (i + 2) x) =
      4 * π * solidForm (g x) (pDer g (i + 1) x) (pDer g (i + 2) x) := fun x => by
    rw [pDer_clm qI (hd x), pDer_clm qI (hd x), solidForm_eq (h1 x)]
  have e1 : ∀ a b, deriv (fun a => g (P a b)) a = pDer g (i + 1) (P a b) := fun a b => ((hd _).hasFDerivAt.comp_hasDerivAt a (da a b)).deriv
  have e2 : ∀ a b, deriv (fun b => g (P a b)) b = pDer g (i + 2) (P a b) := fun a b => ((hd _).hasFDerivAt.comp_hasDerivAt b (db a b)).deriv
  simp only [sliceInt, pt, integral_const_mul, degInt, e1, e2]
  congr 1
  rw [integral_square]
  rcases hP with rfl | rfl
  · rfl
  · rw [Measure.volume_eq_prod, ← setIntegral_prod_swap]
    rfl

end QOU.TripleLinking
