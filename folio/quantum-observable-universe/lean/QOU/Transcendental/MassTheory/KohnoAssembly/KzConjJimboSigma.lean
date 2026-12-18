import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimbo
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
# `KohnoAssembly`, step 18 of 43: `kz_conj_jimbo_σ`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_σ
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

/-- **Generator form.** Under H1, at every `t ∈ [0, L]` there is one invertible `U` with
`U · (e^{2πiκc} θ_κ(σ_j)) · U⁻¹ = Ř_{j,j+1}(q)` for every generator, `κ = t/(2πi)`, `q = e^t`. -/
theorem kz_conj_jimbo_σ (c : ℂ) {L : ℝ} (H1 : ∀ t ∈ Icc (0 : ℝ) L, KZQuad m c t)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) L) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ j : Fin m,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) * (kzScale c t • ((kzBraidRep permRep (kappa t) c (σ j) :
        (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) =
        strandBraid (qOf t) (qOf t)⁻¹ j * U := by
  obtain ⟨U, hU⟩ := kz_conj_jimbo c H1 ht
  refine ⟨U, fun j => ?_⟩
  have := hU (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ m j)
  rwa [kzHecke_σ c H1 ht, jimboRep_σ] at this

/-! ## Discharging H1: gap 1 is closed

`KZHolonomy.kzBraidRep_sigma_isHeckeQuad` (local monodromy, `LocalMonodromy.lean`)
proves the Hecke quadratic for every generator, every `ρ`, every `κ, c`, on `≥ 2` strands. -/

end Assembly

end QOU.Mass.KohnoAssembly
