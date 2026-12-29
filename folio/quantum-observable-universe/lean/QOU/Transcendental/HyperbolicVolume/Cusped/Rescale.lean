import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore

/-!
# Smaller horoballs at the cusps

Let `M = Γ\H³` be a hyperbolic 3-manifold with a system of disjoint horoballs at its cusps. If every horoball shrinks
by the same distance `r ≥ 0`, the result is again such a system, and its compact core is the core `cuspCore r` of the
first system.

Archimedean step: T3 CuspSystem.rescale
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- **Horoballs shrunk by `r`.** -/
theorem CuspSystem.rescale {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] [TopologicalSpace M] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (p : C(H3, M)) {r : ℝ} (hr : 0 ≤ r) :
    CuspSystem φ pt (fun c => Real.exp r * κ c) ∧
      cuspCore p pt (fun c => Real.exp r * κ c) 0 = cuspCore p pt κ r := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hv : ∀ c, cuspVec pt (fun c => Real.exp r * κ c) c = Real.exp r • cuspVec pt κ c := fun c => mul_smul _ _ _
  have hh : ∀ c y, horo (cuspVec pt (fun c => Real.exp r * κ c) c) y = horo (cuspVec pt κ c) y + r := fun c y => by
    have hb : 0 < Bf (cuspVec pt κ c) (hypVec y) := Bf_pos ((causal_liftB _).smul (h.pos c).le)
      (smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)) (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
    rw [hv, horo, Bf_smul_left, mul_left_comm, Real.log_mul (Real.exp_pos r).ne' (mul_pos two_pos hb).ne', Real.log_exp,
      add_comm, horo]
  refine ⟨⟨h.act, fun c => mul_pos (Real.exp_pos r) (h.pos c), fun γ c => ?_, fun c c' y h1 h2 => ?_, ?_⟩, ?_⟩
  · rw [hv, hv, h.equi, hermAct_smul]
  · rw [hh] at h1 h2
    exact h.disj c c' y (by linarith) (by linarith)
  · obtain ⟨A, hA, hy⟩ := h.toHoro.1.exists_isCompact r
    exact ⟨A, hA, fun y h0 => hy y fun c => by have := h0 c; rw [hh] at this; show -r ≤ horo _ y; linarith⟩
  · refine congrArg (p '' ·) (Set.ext fun y => forall_congr' fun c => ?_)
    show -(0 : ℝ) ≤ horo _ y ↔ -r ≤ horo _ y
    rw [hh]
    constructor <;> intro _ <;> linarith

end QOU.HyperbolicVolume
