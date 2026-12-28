import BraidKnotOctonion.TwistorLie
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Analysis.Normed.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.ExpInvariant
import QOU.Transcendental.MathlibExt.ExpMemSubalgebra

/-!
# The Lie algebra of `Sp(2)` in the continuous linear maps of `ℂ⁴`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.exists_exp`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open scoped Quaternion
open MathlibExt.TwistorFrame NormedSpace

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The algebra of the continuous complex linear maps of `ℂ⁴`. -/
abbrev End4 := C4 →L[ℂ] C4

instance : FiniteDimensional ℝ End4 := FiniteDimensional.complexToReal End4

/-- The representation of `Sp(2)` on `ℂ⁴`. -/
noncomputable def rep4 : Sp2 →* End4 where
  toFun g := LinearMap.toContinuousLinearMap (lin4 g)
  map_one' := ContinuousLinearMap.ext lin4_one
  map_mul' g h := ContinuousLinearMap.ext (lin4_mul g h)

/-- The Lie algebra of `Sp(2)`: the infinitesimal symmetries of `om` and `jhat`. -/
def lieSp2 : LieSubalgebra ℝ End4 where
  carrier := {a | IsInfSym (a : C4 →ₗ[ℂ] C4)}
  zero_mem' := ⟨fun x y => by simp [om], fun x => by
    change (0 : C4) = jhat 0
    refine funext4 ?_ ?_ ?_ ?_ <;> simp [jhat]⟩
  add_mem' {a b} ha hb := ⟨fun x y => by
      change om (a x + b x) y + om x (a y + b y) = 0
      have h1 := ha.skew x y
      have h2 := hb.skew x y
      rw [om_add_left, om_add_right]
      linear_combination h1 + h2,
    fun x => by
      change a (jhat x) + b (jhat x) = jhat (a x + b x)
      rw [jhat_add]
      exact congrArg₂ _ (ha.comm x) (hb.comm x)⟩
  smul_mem' c a ha := ⟨fun x y => by
      change om ((c : ℂ) • a x) y + om x ((c : ℂ) • a y) = 0
      have h1 := ha.skew x y
      rw [om_smul_left, om_smul_right]
      linear_combination (c : ℂ) * h1,
    fun x => by
      change (c : ℂ) • a (jhat x) = jhat ((c : ℂ) • a x)
      rw [jhat_smul, show star (c : ℂ) = c from Complex.conj_ofReal c]
      exact congrArg _ (ha.comm x)⟩
  lie_mem' {a b} ha hb := ⟨fun x y => by
      change om (a (b x) - b (a x)) y + om x (a (b y) - b (a y)) = 0
      have h1 := ha.skew (b x) y
      have h2 := ha.skew x (b y)
      have h3 := hb.skew (a x) y
      have h4 := hb.skew x (a y)
      rw [sub_eq_add_neg, sub_eq_add_neg, ← neg_one_smul ℂ (b (a x)), ← neg_one_smul ℂ (b (a y)),
        om_add_left, om_add_right, om_smul_left, om_smul_right]
      linear_combination h1 + h2 - h3 - h4,
    fun x => by
      change a (b (jhat x)) - b (a (jhat x)) = jhat (a (b x) - b (a x))
      have h1 (x : C4) : a (jhat x) = jhat (a x) := ha.comm x
      have h2 (x : C4) : b (jhat x) = jhat (b x) := hb.comm x
      rw [h1, h2, h1, h2, sub_eq_add_neg, sub_eq_add_neg, jhat_add]
      congr 1
      refine funext4 ?_ ?_ ?_ ?_ <;> simp [jhat]⟩

instance : FiniteDimensional ℝ lieSp2 :=
  FiniteDimensional.finiteDimensional_submodule lieSp2.toSubmodule

/-- The alternating form as a continuous bilinear map. -/
noncomputable def omL : C4 →L[ℝ] C4 →L[ℝ] ℂ := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ LinearMap.mk₂ ℝ om om_add_left
    (fun c x y => om_smul_left (c : ℂ) x y) om_add_right (fun c x y => om_smul_right (c : ℂ) x y))

/-- **The exponentials of the Lie algebra lie in the group.** -/
theorem exists_exp {a : End4} (ha : a ∈ lieSp2) : ∃ g, rep4 g = exp a := by
  -- the form
  have h1 (x y : C4) : om (exp a x) (exp a y) = om x y := by
    let ev (x : C4) : End4 →L[ℝ] C4 := (ContinuousLinearMap.apply ℂ C4 x).restrictScalars ℝ
    have hF (A : End4) : HasFDerivAt (fun A : End4 => omL (A x) (A y))
        (omL.precompR End4 (ev x A) (ev y) + omL.precompL End4 (ev x) (ev y A)) A :=
      omL.hasFDerivAt_of_bilinear (ev x).hasFDerivAt (ev y).hasFDerivAt
    exact MathlibExt.exp_invariant hF fun A => by
      have := ha.skew (A x) (A y)
      rw [add_comm] at this
      exact this
  -- the quaternionic structure
  have h2 (x : C4) : exp a (jhat x) = jhat (exp a x) := by
    let S : Subalgebra ℝ End4 :=
      { carrier := {A | ∀ x, A (jhat x) = jhat (A x)}
        mul_mem' := fun {A B} hA hB x => by
          change A (B (jhat x)) = jhat (A (B x))
          rw [hB, hA]
        add_mem' := fun {A B} hA hB x => by
          change A (jhat x) + B (jhat x) = jhat (A x + B x)
          rw [hA, hB, jhat_add]
        algebraMap_mem' := fun c x => by
          change (c : ℂ) • jhat x = jhat ((c : ℂ) • x)
          rw [jhat_smul, show star (c : ℂ) = c from Complex.conj_ofReal c] }
    exact MathlibExt.exp_mem_subalgebra S (a := a) ha.comm x
  obtain ⟨g, hg⟩ := exists_lin4 (B := ((exp a : End4) : C4 →ₗ[ℂ] C4)) h1 h2
  exact ⟨g, ContinuousLinearMap.ext fun x => DFunLike.congr_fun hg x⟩

end QOU.Eightfold.ButruilleNK.Twistor
