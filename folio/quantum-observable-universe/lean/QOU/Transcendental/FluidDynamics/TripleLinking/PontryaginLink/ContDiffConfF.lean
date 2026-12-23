import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `contDiff_confF`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `contDiff_confF`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The map `F` along three continuously differentiable maps into the 3-sphere is continuously differentiable. -/
lemma contDiff_confF {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {x y z : E → S3} (hx : ContDiff ℝ 1 fun e => (x e).v)
    (hy : ContDiff ℝ 1 fun e => (y e).v) (hz : ContDiff ℝ 1 fun e => (z e).v) : ContDiff ℝ 1 fun e => confF (x e) (y e) (z e) := by
  have key : ∀ {X Y Z : Fin 4 → E → ℝ}, (∀ i, ContDiff ℝ 1 (X i)) → (∀ i, ContDiff ℝ 1 (Y i)) → (∀ i, ContDiff ℝ 1 (Z i)) →
      ContDiff ℝ 1 fun e => charF (fun i => X i e) (fun i => Y i e) fun i => Z i e := by
    intro X Y Z hX hY hZ
    refine contDiff_pi.2 fun i => ?_
    fin_cases i <;> simp only [charF, dotF, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_three] <;> fun_prop
  exact key (contDiff_euclidean.1 hx) (contDiff_euclidean.1 hy) (contDiff_euclidean.1 hz)

end QOU.TripleLinking
