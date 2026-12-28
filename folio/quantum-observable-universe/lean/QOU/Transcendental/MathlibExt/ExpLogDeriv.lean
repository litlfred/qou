import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Normed.Group.Quotient
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The logarithmic derivative of the exponential map lies in the Lie algebra

Let `𝔸` be a real Banach algebra, let `𝔤` be a closed subspace, and let `a` and `k` be elements such
that `exp(s a) k exp(-s a)` lies in `𝔤` for each real `s`. Then the derivative of `exp` at `a` in the
direction `k` is `θ · exp(a)` with `θ` in `𝔤` (`fderiv_exp_mul_exp_neg_mem`).

Let `Z(s)` be the derivative of `exp` at `s a` in the direction `s k`, times `exp(-s a)`. Then
`Z'(s) = exp(s a) k exp(-s a)`, by the symmetry of the second derivative of
`(s, e) ↦ exp(s (a + e k))`. So `Z(1)` lies in `𝔤`.

Archimedean step: T3 `MathlibExt.fderiv_exp_mul_exp_neg_mem`
-/

namespace MathlibExt

open NormedSpace

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [CompleteSpace 𝔸]

/-- **The logarithmic derivative of the exponential map lies in the Lie algebra.** -/
theorem fderiv_exp_mul_exp_neg_mem {𝔤 : Submodule ℝ 𝔸} (h𝔤 : IsClosed (𝔤 : Set 𝔸)) {a k : 𝔸}
    (hk : ∀ s : ℝ, exp ℝ (s • a) * k * exp ℝ (-(s • a)) ∈ 𝔤) :
    fderiv ℝ (exp ℝ) a k * exp ℝ (-a) ∈ 𝔤 := by
  have sm : ContDiff ℝ 2 (exp ℝ : 𝔸 → 𝔸) := by
    have h : AnalyticOnNhd ℝ (exp ℝ : 𝔸 → 𝔸) Set.univ := fun x _ => exp_analytic (𝕂 := ℝ) x
    exact h.contDiff
  let L (p : ℝ × ℝ) : 𝔸 := p.1 • (a + p.2 • k)
  let F (p : ℝ × ℝ) : 𝔸 := exp ℝ (L p)
  have hL : ContDiff ℝ 2 L := contDiff_fst.smul (contDiff_const.add (contDiff_snd.smul contDiff_const))
  have hF : ContDiff ℝ 2 F := sm.comp hL
  have dF (p : ℝ × ℝ) : HasFDerivAt F (fderiv ℝ F p) p :=
    (hF.differentiable one_le_two p).hasFDerivAt
  have ddF (p : ℝ × ℝ) : HasFDerivAt (fderiv ℝ F) (fderiv ℝ (fderiv ℝ F) p) p :=
    ((hF.fderiv_right (m := 1) le_rfl).differentiable le_rfl p).hasFDerivAt
  -- the derivative in the first variable
  have h1 (p : ℝ × ℝ) : fderiv ℝ F p (1, 0) = F p * (a + p.2 • k) := by
    have k1 : HasDerivAt (fun s : ℝ => F (s, p.2)) (fderiv ℝ F p (1, 0)) p.1 :=
      HasFDerivAt.comp_hasDerivAt (x := p.1) (f := fun s : ℝ => (s, p.2)) (dF p)
        ((hasDerivAt_id p.1).prodMk (hasDerivAt_const _ _))
    exact k1.unique (hasDerivAt_exp_smul_const (𝕂 := ℝ) (a + p.2 • k) p.1)
  let W (s : ℝ) : 𝔸 := fderiv ℝ F (s, 0) (0, 1)
  have hW (s : ℝ) : HasDerivAt W (W s * a + exp ℝ (s • a) * k) s := by
    have k1 : HasDerivAt W (fderiv ℝ (fderiv ℝ F) (s, 0) (1, 0) (0, 1)) s := by
      have k2 : HasDerivAt (fun s : ℝ => fderiv ℝ F (s, 0)) (fderiv ℝ (fderiv ℝ F) (s, 0) (1, 0)) s :=
        HasFDerivAt.comp_hasDerivAt (x := s) (f := fun s : ℝ => (s, (0 : ℝ))) (ddF (s, 0))
          ((hasDerivAt_id s).prodMk (hasDerivAt_const _ _))
      simpa using k2.clm_apply (hasDerivAt_const s ((0, 1) : ℝ × ℝ))
    have k3 : HasDerivAt (fun e : ℝ => fderiv ℝ F (s, e) (1, 0))
        (fderiv ℝ (fderiv ℝ F) (s, 0) (0, 1) (1, 0)) 0 := by
      have k2 : HasDerivAt (fun e : ℝ => fderiv ℝ F (s, e)) (fderiv ℝ (fderiv ℝ F) (s, 0) (0, 1)) 0 :=
        HasFDerivAt.comp_hasDerivAt (x := (0 : ℝ)) (f := fun e : ℝ => (s, e)) (ddF (s, 0))
          (HasDerivAt.prodMk (hasDerivAt_const (0 : ℝ) _) (hasDerivAt_id (0 : ℝ)))
      simpa using k2.clm_apply (hasDerivAt_const 0 ((1, 0) : ℝ × ℝ))
    have k4 : HasDerivAt (fun e : ℝ => F (s, e) * (a + e • k)) (W s * a + exp ℝ (s • a) * k) 0 := by
      have k5 : HasDerivAt (fun e : ℝ => F (s, e)) (W s) 0 :=
        HasFDerivAt.comp_hasDerivAt (x := (0 : ℝ)) (f := fun e : ℝ => (s, e)) (dF (s, 0))
          (HasDerivAt.prodMk (hasDerivAt_const (0 : ℝ) _) (hasDerivAt_id (0 : ℝ)))
      have k6 : HasDerivAt (fun e : ℝ => a + e • k) k 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const k).const_add a
      simpa [F, L] using k5.mul k6
    have k7 : fderiv ℝ (fderiv ℝ F) (s, 0) (1, 0) (0, 1) =
        fderiv ℝ (fderiv ℝ F) (s, 0) (0, 1) (1, 0) :=
      ((hF.contDiffAt (x := (s, 0))).isSymmSndFDerivAt (by simp)).eq _ _
    simp only [h1] at k3
    rw [k3.unique k4] at k7
    rwa [k7] at k1
  let Z (s : ℝ) : 𝔸 := W s * exp ℝ (-(s • a))
  have hZ (s : ℝ) : HasDerivAt Z (exp ℝ (s • a) * k * exp ℝ (-(s • a))) s := by
    have k1 : HasDerivAt (fun s : ℝ => exp ℝ (-(s • a))) (-a * exp ℝ (-(s • a))) s := by
      simpa only [smul_neg] using hasDerivAt_exp_smul_const' (𝕂 := ℝ) (-a) s
    refine ((hW s).mul k1).congr_deriv ?_
    noncomm_ring
  have hZ0 : Z 0 = 0 := by
    have k5 : HasDerivAt (fun e : ℝ => F (0, e)) (W 0) 0 :=
      HasFDerivAt.comp_hasDerivAt (x := (0 : ℝ)) (f := fun e : ℝ => ((0 : ℝ), e)) (dF (0, 0))
        (HasDerivAt.prodMk (hasDerivAt_const (0 : ℝ) _) (hasDerivAt_id (0 : ℝ)))
    have k6 : (fun e : ℝ => F (0, e)) = fun _ => exp ℝ (0 : 𝔸) := funext fun e => by simp [F, L]
    rw [k6] at k5
    simp only [Z, k5.unique (hasDerivAt_const _ _), zero_mul]
  have hZ1 : Z 1 = fderiv ℝ (exp ℝ) a k * exp ℝ (-a) := by
    have k5 : HasDerivAt (fun e : ℝ => F (1, e)) (W 1) 0 :=
      HasFDerivAt.comp_hasDerivAt (x := (0 : ℝ)) (f := fun e : ℝ => ((1 : ℝ), e)) (dF (1, 0))
        (HasDerivAt.prodMk (hasDerivAt_const (0 : ℝ) _) (hasDerivAt_id (0 : ℝ)))
    have k6 : HasDerivAt (fun e : ℝ => a + e • k) k 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const k).const_add a
    have k7 : HasFDerivAt (exp ℝ : 𝔸 → 𝔸) (fderiv ℝ (exp ℝ) a) (a + (0 : ℝ) • k) := by
      rw [zero_smul, add_zero]
      exact (sm.differentiable one_le_two a).hasFDerivAt
    have k8 := k7.comp_hasDerivAt (0 : ℝ) k6
    have k9 : (fun e : ℝ => F (1, e)) = exp ℝ ∘ fun e : ℝ => a + e • k :=
      funext fun e => by simp [F, L]
    rw [k9] at k5
    simp only [Z, k5.unique k8, one_smul]
  haveI := h𝔤
  let q : 𝔸 →L[ℝ] 𝔸 ⧸ 𝔤 := 𝔤.mkQ.mkContinuous 1 fun x => by
    simpa using Submodule.Quotient.norm_mk_le 𝔤 x
  have hq : ∀ s, HasDerivAt (fun s => q (Z s)) 0 s := fun s => by
    have := (q.hasFDerivAt (x := Z s)).comp_hasDerivAt s (hZ s)
    rwa [show q (exp ℝ (s • a) * k * exp ℝ (-(s • a))) = 0 from
      (Submodule.Quotient.mk_eq_zero 𝔤).mpr (hk s)] at this
  have hc := is_const_of_deriv_eq_zero (fun s => (hq s).differentiableAt) (fun s => (hq s).deriv) 1 0
  rw [← hZ1]
  refine (Submodule.Quotient.mk_eq_zero 𝔤).mp (hc.trans ?_)
  rw [hZ0, map_zero]

end MathlibExt
