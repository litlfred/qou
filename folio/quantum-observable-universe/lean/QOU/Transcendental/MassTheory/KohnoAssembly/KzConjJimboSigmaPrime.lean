import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboHecke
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
# `KohnoAssembly`, step 22 of 43: `kz_conj_jimbo_σ'`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_σ'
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

/-- **Generator form, unconditional.** For every `t ≥ 0` one invertible `U` conjugates every
rescaled KZ generator to the Jimbo `Ř`-matrix: `U (e^{2πiκc} θ_κ(σ_j)) = Ř_{j,j+1}(q) U`. -/
theorem kz_conj_jimbo_σ' (c : ℂ) {t : ℝ} (ht : 0 ≤ t) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ j : Fin m,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) *
        (kzScale c t • ((kzBraidRep permRep (kappa t) c (σ j) :
          (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
          Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) =
        strandBraid (qOf t) (qOf t)⁻¹ j * U :=
  kz_conj_jimbo_σ c (fun s _ => kzQuad_holds m c s) ⟨ht, le_rfl⟩

/-! ## Specialisation to a real pin `q₀ ≥ 1`

No numerical value of `q₀` is used: `q₀` is any real `≥ 1`. The coupling is
`κ₀ = ln q₀ / (2πi) = −i ln q₀ / (2π)`, purely imaginary, and along `κ(t)`, `t ∈ [0, ln q₀]`,
the Hecke parameter `q = e^t` runs through the real interval `[1, q₀]`. -/

end Assembly

end QOU.Mass.KohnoAssembly
