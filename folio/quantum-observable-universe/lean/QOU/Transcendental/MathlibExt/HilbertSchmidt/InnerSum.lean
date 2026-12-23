/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# The Hilbert–Schmidt inner product, read in a second basis

For Hilbert bases `b` of `E` and `c` of `F` and bounded operators `S T : E →L[𝕜] F` whose
Hilbert–Schmidt sums `∑ᵢ ‖S bᵢ‖²`, `∑ᵢ ‖T bᵢ‖²` are finite,

`∑ᵢ ⟪S bᵢ, T bᵢ⟫ = ∑ⱼ ⟪T† cⱼ, S† cⱼ⟫` (`tsum_inner_apply_eq_adjoint`).

Each `⟪S bᵢ, T bᵢ⟫` is expanded by Parseval in `c`. The double series
`∑ᵢⱼ ⟪S bᵢ, cⱼ⟫⟪cⱼ, T bᵢ⟫` converges absolutely, since `|xy| ≤ |x|² + |y|²` and both Hilbert–Schmidt
sums are finite, so its order of summation may be exchanged; summing over `i` first is Parseval in
`b` for the pair `T† cⱼ, S† cⱼ`. This is the step that makes the trace of a product of two
Hilbert–Schmidt operators independent of the basis.

Archimedean step: T3 tsum_inner_apply_eq_adjoint

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal NNReal InnerProductSpace

namespace MathlibExt

variable {𝕜 E F ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace E] [CompleteSpace F]

theorem tsum_inner_apply_eq_adjoint (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis κ 𝕜 F)
    (S T : E →L[𝕜] F) (hS : ∑' i, ‖S (b i)‖ₑ ^ 2 ≠ ∞) (hT : ∑' i, ‖T (b i)‖ₑ ^ 2 ≠ ∞) :
    ∑' i, ⟪S (b i), T (b i)⟫_𝕜 =
      ∑' j, ⟪ContinuousLinearMap.adjoint T (c j), ContinuousLinearMap.adjoint S (c j)⟫_𝕜 := by
  -- Parseval, in `ℝ≥0∞`
  have hPF : ∀ (x : F), ‖x‖ₑ ^ 2 = ∑' j, ‖⟪c j, x⟫_𝕜‖ₑ ^ 2 := by
    intro x
    have h := c.hasSum_inner_mul_inner x x
    have h2 : HasSum (fun i => ‖⟪c i, x⟫_𝕜‖ ^ 2) (‖x‖ ^ 2) := by
      have := (RCLike.reCLM (K := 𝕜)).hasSum h
      simp only [RCLike.reCLM_apply, inner_self_eq_norm_sq] at this
      refine this.congr_fun fun i => ?_
      rw [← inner_conj_symm, RCLike.norm_conj, RCLike.mul_conj]
      norm_cast
    have h3 := ENNReal.ofReal_tsum_of_nonneg (fun i => sq_nonneg ‖⟪c i, x⟫_𝕜‖) h2.summable
    rw [h2.tsum_eq] at h3
    simp only [← ofReal_norm, ENNReal.ofReal_pow (norm_nonneg _)] at h3 ⊢
    exact h3
  set f : ι → κ → 𝕜 := fun i j => ⟪S (b i), c j⟫_𝕜 * ⟪c j, T (b i)⟫_𝕜
  -- the double series converges absolutely
  set g : ι × κ → ℝ≥0 := fun p => ‖⟪c p.2, S (b p.1)⟫_𝕜‖₊ ^ 2 + ‖⟪c p.2, T (b p.1)⟫_𝕜‖₊ ^ 2
  have hg : Summable g := by
    rw [← ENNReal.tsum_coe_ne_top_iff_summable]
    have e : ∑' p : ι × κ, (g p : ℝ≥0∞) = ∑' i, ∑' j,
        (‖⟪c j, S (b i)⟫_𝕜‖ₑ ^ 2 + ‖⟪c j, T (b i)⟫_𝕜‖ₑ ^ 2) :=
      ENNReal.tsum_prod (f := fun i j => ‖⟪c j, S (b i)⟫_𝕜‖ₑ ^ 2 + ‖⟪c j, T (b i)⟫_𝕜‖ₑ ^ 2)
    rw [e]
    simp only [ENNReal.tsum_add, ← hPF]
    exact ENNReal.add_ne_top.mpr ⟨hS, hT⟩
  have hf : Summable (Function.uncurry f) := by
    refine Summable.of_norm_bounded (NNReal.summable_coe.mpr hg) fun p => ?_
    simp only [Function.uncurry, f, g, NNReal.coe_add, NNReal.coe_pow, coe_nnnorm, norm_mul]
    rw [← norm_inner_symm (S (b p.1))]
    nlinarith [sq_nonneg (‖⟪c p.2, S (b p.1)⟫_𝕜‖ - ‖⟪c p.2, T (b p.1)⟫_𝕜‖),
      norm_nonneg ⟪c p.2, S (b p.1)⟫_𝕜, norm_nonneg ⟪c p.2, T (b p.1)⟫_𝕜]
  calc ∑' i, ⟪S (b i), T (b i)⟫_𝕜 = ∑' i, ∑' j, f i j :=
        tsum_congr fun i => (c.tsum_inner_mul_inner _ _).symm
    _ = ∑' j, ∑' i, f i j := hf.tsum_comm.symm
    _ = ∑' j, ⟪ContinuousLinearMap.adjoint T (c j), ContinuousLinearMap.adjoint S (c j)⟫_𝕜 := by
        refine tsum_congr fun j => ?_
        rw [← b.tsum_inner_mul_inner]
        refine tsum_congr fun i => ?_
        simp only [f, ContinuousLinearMap.adjoint_inner_left,
          ContinuousLinearMap.adjoint_inner_right]
        ring

end MathlibExt
