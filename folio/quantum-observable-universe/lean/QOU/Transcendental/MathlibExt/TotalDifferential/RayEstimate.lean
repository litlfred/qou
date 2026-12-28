import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.ODE.Gronwall

/-!
# The solutions of an integrable total differential equation along two rays

This is the main estimate for `MathlibExt.TotalDifferential.exists_solution`. Here `v` and `v'` are
the solutions along the rays from `a` to `a + τ` and to `a + τ + h`. If the equation is integrable,
then `v' 1` differs from `v 1 + A (a + τ, v 1) h` by a multiple of `‖h‖²`.

The curve `z s = v s + s • A (a + s • τ, v s) h` satisfies the equation of `v'` up to terms of
second order in `h`, by the integrability condition. Grönwall's inequality gives the estimate.

Archimedean step: T3 `MathlibExt.TotalDifferential.norm_ray_sub_le`
-/

namespace MathlibExt.TotalDifferential

open Set Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- The bounds used on a ball: `A` has the derivative `A'`, both are bounded by `M`, the derivative
is Lipschitz, and the equation `Du = A (·, u)` is integrable. -/
structure Bounds (A : E × F → E →L[ℝ] F) (A' : E × F → E × F →L[ℝ] E →L[ℝ] F) (B : Set (E × F))
    (M K : ℝ) : Prop where
  convex : Convex ℝ B
  one_le : 1 ≤ M
  nonneg : 0 ≤ K
  deriv : ∀ p ∈ B, HasFDerivAt A (A' p) p
  norm_le : ∀ p ∈ B, ‖A p‖ ≤ M
  norm_deriv_le : ∀ p ∈ B, ‖A' p‖ ≤ M
  lipschitz : ∀ p ∈ B, ∀ q ∈ B, ‖A' p - A' q‖ ≤ K * ‖p - q‖
  integrable : ∀ p ∈ B, ∀ h k, A' p (h, A p h) k = A' p (k, A p k) h

/-- **The solutions of an integrable total differential equation along two rays.** -/
theorem norm_ray_sub_le {A : E × F → E →L[ℝ] F} {A' : E × F → E × F →L[ℝ] E →L[ℝ] F}
    {B : Set (E × F)} {M K : ℝ} (H : Bounds A A' B M K) {a τ h : E} {v v' : ℝ → F}
    (hv : ∀ s ∈ Icc (0 : ℝ) 1, HasDerivWithinAt v (A (a + s • τ, v s) τ) (Icc 0 1) s)
    (hv' : ∀ s ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt v' (A (a + s • (τ + h), v' s) (τ + h)) (Icc 0 1) s)
    (h0 : v 0 = v' 0) (m1 : ∀ s ∈ Icc (0 : ℝ) 1, (a + s • τ, v s) ∈ B)
    (m2 : ∀ s ∈ Icc (0 : ℝ) 1, (a + s • (τ + h), v' s) ∈ B)
    (m3 : ∀ s ∈ Icc (0 : ℝ) 1, (a + s • (τ + h), v s + s • A (a + s • τ, v s) h) ∈ B)
    (hτ : ‖τ + h‖ ≤ 1) :
    ‖v' 1 - (v 1 + A (a + τ, v 1) h)‖ ≤ (M * M + K * (M * M)) * Real.exp M * ‖h‖ ^ 2 := by
  have hM : 0 < M := one_pos.trans_le H.one_le
  have hK := H.nonneg
  set z : ℝ → F := fun s => v s + s • A (a + s • τ, v s) h with hz
  set z' : ℝ → F := fun s => A (a + s • τ, v s) τ +
    (s • A' (a + s • τ, v s) (τ, A (a + s • τ, v s) τ) h + A (a + s • τ, v s) h) with hz'
  have dz : ∀ s ∈ Icc (0 : ℝ) 1, HasDerivWithinAt z (z' s) (Icc 0 1) s := by
    intro s hs
    have h1 : HasDerivWithinAt (fun s : ℝ => a + s • τ) τ (Icc 0 1) s := by
      simpa using (((hasDerivAt_id s).smul_const τ).const_add a).hasDerivWithinAt
    have h2 : HasDerivWithinAt (fun s => (a + s • τ, v s)) (τ, A (a + s • τ, v s) τ) (Icc 0 1) s :=
      h1.prodMk (hv s hs)
    have h3 := (H.deriv _ (m1 s hs)).comp_hasDerivWithinAt s h2
    have h4 := h3.clm_apply (hasDerivWithinAt_const s (Icc (0 : ℝ) 1) h)
    have h5 := (hv s hs).add ((hasDerivAt_id s).hasDerivWithinAt.smul h4)
    refine h5.congr_deriv ?_
    simp [hz']
  have err : ∀ s ∈ Icc (0 : ℝ) 1, ‖z' s - A (a + s • (τ + h), z s) (τ + h)‖ ≤
      (M * M + K * (M * M)) * ‖h‖ ^ 2 := by
    intro s hs
    set p : E × F := (a + s • τ, v s) with hp
    set q : E × F := (s • h, s • A p h) with hq
    have hpq : (a + s • (τ + h), z s) = p + q := by
      rw [hp, hq, Prod.mk_add_mk, smul_add, add_assoc]
    have hqn : ‖q‖ ≤ M * ‖h‖ := by
      have k1 : ‖A p h‖ ≤ M * ‖h‖ := (A p).le_of_opNorm_le (H.norm_le p (m1 s hs)) h
      have k2 : ‖h‖ ≤ M * ‖h‖ := le_mul_of_one_le_left (norm_nonneg _) H.one_le
      have k3 : ‖q‖ = s * ‖((h, A p h) : E × F)‖ := by
        rw [show q = s • ((h, A p h) : E × F) from rfl, norm_smul, Real.norm_of_nonneg hs.1]
      rw [k3]
      exact (mul_le_of_le_one_left (norm_nonneg _) hs.2).trans (norm_prod_le_iff.mpr ⟨k2, k1⟩)
    have hpB : p ∈ B := m1 s hs
    have hqB : p + q ∈ B := hpq ▸ m3 s hs
    have taylor : ‖A (p + q) - A p - A' p q‖ ≤ K * ‖q‖ * ‖q‖ := by
      have hs' : segment ℝ p (p + q) ⊆ B := H.convex.segment_subset hpB hqB
      have := (convex_segment p (p + q)).norm_image_sub_le_of_norm_hasFDerivWithin_le'
        (f := A) (f' := A') (φ := A' p) (C := K * ‖q‖)
        (fun x hx => (H.deriv x (hs' hx)).hasFDerivWithinAt) (fun x hx => by
          refine (H.lipschitz x (hs' hx) p hpB).trans ?_
          have h7 := norm_sub_le_of_mem_segment hx
          rw [add_sub_cancel_left] at h7
          gcongr)
        (left_mem_segment ℝ p (p + q)) (right_mem_segment ℝ p (p + q))
      simpa using this
    have key : z' s - A (p + q) (τ + h) =
        -((A (p + q) - A p - A' p q) (τ + h)) - A' p q h := by
      have e1 : A' p q τ = s • A' p (τ, A p τ) h := by
        have : q = s • ((h, A p h) : E × F) := rfl
        rw [this, map_smul, ContinuousLinearMap.smul_apply, H.integrable p hpB]
      simp only [hz', ContinuousLinearMap.sub_apply, map_add, e1]
      abel
    rw [hpq, key]
    have n1 : ‖(A (p + q) - A p - A' p q) (τ + h)‖ ≤ K * (M * M) * ‖h‖ ^ 2 := by
      refine (ContinuousLinearMap.le_of_opNorm_le _ taylor _).trans ?_
      calc K * ‖q‖ * ‖q‖ * ‖τ + h‖ ≤ K * (M * ‖h‖) * (M * ‖h‖) * 1 := by gcongr
        _ = _ := by ring
    have n2 : ‖A' p q h‖ ≤ M * M * ‖h‖ ^ 2 := by
      refine (ContinuousLinearMap.le_of_opNorm_le _
        ((A' p).le_of_opNorm_le (H.norm_deriv_le p hpB) q) h).trans ?_
      calc M * ‖q‖ * ‖h‖ ≤ M * (M * ‖h‖) * ‖h‖ := by gcongr
        _ = _ := by ring
    refine (norm_sub_le _ _).trans ?_
    rw [norm_neg]
    linarith
  have right {s : ℝ} (hs : s ∈ Ico (0 : ℝ) 1) : Icc (0 : ℝ) 1 ∈ nhdsWithin s (Ici s) :=
    Icc_mem_nhdsGE_of_mem hs
  have g := norm_le_gronwallBound_of_norm_deriv_right_le (f := fun s => v' s - z s) (δ := 0)
    (K := M) (ε := (M * M + K * (M * M)) * ‖h‖ ^ 2)
    (fun s hs => ((hv' s hs).sub (dz s hs)).continuousWithinAt)
    (fun s hs => ((hv' s (Ico_subset_Icc_self hs)).sub
      (dz s (Ico_subset_Icc_self hs))).mono_of_mem_nhdsWithin (right hs))
    (by simp [hz, h0])
    (fun s hs' => by
      have hs := Ico_subset_Icc_self hs'
      have k1 : ‖A (a + s • (τ + h), v' s) - A (a + s • (τ + h), z s)‖ ≤ M * ‖v' s - z s‖ := by
        have := H.convex.norm_image_sub_le_of_norm_hasFDerivWithin_le
          (fun x hx => (H.deriv x hx).hasFDerivWithinAt) H.norm_deriv_le (m3 s hs) (m2 s hs)
        rwa [Prod.mk_sub_mk, sub_self, Prod.norm_mk, norm_zero,
          max_eq_right (norm_nonneg _)] at this
      have k2 : A (a + s • (τ + h), v' s) (τ + h) - z' s =
          (A (a + s • (τ + h), v' s) - A (a + s • (τ + h), z s)) (τ + h) -
            (z' s - A (a + s • (τ + h), z s) (τ + h)) := by
        rw [ContinuousLinearMap.sub_apply]; abel
      rw [k2]
      refine (norm_sub_le _ _).trans (add_le_add ?_ (err s hs))
      refine (ContinuousLinearMap.le_of_opNorm_le _ k1 _).trans ?_
      exact mul_le_of_le_one_right (by positivity) hτ) 1 (right_mem_Icc.mpr zero_le_one)
  have e1 : z 1 = v 1 + A (a + τ, v 1) h := by simp [hz]
  change ‖v' 1 - z 1‖ ≤ _ at g
  rw [e1, gronwallBound_of_K_ne_0 hM.ne'] at g
  refine g.trans ?_
  have e2 : (0 : ℝ) ≤ (M * M + K * (M * M)) * ‖h‖ ^ 2 := by positivity
  calc 0 * Real.exp (M * (1 - 0)) + (M * M + K * (M * M)) * ‖h‖ ^ 2 / M *
        (Real.exp (M * (1 - 0)) - 1)
      ≤ (M * M + K * (M * M)) * ‖h‖ ^ 2 * Real.exp M := by
        rw [zero_mul, zero_add, sub_zero, mul_one]
        have e3 := div_le_self e2 H.one_le
        have e4 : 1 ≤ Real.exp M := Real.one_le_exp hM.le
        exact mul_le_mul e3 (by linarith) (by linarith) e2
    _ = _ := by ring

end MathlibExt.TotalDifferential
