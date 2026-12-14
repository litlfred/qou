import QOU.Transcendental.MassTheory.KohnoAssembly.JimboRepEqJimbo
import QOU.MassTheory.KohnoComparison
import QOU.Core.KohnoAssembly
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma
import HeckeTemperleyLieb.BraidHeckeFactor
import BraidKnotOctonion.JMProjectorContinuity
import BraidKnotOctonion.TensorEmbedding
import BraidKnotOctonion.JimboActionKernel
import Mathlib.Analysis.Matrix
import Mathlib.Analysis.NormedSpace.Connected
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `KohnoAssembly`, step 4 of 43: `conj_of_isPreconnected_hecke`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 conj_of_isPreconnected_hecke
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set
section Interface
open QOU.Mathlib (StandardYoungTableau)
open Hecke
variable {X : Type*} [TopologicalSpace X] {S : Set X} {q : X → ℂ} {n : ℕ}
  {m : Type*} [Fintype m] [DecidableEq m]

theorem conj_of_isPreconnected_hecke (hS : IsPreconnected S)
    (hq : ContinuousOn q S) (hq0 : ∀ x ∈ S, q x ≠ 0)
    (hsep : ∀ x ∈ S, Set.InjOn (qInt2 (q x)) {d | d ∈ contentRange n})
    (hdense : S ⊆ closure (S ∩ {x | GenericParameter.NotRootOfUnity (q x)}))
    (ρ ρ' : ∀ x : X, Hecke ℂ (q x) (q x)⁻¹ n →ₐ[ℂ] Matrix m m ℂ)
    (hρ : ∀ i, ContinuousOn (fun x => ρ x (σ ℂ (q x) (q x)⁻¹ n i)) S)
    (hρ' : ∀ i, ContinuousOn (fun x => ρ' x (σ ℂ (q x) (q x)⁻¹ n i)) S)
    (o : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (QOU.Mathlib.partitionShape lam))
    {x₀ : X} (hx₀ : x₀ ∈ S) (U₀ : (Matrix m m ℂ)ˣ)
    (hU₀ : ∀ i, (U₀ : Matrix m m ℂ) * ρ x₀ (σ ℂ (q x₀) (q x₀)⁻¹ n i)
      = ρ' x₀ (σ ℂ (q x₀) (q x₀)⁻¹ n i) * U₀)
    {x : X} (hx : x ∈ S) (hgen : GenericParameter.NotRootOfUnity (q x)) :
    ∃ U : (Matrix m m ℂ)ˣ, ∀ h, (U : Matrix m m ℂ) * ρ x h = ρ' x h * U := by
  set W := heckeWedderburn (q x) (hq0 x hx) hgen n
  have hrank : ∀ lam, ((ρ x).comp W.symm.toAlgHom
      (KohnoComparison.unit lam (o lam) (o lam))).rank
      = ((ρ' x).comp W.symm.toAlgHom (KohnoComparison.unit lam (o lam) (o lam))).rank := by
    intro lam
    show (ρ x (W.symm (Pi.single lam (Matrix.single (o lam) (o lam) 1)))).rank
      = (ρ' x (W.symm (Pi.single lam (Matrix.single (o lam) (o lam) 1)))).rank
    rw [projFamily_eq_wedderburn ρ (o lam) x (hq0 x hx) hgen,
      projFamily_eq_wedderburn ρ' (o lam) x (hq0 x hx) hgen,
      IdempotentTraceRigidity.rank_const_of_isPreconnected hS
        (continuousOn_projFamily ρ hq hq0 hsep hρ (o lam))
        (isIdempotentElem_projFamily ρ hq hq0 hsep hρ hdense (o lam)) hx hx₀,
      IdempotentTraceRigidity.rank_const_of_isPreconnected hS
        (continuousOn_projFamily ρ' hq hq0 hsep hρ' (o lam))
        (isIdempotentElem_projFamily ρ' hq hq0 hsep hρ' hdense (o lam)) hx hx₀]
    exact rank_eq_of_intertwine U₀ (projFamily_conj ρ U₀ hU₀ (o lam))
  obtain ⟨U, hU⟩ := KohnoComparison.exists_conj_of_rank_eq o ((ρ x).comp W.symm.toAlgHom)
    ((ρ' x).comp W.symm.toAlgHom) hrank
  refine ⟨U, fun h => ?_⟩
  have := hU (W h)
  simpa using this

end Interface


/-! ## The assembly on the real segment

Couplings `κ(t) = t / (2πi)`, `t ∈ [0, L]`, so `2πiκ = t` and `q = e^{t}` is real in `[1, e^L]`.
The framework's real pin `q₀` corresponds to `L = ln q₀`. -/

section Assembly


attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra


/-- The KZ coupling along the segment: `κ(t) = t / (2πi)`, purely imaginary. -/
noncomputable def kappa (t : ℝ) : ℂ := (t : ℂ) / (2 * (Real.pi * I))

end Assembly

end QOU.Mass.KohnoAssembly
