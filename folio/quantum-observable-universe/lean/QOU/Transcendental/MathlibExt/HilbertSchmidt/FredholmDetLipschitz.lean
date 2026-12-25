/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.FredholmCompression
import QOU.Transcendental.MathlibExt.HilbertSchmidt.DetLipschitz

/-!
# The Fredholm determinant is Lipschitz

For a Hilbert basis `b` and bounded operators `X`, `Y` with `∑ⱼ ‖X bⱼ‖`, `∑ⱼ ‖Y bⱼ‖` finite,

`‖det (1 + X) - det (1 + Y)‖ ≤ (∑ⱼ ‖(X - Y) bⱼ‖) · exp (∑ⱼ ‖X bⱼ‖ + ∑ⱼ ‖Y bⱼ‖)`
(`norm_fredholmDet_sub_le`), for the Fredholm series `fredholmDet b`.

Each finite section is the determinant of a compression (`sum_powerset_fredholmMinor_eq_det`),
whose `k`-th column has norm at most `‖Z bₖ‖` by Bessel's inequality; compression is additive in
the operator. The finite-dimensional Lipschitz bound `norm_det_one_add_sub_le` then gives the
estimate for every section with the same right side, and it passes to the limit. With `Y = 0` it
is the estimate `|det (1 + X) - 1| ≤ ν e^ν`, `ν = ∑ⱼ ‖X bⱼ‖`, used for remainders such as
`Q_R - 1` in rate-of-convergence results for Fredholm determinants.

Archimedean step: T3 norm_fredholmDet_sub_le

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace
open Filter Topology

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι]

theorem norm_fredholmDet_sub_le (b : HilbertBasis ι 𝕜 E) (X Y : E →L[𝕜] E)
    (hX : Summable fun j => ‖X (b j)‖) (hY : Summable fun j => ‖Y (b j)‖) :
    ‖fredholmDet b X - fredholmDet b Y‖ ≤
      (∑' j, ‖(X - Y) (b j)‖) * Real.exp (∑' j, ‖X (b j)‖ + ∑' j, ‖Y (b j)‖) := by
  have hXY : Summable fun j => ‖(X - Y) (b j)‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
      (fun j => by rw [ContinuousLinearMap.sub_apply]; exact norm_sub_le _ _) (hX.add hY)
  set d : (E →L[𝕜] E) → Finset ι → 𝕜 := fun Z F => ∑ S ∈ F.powerset, fredholmMinor b Z S
  have hlim : ∀ Z : E →L[𝕜] E, Summable (fun j => ‖Z (b j)‖) →
      Tendsto (d Z) atTop (𝓝 (fredholmDet b Z)) := fun Z hZ =>
    ((summable_norm_fredholmMinor b Z hZ).1.of_norm).hasSum.comp
      Filter.tendsto_finset_powerset_atTop_atTop
  -- the columns of a compression are coordinate vectors, of norm at most `‖Z bₖ‖`
  have hcolumn : ∀ (F : Finset ι) (Z : E →L[𝕜] E) (k : F),
      ‖fredholmCompression b Z F (EuclideanSpace.basisFun F 𝕜 k)‖ ≤ ‖Z (b k)‖ := by
    intro F Z k
    have hc : fredholmCompression b Z F (EuclideanSpace.basisFun F 𝕜 k) =
        WithLp.toLp 2 fun i : F => ⟪b i, Z (b k)⟫_𝕜 := by
      show (EuclideanSpace.basisFun F 𝕜).toBasis.constr 𝕜 _ (EuclideanSpace.basisFun F 𝕜 k) = _
      rw [← OrthonormalBasis.coe_toBasis, Module.Basis.constr_basis]
    rw [hc, EuclideanSpace.norm_eq]
    have hB' := b.orthonormal.sum_inner_products_le (x := Z (b k)) (s := F)
    have he : ∑ i : F, ‖(WithLp.toLp 2 fun i : F => ⟪b i, Z (b k)⟫_𝕜 :
        EuclideanSpace 𝕜 F) i‖ ^ 2 = ∑ i ∈ F, ‖⟪b i, Z (b k)⟫_𝕜‖ ^ 2 :=
      Finset.sum_coe_sort F (fun i => ‖⟪b i, Z (b k)⟫_𝕜‖ ^ 2)
    rw [he]
    calc √(∑ i ∈ F, ‖⟪b i, Z (b k)⟫_𝕜‖ ^ 2) ≤ √(‖Z (b k)‖ ^ 2) := Real.sqrt_le_sqrt hB'
      _ = ‖Z (b k)‖ := Real.sqrt_sq (norm_nonneg _)
  have hsub : ∀ F : Finset ι,
      fredholmCompression b X F - fredholmCompression b Y F = fredholmCompression b (X - Y) F :=
    fun F => (EuclideanSpace.basisFun F 𝕜).toBasis.ext fun k => by
      simp only [LinearMap.sub_apply, fredholmCompression, Module.Basis.constr_basis,
        ContinuousLinearMap.sub_apply, inner_sub_right]
      rfl
  -- the bound for every finite section
  have hsec : ∀ F : Finset ι, ‖d X F - d Y F‖ ≤
      (∑' j, ‖(X - Y) (b j)‖) * Real.exp (∑' j, ‖X (b j)‖ + ∑' j, ‖Y (b j)‖) := by
    intro F
    set e := EuclideanSpace.basisFun F 𝕜
    rw [show d X F = _ from sum_powerset_fredholmMinor_eq_det b X F,
      show d Y F = _ from sum_powerset_fredholmMinor_eq_det b Y F]
    refine (norm_det_one_add_sub_le e _ _).trans (mul_le_mul ?_ ?_ (Real.exp_pos _).le
      (tsum_nonneg fun _ => norm_nonneg _))
    · calc ∑ k : F, ‖fredholmCompression b X F (e k) - fredholmCompression b Y F (e k)‖
          ≤ ∑ k : F, ‖(X - Y) (b k)‖ := Finset.sum_le_sum fun k _ => by
            rw [← LinearMap.sub_apply, hsub]; exact hcolumn F _ k
        _ = ∑ k ∈ F, ‖(X - Y) (b k)‖ := Finset.sum_coe_sort F (fun k => ‖(X - Y) (b k)‖)
        _ ≤ _ := hXY.sum_le_tsum F fun _ _ => norm_nonneg _
    · refine Real.exp_le_exp.mpr ?_
      calc ∑ k : F, (‖fredholmCompression b X F (e k)‖ + ‖fredholmCompression b Y F (e k)‖)
          ≤ ∑ k : F, (‖X (b k)‖ + ‖Y (b k)‖) :=
            Finset.sum_le_sum fun k _ => add_le_add (hcolumn F X k) (hcolumn F Y k)
        _ = ∑ k ∈ F, (‖X (b k)‖ + ‖Y (b k)‖) :=
            Finset.sum_coe_sort F (fun k => ‖X (b k)‖ + ‖Y (b k)‖)
        _ = ∑ k ∈ F, ‖X (b k)‖ + ∑ k ∈ F, ‖Y (b k)‖ := Finset.sum_add_distrib
        _ ≤ _ := add_le_add (hX.sum_le_tsum F fun _ _ => norm_nonneg _)
            (hY.sum_le_tsum F fun _ _ => norm_nonneg _)
  exact le_of_tendsto ((hlim X hX).sub (hlim Y hY)).norm (Eventually.of_forall hsec)

end MathlibExt
