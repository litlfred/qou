/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.FredholmCompression
import QOU.Transcendental.MathlibExt.HilbertSchmidt.DetLipschitz

/-!
# The Fredholm determinant is multiplicative

For a Hilbert basis `b` and bounded operators `A`, `B` with `∑ⱼ ‖A bⱼ‖` and `∑ⱼ ‖B bⱼ‖` finite,

`det (1 + (A + B + AB)) = det (1 + A) · det (1 + B)` (`fredholmDet_add_add_comp`),

that is `det ((1 + A)(1 + B)) = det (1 + A) det (1 + B)` for the Fredholm series `fredholmDet b`.

Each side is the limit of its finite sections (`sum_powerset_fredholmMinor_eq_det`), which are
determinants of compressions to `EuclideanSpace 𝕜 F`. Write `C_F Z` for the compression of `Z`;
it is `col ∘ Z ∘ emb`, where `emb` sends `eⱼ` to `bⱼ` and `col` reads the coordinates `⟪bᵢ, ·⟫`,
`i ∈ F`, and `emb ∘ col` is the orthogonal projection `P_F`. Finite-dimensional determinants are
multiplicative, so `det (1 + C_F A) det (1 + C_F B) = det (1 + C_F A + C_F B + C_F A C_F B)`. The
compression of `A + B + AB` differs from that operator only in `C_F (AB) - C_F A C_F B`, whose
column `j` is `col (A (B bⱼ - P_F B bⱼ))`, of norm at most `‖A‖ ‖B bⱼ - P_F B bⱼ‖`. The Lipschitz
bound `norm_det_one_add_sub_le`, with a constant `exp (2 ∑ⱼ gⱼ)` that does not depend on `F`, then
bounds the difference of the two sections by `‖A‖ ∑_{j ∈ F} ‖B bⱼ - P_F B bⱼ‖`. That sum tends to
`0`: on a fixed finite set each term tends to `0` because `P_F x → x`, and the rest is at most
twice a tail of the summable series `∑ⱼ ‖B bⱼ‖`.

Archimedean step: T3 fredholmDet_add_add_comp

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace
open Filter Topology

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι]

