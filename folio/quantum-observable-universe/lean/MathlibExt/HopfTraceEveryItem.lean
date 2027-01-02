import MathlibContrib.QuantumAlgebra.HopfAlgebras.HopfTraceFormula
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# The Hopf trace formula, every item

`hopf_trace_every_item`: the alternating sum of the traces of a chain map of a complex of length two, and the trace of a permutation.
-/

set_option autoImplicit false

namespace MathlibExt.HopfTrace

open LinearMap Submodule QOU.Core.TraceQuotient QOU.Core.HopfTrace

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

end MathlibExt.HopfTrace
