import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.Defs

/-!
# The degrees of the characteristic map along a continuous loop: `continuous_charMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

Archimedean step: T2 `continuous_charMap`

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The characteristic map along continuous curves is continuous. -/
lemma continuous_charMap {A : Type*} [TopologicalSpace A] {x y z : A → S3} (hx : Continuous x) (hy : Continuous y) (hz : Continuous z)
    (hxy : ∀ a, x a ≠ y a) (hyz : ∀ a, y a ≠ z a) (hzx : ∀ a, z a ≠ x a) : Continuous fun a => charMap (x a) (y a) (z a) := by
  have key : ∀ {X Y Z : Fin 4 → A → ℝ}, (∀ i, Continuous (X i)) → (∀ i, Continuous (Y i)) → (∀ i, Continuous (Z i)) →
      Continuous fun e => charF (fun i => X i e) (fun i => Y i e) fun i => Z i e := by
    intro X Y Z hX hY hZ
    refine continuous_pi fun i => ?_
    fin_cases i <;> simp only [charF, dotF, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_three] <;> fun_prop
  have co : ∀ {w : A → S3}, Continuous w → ∀ i : Fin 4, Continuous fun a => (w a).v i := fun hw i =>
    (EuclideanSpace.proj i : E4 →L[ℝ] ℝ).continuous.comp (isEmbedding_v.continuous.comp hw)
  have c : Continuous fun a => confF (x a) (y a) (z a) := key (co hx) (co hy) (co hz)
  have h0 : ∀ a, confF (x a) (y a) (z a) ≠ 0 := fun a => confF_ne (hxy a).symm (hzx a) (hyz a)
  have cn : Continuous nrm := (continuous_norm.comp (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous)
  exact ((cn.comp c).inv₀ fun a => nrm_ne (h0 a)).smul c

end QOU.TripleLinking