set_option maxHeartbeats 800000 in
theorem fredholmDet_add_add_comp (b : HilbertBasis ι 𝕜 E) (A B : E →L[𝕜] E)
    (hA : Summable fun j => ‖A (b j)‖) (hB : Summable fun j => ‖B (b j)‖) :
    fredholmDet b (A + B + A ∘L B) = fredholmDet b A * fredholmDet b B := by
  set C := A + B + A ∘L B
  set g : ι → ℝ := fun k => ‖A (b k)‖ + ‖B (b k)‖ + ‖A‖ * ‖B (b k)‖
  have hg : Summable g := (hA.add hB).add (hB.mul_left _)
  have hg0 : ∀ k, 0 ≤ g k := fun k => by positivity
  have hCb : ∀ k, ‖C (b k)‖ ≤ g k := fun k => by
    simp only [C, ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply, g]
    calc ‖A (b k) + B (b k) + A (B (b k))‖ ≤ ‖A (b k)‖ + ‖B (b k)‖ + ‖A (B (b k))‖ :=
          norm_add₃_le
      _ ≤ _ := by gcongr; exact A.le_opNorm _
  have hC : Summable fun j => ‖C (b j)‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hCb hg
  -- the finite sections and their limits
  set d : (E →L[𝕜] E) → Finset ι → 𝕜 := fun X F => ∑ S ∈ F.powerset, fredholmMinor b X S
  have hlim : ∀ X : E →L[𝕜] E, Summable (fun j => ‖X (b j)‖) →
      Tendsto (d X) atTop (𝓝 (fredholmDet b X)) := fun X hX =>
    ((summable_norm_fredholmMinor b X hX).1.of_norm).hasSum.comp
      Filter.tendsto_finset_powerset_atTop_atTop
  -- the projection onto the span of a finite set of basis vectors
  set P : Finset ι → E → E := fun F x => ∑ j ∈ F, ⟪b j, x⟫_𝕜 • b j
  have hP : ∀ F x, ‖P F x‖ ≤ ‖x‖ := by
    intro F x
    have h1 : ‖P F x‖ ^ 2 = ∑ j ∈ F, ‖⟪b j, x⟫_𝕜‖ ^ 2 := by
      rw [@norm_sq_eq_re_inner 𝕜]
      simp only [P]
      rw [b.orthonormal.inner_sum, map_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [RCLike.conj_mul, ← RCLike.ofReal_pow, RCLike.ofReal_re]
    have h2 := b.orthonormal.sum_inner_products_le (x := x) (s := F)
    rw [← h1] at h2
    exact (pow_le_pow_iff_left₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp h2
  have hPlim : ∀ x, Tendsto (fun F => P F x) atTop (𝓝 x) := fun x => by
    have := b.hasSum_repr x
    simp only [HilbertBasis.repr_apply_apply] at this
    exact this
  -- the defect of the sections
  have hbound : ∀ F : Finset ι, ‖d C F - d A F * d B F‖ ≤
      (‖A‖ * ∑ k ∈ F, ‖B (b k) - P F (B (b k))‖) * Real.exp (2 * ∑' k, g k) := by
    intro F
    set e := EuclideanSpace.basisFun F 𝕜
    -- coordinates on `F` and the embedding of `EuclideanSpace 𝕜 F`
    let colL : E →ₗ[𝕜] EuclideanSpace 𝕜 F :=
      (WithLp.linearEquiv 2 𝕜 (F → 𝕜)).symm.toLinearMap ∘ₗ
        LinearMap.pi fun i : F => ((innerSL 𝕜 (b i) : E →L[𝕜] 𝕜) : E →ₗ[𝕜] 𝕜)
    have hcolv : ∀ x (i : F), colL x i = ⟪b i, x⟫_𝕜 := fun x i => rfl
    have hcol : ∀ x, ‖colL x‖ ≤ ‖x‖ := fun x => by
      rw [EuclideanSpace.norm_eq]
      have hB' := b.orthonormal.sum_inner_products_le (x := x) (s := F)
      have he : ∑ i : F, ‖colL x i‖ ^ 2 = ∑ i ∈ F, ‖⟪b i, x⟫_𝕜‖ ^ 2 :=
        Finset.sum_coe_sort F (fun i => ‖⟪b i, x⟫_𝕜‖ ^ 2)
      rw [he]
      calc √(∑ i ∈ F, ‖⟪b i, x⟫_𝕜‖ ^ 2) ≤ √(‖x‖ ^ 2) := Real.sqrt_le_sqrt hB'
        _ = ‖x‖ := Real.sqrt_sq (norm_nonneg _)
    let embL : EuclideanSpace 𝕜 F →ₗ[𝕜] E := e.toBasis.constr 𝕜 fun j => b j
    have hemb : ∀ k : F, embL (e k) = b k := fun k => by
      have := e.toBasis.constr_basis 𝕜 (fun j : F => b j) k
      rwa [OrthonormalBasis.coe_toBasis] at this
    have hembcol : ∀ x, embL (colL x) = P F x := fun x => by
      rw [Module.Basis.constr_apply_fintype]
      simp only [P]
      rw [← Finset.sum_coe_sort F]
      refine Finset.sum_congr rfl fun j _ => ?_
      congr 1
    have hCF : ∀ Z : E →L[𝕜] E,
        fredholmCompression b Z F = colL ∘ₗ (Z : E →ₗ[𝕜] E) ∘ₗ embL := fun Z => by
      refine e.toBasis.ext fun k => ?_
      rw [OrthonormalBasis.coe_toBasis]
      simp only [LinearMap.comp_apply, ContinuousLinearMap.coe_coe, hemb]
      show e.toBasis.constr 𝕜 _ (e k) = _
      rw [← OrthonormalBasis.coe_toBasis, Module.Basis.constr_basis]
      rfl
    set CA := fredholmCompression b A F
    set CB := fredholmCompression b B F
    set X := fredholmCompression b C F
    set Y := CA + CB + CA * CB
    have hdX : d C F = LinearMap.det (1 + X) := sum_powerset_fredholmMinor_eq_det b C F
    have hdY : d A F * d B F = LinearMap.det (1 + Y) := by
      rw [show d A F = LinearMap.det (1 + CA) from sum_powerset_fredholmMinor_eq_det b A F,
        show d B F = LinearMap.det (1 + CB) from sum_powerset_fredholmMinor_eq_det b B F,
        ← map_mul]
      congr 1
      simp only [Y]; noncomm_ring
    -- the columns
    have hXe : ∀ k : F, X (e k) = colL (C (b k)) := fun k => by
      simp only [X, hCF, LinearMap.comp_apply, ContinuousLinearMap.coe_coe, hemb]
    have hYe : ∀ k : F, Y (e k) = colL (A (b k)) + colL (B (b k)) + colL (A (P F (B (b k)))) :=
      fun k => by
        simp only [Y, CA, CB, hCF, LinearMap.add_apply, Module.End.mul_apply, LinearMap.comp_apply,
          ContinuousLinearMap.coe_coe, hemb, hembcol]
    have hdiff : ∀ k : F, ‖X (e k) - Y (e k)‖ ≤ ‖A‖ * ‖B (b k) - P F (B (b k))‖ := fun k => by
      rw [hXe, hYe]
      have : colL (C (b k)) - (colL (A (b k)) + colL (B (b k)) + colL (A (P F (B (b k))))) =
          colL (A (B (b k) - P F (B (b k)))) := by
        simp only [C, ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply, map_add,
          map_sub]
        abel
      rw [this]
      exact (hcol _).trans (A.le_opNorm _)
    have hXn : ∀ k : F, ‖X (e k)‖ ≤ g k := fun k => by
      rw [hXe]; exact (hcol _).trans (hCb k)
    have hYn : ∀ k : F, ‖Y (e k)‖ ≤ g k := fun k => by
      rw [hYe]
      calc _ ≤ ‖colL (A (b k))‖ + ‖colL (B (b k))‖ + ‖colL (A (P F (B (b k))))‖ := norm_add₃_le
        _ ≤ ‖A (b k)‖ + ‖B (b k)‖ + ‖A‖ * ‖B (b k)‖ := by
          gcongr
          · exact hcol _
          · exact hcol _
          · exact (hcol _).trans ((A.le_opNorm _).trans (by gcongr; exact hP F _))
    have hL := norm_det_one_add_sub_le e X Y
    rw [hdX, hdY]
    refine hL.trans (mul_le_mul ?_ ?_ (Real.exp_pos _).le
      (mul_nonneg (norm_nonneg _) (Finset.sum_nonneg fun _ _ => norm_nonneg _)))
    · calc ∑ k : F, ‖X (e k) - Y (e k)‖ ≤ ∑ k : F, ‖A‖ * ‖B (b k) - P F (B (b k))‖ :=
            Finset.sum_le_sum fun k _ => hdiff k
        _ = ‖A‖ * ∑ k ∈ F, ‖B (b k) - P F (B (b k))‖ := by
            rw [← Finset.mul_sum]
            congr 1
            exact Finset.sum_coe_sort F (fun k => ‖B (b k) - P F (B (b k))‖)
    · refine Real.exp_le_exp.mpr ?_
      calc ∑ k : F, (‖X (e k)‖ + ‖Y (e k)‖) ≤ ∑ k : F, 2 * g k :=
            Finset.sum_le_sum fun k _ => by linarith [hXn k, hYn k]
        _ = 2 * ∑ k ∈ F, g k := by
            rw [← Finset.mul_sum]
            congr 1
            exact Finset.sum_coe_sort F g
        _ ≤ 2 * ∑' k, g k := by
            gcongr
            exact hg.sum_le_tsum F fun k _ => hg0 k
  have htail : Tendsto (fun F : Finset ι => ∑ k ∈ F, ‖B (b k) - P F (B (b k))‖) atTop (𝓝 0) := by
    have h2 : ∀ F x, ‖x - P F x‖ ≤ 2 * ‖x‖ := fun F x => by
      calc ‖x - P F x‖ ≤ ‖x‖ + ‖P F x‖ := norm_sub_le _ _
        _ ≤ _ := by linarith [hP F x]
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨G, hG⟩ := summable_iff_vanishing_norm.mp hB (ε / 4) (by positivity)
    have hk : ∀ k ∈ G, ∀ᶠ F in atTop, ‖B (b k) - P F (B (b k))‖ < ε / (2 * (G.card + 1)) :=
      fun k _ => by
        have := tendsto_iff_norm_sub_tendsto_zero.mp (hPlim (B (b k)))
        have hlt := (Metric.tendsto_nhds.mp this) (ε / (2 * (G.card + 1))) (by positivity)
        filter_upwards [hlt] with F hF
        rw [Real.dist_eq, sub_zero, abs_of_nonneg (norm_nonneg _), norm_sub_rev] at hF
        exact hF
    filter_upwards [(eventually_all_finset G).mpr hk, eventually_ge_atTop G] with F hF hGF
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (Finset.sum_nonneg fun _ _ => norm_nonneg _),
      ← Finset.sum_sdiff hGF]
    have hout : ∑ k ∈ F \ G, ‖B (b k) - P F (B (b k))‖ ≤ 2 * (ε / 4) := by
      have := hG (F \ G) Finset.sdiff_disjoint
      rw [Real.norm_of_nonneg (Finset.sum_nonneg fun _ _ => norm_nonneg _)] at this
      calc ∑ k ∈ F \ G, ‖B (b k) - P F (B (b k))‖ ≤ ∑ k ∈ F \ G, 2 * ‖B (b k)‖ :=
            Finset.sum_le_sum fun k _ => h2 F _
        _ = 2 * ∑ k ∈ F \ G, ‖B (b k)‖ := by rw [Finset.mul_sum]
        _ ≤ 2 * (ε / 4) := by linarith
    have hin : ∑ k ∈ G, ‖B (b k) - P F (B (b k))‖ ≤ G.card * (ε / (2 * (G.card + 1))) := by
      calc ∑ k ∈ G, ‖B (b k) - P F (B (b k))‖ ≤ ∑ k ∈ G, ε / (2 * (G.card + 1)) :=
            Finset.sum_le_sum fun k hk => (hF k hk).le
        _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
    have hc : (G.card : ℝ) * (ε / (2 * (G.card + 1))) < ε / 2 := by
      rw [mul_div_assoc', div_lt_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    linarith
  have hzero : Tendsto (fun F => d C F - d A F * d B F) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) hbound ?_
    simpa using ((htail.const_mul ‖A‖).mul_const (Real.exp (2 * ∑' k, g k)))
  have h2 : Tendsto (fun F => d C F - d A F * d B F) atTop
      (𝓝 (fredholmDet b C - fredholmDet b A * fredholmDet b B)) :=
    (hlim C hC).sub ((hlim A hA).mul (hlim B hB))
  exact sub_eq_zero.mp (tendsto_nhds_unique h2 hzero)

end MathlibExt
