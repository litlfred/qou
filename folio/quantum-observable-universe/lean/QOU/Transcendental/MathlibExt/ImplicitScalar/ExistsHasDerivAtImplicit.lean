import QOU.Transcendental.MathlibExt.ImplicitScalar.StraightenApply
import QOU.Transcendental.MathlibExt.ImplicitScalar.StraightenEquivApply
import QOU.Transcendental.MathlibExt.ImplicitScalar.StraightenEquivSymmApply
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# `ImplicitScalar`, step 5 of 7: `exists_hasDerivAt_implicit`

Split from `QOU.Transcendental.MathlibExt.ImplicitScalar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_hasDerivAt_implicit
-/

namespace MathlibExt
open Filter Topology
variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-! ### The theorem -/

/-- **Scalar implicit function theorem.**

If `f : 𝕜 × 𝕜 → 𝕜` is strictly differentiable at `(x₀, y₀)`, vanishes there, and
its `y`-partial `B := f' (0,1)` is nonzero, then there is a function `g` with
`g x₀ = y₀`, solving `f (x, g x) = 0` near `x₀`, and

    g' x₀ = −A / B,     A := f' (1,0).

Proved by straightening the graph with `(x,y) ↦ (x, f (x,y))` and applying
Mathlib's inverse function theorem, rather than through `ImplicitFunctionData`. -/
theorem exists_hasDerivAt_implicit [CompleteSpace 𝕜]
    {f : 𝕜 × 𝕜 → 𝕜} {f' : (𝕜 × 𝕜) →L[𝕜] 𝕜} {x₀ y₀ : 𝕜}
    (hf : HasStrictFDerivAt f f' (x₀, y₀)) (h0 : f (x₀, y₀) = 0)
    (hB : f' (0, 1) ≠ 0) :
    ∃ g : 𝕜 → 𝕜, g x₀ = y₀ ∧ (∀ᶠ x in 𝓝 x₀, f (x, g x) = 0) ∧
      HasDerivAt g (-(f' (1, 0)) / f' (0, 1)) x₀ := by
  set A := f' (1, 0) with hA
  set B := f' (0, 1) with hBdef
  -- `f'` acts as `v ↦ A·v.1 + B·v.2`
  have hf'apply : ∀ v : 𝕜 × 𝕜, f' v = A * v.1 + B * v.2 := by
    intro v
    have hv : v = v.1 • ((1 : 𝕜), (0 : 𝕜)) + v.2 • ((0 : 𝕜), (1 : 𝕜)) := by
      ext <;> simp
    rw [hv, map_add, f'.map_smul, f'.map_smul, ← hA, ← hBdef]
    simp [smul_eq_mul]
    ring
  -- the straightened map and its strict derivative
  set Φ : 𝕜 × 𝕜 → 𝕜 × 𝕜 := fun q => (q.1, f q) with hΦ
  have hderiv : HasStrictFDerivAt Φ ((straightenEquiv A hB : (𝕜 × 𝕜) →L[𝕜] (𝕜 × 𝕜)))
      (x₀, y₀) := by
    have h1 : HasStrictFDerivAt (fun q : 𝕜 × 𝕜 => q.1)
        (ContinuousLinearMap.fst 𝕜 𝕜 𝕜) (x₀, y₀) := hasStrictFDerivAt_fst
    have h2 := h1.prodMk hf
    convert h2 using 1
    refine ContinuousLinearMap.ext fun v => ?_
    simp [straightenEquiv, straighten, hf'apply v]
  set Ψ := hderiv.localInverse Φ _ (x₀, y₀) with hΨ
  have hΦp : Φ (x₀, y₀) = (x₀, 0) := by simp [hΦ, h0]
  refine ⟨fun x => (Ψ (x, 0)).2, ?_, ?_, ?_⟩
  · -- `g x₀ = y₀`
    have := hderiv.localInverse_apply_image
    rw [hΦp] at this
    simp [hΨ, this]
  · -- `f (x, g x) = 0` near `x₀`
    have hri := hderiv.eventually_right_inverse
    rw [hΦp] at hri
    have hmap : Tendsto (fun x : 𝕜 => (x, (0 : 𝕜))) (𝓝 x₀) (𝓝 (x₀, 0)) :=
      (Continuous.prodMk continuous_id continuous_const).tendsto x₀
    filter_upwards [hmap.eventually hri] with x hx
    have h1 : (Ψ (x, 0)).1 = x := congrArg Prod.fst hx
    have h2 : f (Ψ (x, 0)) = 0 := congrArg Prod.snd hx
    have h3 : (x, (Ψ (x, 0)).2) = Ψ (x, 0) := Prod.ext h1.symm rfl
    rw [h3]; exact h2
  · -- the derivative
    have hinv : HasStrictFDerivAt Ψ
        ((straightenEquiv A hB).symm : (𝕜 × 𝕜) →L[𝕜] (𝕜 × 𝕜)) (Φ (x₀, y₀)) :=
      hderiv.to_localInverse
    rw [hΦp] at hinv
    have hincl : HasDerivAt (fun x : 𝕜 => (x, (0 : 𝕜))) ((1 : 𝕜), (0 : 𝕜)) x₀ := by
      simpa using (hasDerivAt_id x₀).prodMk (hasDerivAt_const x₀ (0 : 𝕜))
    have hcomp := hinv.hasFDerivAt.comp_hasDerivAt x₀ hincl
    have hsnd : HasDerivAt (fun x : 𝕜 => (Ψ (x, 0)).2)
        (((straightenEquiv A hB).symm ((1 : 𝕜), (0 : 𝕜))).2) x₀ := by
      simpa [Function.comp_def] using (ContinuousLinearMap.snd 𝕜 𝕜 𝕜).hasFDerivAt.comp_hasDerivAt x₀ hcomp
    rw [straightenEquiv_symm_apply] at hsnd
    convert hsnd using 1
    field_simp
    ring
end MathlibExt
