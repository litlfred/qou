import QOU.Transcendental.MassTheory.KohnoAssembly.ContinuousQC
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
# `KohnoAssembly`, step 36 of 43: `countable_rootOfUnity_couplings`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 countable_rootOfUnity_couplings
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

/-- **The root-of-unity couplings are countable**: `q(κ)^k = 1` with `k > 0` forces `κ ∈ ℚ`. -/
theorem countable_rootOfUnity_couplings :
    {κ : ℂ | ¬ GenericParameter.NotRootOfUnity (qC κ)}.Countable := by
  refine (Set.countable_range (fun p : ℤ × ℕ => (p.1 : ℂ) / (p.2 : ℂ))).mono ?_
  intro κ hκ
  simp only [GenericParameter.NotRootOfUnity, Set.mem_setOf_eq, not_forall, not_not] at hκ
  obtain ⟨k, hk, hpow⟩ := hκ
  rw [qC, ← Complex.exp_nat_mul, Complex.exp_eq_one_iff] at hpow
  obtain ⟨n, hn⟩ := hpow
  refine ⟨(n, k), ?_⟩
  have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hk' : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  show (n : ℂ) / (k : ℂ) = κ
  rw [div_eq_iff hk']
  have h2 : (2 * (Real.pi : ℂ) * I) ≠ 0 := by simp [hπ, Complex.I_ne_zero]
  apply mul_right_cancel₀ h2
  linear_combination -hn

end Assembly

end QOU.Mass.KohnoAssembly
