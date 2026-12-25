/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.HadamardDet
import QOU.Transcendental.MathlibExt.HilbertSchmidt.SummableProdFinset
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# The Fredholm series converges absolutely

Fix a Hilbert basis `b` of `E` and a bounded operator `T`. For a finite set `S` of indices the
*principal minor* `fredholmMinor b T S` is the determinant of the `S × S` array `⟪bᵢ, T bⱼ⟫`,
taken as the determinant of its columns in `EuclideanSpace 𝕜 S`. The *Fredholm series* is
`fredholmDet b T = ∑_S fredholmMinor b T S`, summed over all finite sets `S` (the empty set
contributes `1`); for a finite-dimensional space it is `det (1 + T)`.

If `∑ⱼ ‖T bⱼ‖` is finite, the series converges absolutely and
`∑_S ‖fredholmMinor b T S‖ ≤ exp (∑ⱼ ‖T bⱼ‖)` (`summable_norm_fredholmMinor`).

By Bessel's inequality the column of index `j` has norm at most `‖T bⱼ‖`, so Hadamard's inequality
(`norm_det_le_prod_norm`) bounds the minor by `∏_{j ∈ S} ‖T bⱼ‖`; these products are summable over
finite sets with sum at most the exponential (`summable_prod_finset`). The expansion is over
subsets, with no factorials: Fredholm's `1/n!` sum over ordered tuples counts each subset `n!`
times.

Archimedean step: T3 summable_norm_fredholmMinor

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι]

/-- The principal minor of `T` on the finite index set `S`, in the Hilbert basis `b`. -/
noncomputable def fredholmMinor (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] E) (S : Finset ι) : 𝕜 :=
  (EuclideanSpace.basisFun S 𝕜).toBasis.det fun j : S =>
    WithLp.toLp 2 fun i : S => ⟪b i, T (b j)⟫_𝕜

/-- The Fredholm series `det (1 + T)`: the sum of all principal minors. -/
noncomputable def fredholmDet (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] E) : 𝕜 :=
  ∑' S : Finset ι, fredholmMinor b T S

theorem summable_norm_fredholmMinor (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] E)
    (hT : Summable fun j => ‖T (b j)‖) :
    Summable (fun S : Finset ι => ‖fredholmMinor b T S‖) ∧
      ∑' S : Finset ι, ‖fredholmMinor b T S‖ ≤ Real.exp (∑' j, ‖T (b j)‖) := by
  have hcol : ∀ (S : Finset ι) (j : S),
      ‖(WithLp.toLp 2 fun i : S => ⟪b i, T (b j)⟫_𝕜 : EuclideanSpace 𝕜 S)‖ ≤ ‖T (b j)‖ := by
    intro S j
    rw [EuclideanSpace.norm_eq]
    have hB := b.orthonormal.sum_inner_products_le (x := T (b j)) (s := S)
    have he : ∑ i : S, ‖(WithLp.toLp 2 fun i : S => ⟪b i, T (b j)⟫_𝕜 : EuclideanSpace 𝕜 S) i‖ ^ 2
        = ∑ i ∈ S, ‖⟪b i, T (b j)⟫_𝕜‖ ^ 2 :=
      Finset.sum_coe_sort S (fun i => ‖⟪b i, T (b j)⟫_𝕜‖ ^ 2)
    rw [he]
    calc √(∑ i ∈ S, ‖⟪b i, T (b j)⟫_𝕜‖ ^ 2) ≤ √(‖T (b j)‖ ^ 2) := Real.sqrt_le_sqrt hB
      _ = ‖T (b j)‖ := Real.sqrt_sq (norm_nonneg _)
  have hmin : ∀ S : Finset ι, ‖fredholmMinor b T S‖ ≤ ∏ j ∈ S, ‖T (b j)‖ := by
    intro S
    calc ‖fredholmMinor b T S‖ ≤ ∏ j : S,
          ‖(WithLp.toLp 2 fun i : S => ⟪b i, T (b j)⟫_𝕜 : EuclideanSpace 𝕜 S)‖ :=
          norm_det_le_prod_norm _ _
      _ ≤ ∏ j : S, ‖T (b j)‖ :=
          Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun j _ => hcol S j
      _ = ∏ j ∈ S, ‖T (b j)‖ := Finset.prod_coe_sort S (fun j => ‖T (b j)‖)
  obtain ⟨hs, hle⟩ := summable_prod_finset (fun j => norm_nonneg (T (b j))) hT
  have hsum : Summable (fun S : Finset ι => ‖fredholmMinor b T S‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hmin hs
  exact ⟨hsum, (hsum.tsum_le_tsum hmin hs).trans hle⟩

end MathlibExt
