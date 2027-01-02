import QOU.Core.LieDerivativeFunctionLinear
import Mathlib.Analysis.Calculus.VectorField
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Normed.Module.Alternating.Curry
import Mathlib.Analysis.Normed.Module.Alternating.Uncurry.Fin
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `SmoothVectorFields`, step 1 of 14: definitions

Split from `QOU.Transcendental.Calculus.SmoothVectorFields`: definitions the later steps use, with no archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]

variable (𝕜 E) in
/-- Smooth scalar functions on `E`. -/
def smoothAlg : Subalgebra 𝕜 (E → 𝕜) where
  carrier := {f | ContDiff 𝕜 ∞ f}
  mul_mem' {f g} hf hg := by simp only [Set.mem_setOf_eq] at *; exact hf.mul hg
  add_mem' {f g} hf hg := by simp only [Set.mem_setOf_eq] at *; exact hf.add hg
  algebraMap_mem' r := by simp only [Set.mem_setOf_eq]; exact contDiff_const

variable (𝕜 E) in
/-- The algebra of smooth functions. -/
def SFun : Type _ := smoothAlg 𝕜 E

instance : CommRing (SFun 𝕜 E) := inferInstanceAs (CommRing (smoothAlg 𝕜 E))
instance : Algebra 𝕜 (SFun 𝕜 E) := inferInstanceAs (Algebra 𝕜 (smoothAlg 𝕜 E))
instance : CoeFun (SFun 𝕜 E) (fun _ => E → 𝕜) := ⟨fun f => (f : smoothAlg 𝕜 E).1⟩

variable (𝕜 E) in
/-- Smooth vector fields on `E`, as a submodule. -/
def svfSub : Submodule 𝕜 (E → E) where
  carrier := {X | ContDiff 𝕜 ∞ X}
  add_mem' {f g} hf hg := by simp only [Set.mem_setOf_eq] at *; exact hf.add hg
  zero_mem' := by simp only [Set.mem_setOf_eq]; exact contDiff_const
  smul_mem' c f hf := by simp only [Set.mem_setOf_eq] at *; exact hf.const_smul c

variable (𝕜 E) in
/-- Smooth vector fields. -/
def SVF : Type _ := svfSub 𝕜 E

instance : AddCommGroup (SVF 𝕜 E) := inferInstanceAs (AddCommGroup (svfSub 𝕜 E))

instance : CoeFun (SVF 𝕜 E) (fun _ => E → E) := ⟨fun X => (X : svfSub 𝕜 E).1⟩
end QOU.Transcendental.SmoothVectorFields
end
