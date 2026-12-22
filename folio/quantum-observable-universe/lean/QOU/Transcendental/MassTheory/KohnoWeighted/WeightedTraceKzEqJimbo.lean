import QOU.Transcendental.MassTheory.KohnoWeighted.TraceResKzEqJimbo
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# `KohnoWeighted`, step 5 of 7: `weighted_trace_kz_eq_jimbo`

Split from `QOU.Transcendental.MassTheory.KohnoWeighted` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 weighted_trace_kz_eq_jimbo
-/


namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section Main

variable {m : ℕ}


/-- **The weighted-trace identity.** For every complex coupling `κ` with `q = e^{2πiκ}` not a
root of unity, every `h ∈ H_{m+1}(q)` and every operator `D` acting by a scalar `f(k)` on each
weight space, `Tr(D · KZ(h)) = Tr(D · Jimbo(h))`. -/
theorem weighted_trace_kz_eq_jimbo (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (f : ℕ → ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (wdiag f * kzEnd m c κ x) =
      LinearMap.trace ℂ _ (wdiag f * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  rw [trace_diag_mul, trace_diag_mul]
  exact Finset.sum_congr rfl fun k _ => by rw [trace_res_kz_eq_jimbo c κ hκ k x]


end Main
end QOU.Mass.KohnoWeighted
