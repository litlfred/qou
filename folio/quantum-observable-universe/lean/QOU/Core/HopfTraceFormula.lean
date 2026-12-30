import MathlibContrib.QuantumAlgebra.HopfAlgebras.HopfTraceFormula
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# `QOU.Core.HopfTraceFormula` (import shim)

This module moved to `MathlibContrib.QuantumAlgebra.HopfAlgebras.HopfTraceFormula` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.Core.HopfTraceFormula` lines keep working.
-/

namespace QOU.Core.TraceQuotient
open LinearMap Submodule
variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V] [Module.Free K V] [Module.Finite K V]
end QOU.Core.TraceQuotient
namespace QOU.Core.HopfTrace
open LinearMap Submodule QOU.Core.TraceQuotient
variable {K C₀ C₁ C₂ : Type*} [CommRing K]
  [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁] [Module K C₁]
  [AddCommGroup C₂] [Module K C₂]
namespace ChainEnd
variable (c : ChainEnd K C₀ C₁ C₂)
end ChainEnd
/-- **`lem:hopf-trace-formula`, every item.** Over a field, for finite-dimensional
`C₂ → C₁ → C₀` with `d₁ d₂ = 0` and a chain map `(f₀, f₁, f₂)`, the alternating sum of the traces on
the chain spaces equals the alternating sum of the traces of the induced maps on `H₀`, `H₁`, `H₂`.
For a finite set `X` of cells, the linear map of `K^X` that sends the basis vector of the cell `x` to
the basis vector of the cell `σ x` has trace the number of fixed cells (over any commutative ring). -/
theorem hopf_trace_every_item {K : Type*} [CommRing K] :
    (IsField K → ∀ {C₀ C₁ C₂ : Type*} [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁]
      [Module K C₁] [AddCommGroup C₂] [Module K C₂] [Module.Finite K C₀] [Module.Finite K C₁]
      [Module.Finite K C₂] (c : ChainEnd K C₀ C₁ C₂),
      trace K C₀ c.f₀ - trace K C₁ c.f₁ + trace K C₂ c.f₂ =
        trace K _ c.h₀ - trace K _ c.h₁ + trace K _ c.h₂) ∧
    ∀ {X : Type*} [Fintype X] [DecidableEq X] (σ : Equiv.Perm X) (f : (X → K) →ₗ[K] (X → K)),
      (∀ x, f (Pi.single x 1) = Pi.single (σ x) 1) →
      trace K (X → K) f = ((Finset.univ.filter (fun x => σ x = x)).card : K) := by
  constructor
  · intro hK C₀ C₁ C₂ _ _ _ _ _ _ _ _ _ c
    letI := hK.toField
    haveI : ∀ (M : Type _) [AddCommGroup M] [Module K M], Module.Free K M := fun M _ _ =>
      Module.Free.of_divisionRing K M
    exact c.hopf_trace
  · intro X _ _ σ f hf
    rw [← trace_funLeft_perm σ]
    congr 1
    refine LinearMap.pi_ext' fun x => LinearMap.ext_ring ?_
    refine (hf x).trans ?_
    funext y
    simp only [LinearMap.comp_apply, LinearMap.single_apply, LinearMap.funLeft_apply,
      Pi.single_apply, Equiv.symm_apply_eq]

end QOU.Core.HopfTrace
namespace QOU.Core.RankOneTrace
open LinearMap
section Absorb
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
end Absorb
variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
section RankOne
variable [Module.Free R M] [Module.Finite R M]
end RankOne
section Connected
end Connected
end QOU.Core.RankOneTrace

