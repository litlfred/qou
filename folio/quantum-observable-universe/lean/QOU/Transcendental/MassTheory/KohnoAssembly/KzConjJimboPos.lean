import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboReal
import QOU.MassTheory.KohnoComparison
import QOU.Core.KohnoAssembly
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma
import HeckeTemperleyLieb.BraidHeckeFactor
import BraidKnotOctonion.JMProjectorContinuity
import BraidKnotOctonion.TensorEmbedding
import BraidKnotOctonion.JimboActionKernel
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `KohnoAssembly`, step 32 of 43: `kz_conj_jimbo_pos`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_pos
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set
section Assembly
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
variable {m : ℕ}

/-- **The Kohno comparison at every real `q₀ > 0`.** At the coupling `κ₀ = ln q₀/(2πi)` the
rescaled KZ generators on `V^{⊗(m+1)}` are simultaneously conjugate to Jimbo's `Ř(q₀)`. -/
theorem kz_conj_jimbo_pos (c : ℂ) (q₀ : ℝ) (hq₀ : 0 < q₀) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ j : Fin m,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) *
        (kzScale c (Real.log q₀) • ((kzBraidRep permRep (kappa (Real.log q₀)) c (σ j) :
          (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
          Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) =
        strandBraid (q₀ : ℂ) (q₀ : ℂ)⁻¹ j * U := by
  obtain ⟨U, hU⟩ := kz_conj_jimbo_real (m := m) c (Real.log q₀)
  refine ⟨U, fun j => ?_⟩
  have := hU (Hecke.σ ℂ (qOf (Real.log q₀)) (qOf (Real.log q₀))⁻¹ m j)
  rw [kzHeckeRep_σ, jimboRep_σ, qOf_log hq₀] at this
  exact this

/-! ## Complex couplings: every `κ` with `q = e^{2πiκ}` not a root of unity

Parameter space: the whole `κ`-plane. The set `G` of couplings with `q(κ)` a root of unity is
countable (`κ ∈ ℚ`), so its complement is path-connected (`ℂ` has real rank `2`) and dense.
The rigidity set is `S = {κ | the q²-integers [d]_{q²}, |d| ≤ m, are distinct}`; it contains
`ℂ ∖ G` (`qInt2_injective`) and the base point `κ = 0` (`q = 1`, `qInt2_one_injective`), and it
lies in the closure of `ℂ ∖ G`, hence is preconnected. -/

/-- The Hecke parameter as a function of a complex coupling: `q(κ) = e^{2πiκ}`. -/
noncomputable def qC (κ : ℂ) : ℂ := Complex.exp (2 * κ * (Real.pi * I))

end Assembly

end QOU.Mass.KohnoAssembly
