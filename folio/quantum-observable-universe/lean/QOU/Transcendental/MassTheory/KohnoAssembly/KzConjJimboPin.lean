import QOU.Transcendental.MassTheory.KohnoAssembly.QOfLog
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
# `KohnoAssembly`, step 27 of 43: `kz_conj_jimbo_pin`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_pin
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

/-- **The Kohno comparison at a real pin `q₀ ≥ 1`.** At the coupling `κ₀ = ln q₀/(2πi)` the
rescaled KZ generators on `V^{⊗(m+1)}` are simultaneously conjugate to Jimbo's `Ř(q₀)`. -/
theorem kz_conj_jimbo_pin (c : ℂ) {q₀ : ℝ} (hq₀ : 1 ≤ q₀) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ j : Fin m,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) *
        (kzScale c (Real.log q₀) • ((kzBraidRep permRep (kappa (Real.log q₀)) c (σ j) :
          (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
          Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) =
        strandBraid (q₀ : ℂ) (q₀ : ℂ)⁻¹ j * U := by
  obtain ⟨U, hU⟩ := kz_conj_jimbo_σ' (m := m) c (Real.log_nonneg hq₀)
  refine ⟨U, fun j => ?_⟩
  rw [hU j, qOf_log (lt_of_lt_of_le one_pos hq₀)]

/-! ## Every real `q > 0`: the full real line of couplings

The argument above works on any closed interval containing the base point `t = 0`. Below it is
run on `[0, t]` for `t > 0` and on `[t, 0]` for `t < 0`, with the unconditional family
`kzHeckeRep`, so the comparison holds at every `q = e^t > 0`. -/

end Assembly

end QOU.Mass.KohnoAssembly
