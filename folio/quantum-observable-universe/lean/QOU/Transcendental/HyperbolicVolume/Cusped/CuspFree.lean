import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem

/-!
# Elements that permute three cusps

Different cusps have different ideal points. If `γ` permutes three cusps, then it fixes the sum of the null vectors of their horoballs, so a point of
`H³`. So `γ = 1` when `Γ` acts freely.

Archimedean step: T3 CuspSystem.free_of_perm
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- **Different cusps have different ideal points, and only `1` permutes three cusps.** -/
theorem CuspSystem.free_of_perm {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ}
    (h : CuspSystem φ pt κ) : Function.Injective pt ∧ ((∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) →
      ∀ (γ : Γ) (s : Fin 3 → S) (π : Equiv.Perm (Fin 3)), Function.Injective s → γ • s = s ∘ π → γ = 1) := by
  have causal : ∀ c, Causal (cuspVec pt κ c) := fun c => (causal_liftB _).smul (h.pos c).le
  have null : ∀ c, Q (cuspVec pt κ c) = 0 := fun c => by rw [cuspVec, Q_smul, Q_liftB, mul_zero]
  have hinj : Function.Injective pt := fun c c' hcc => by
    have hb : ∀ y : H3, 0 < Bf (liftB (pt c)) (hypVec y) := fun y =>
      Bf_pos (causal_liftB _) (liftB_ne_zero _) (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
    have hv : ∀ (d : S), pt d = pt c → ∀ y, horo (cuspVec pt κ d) y = Real.log (κ d) + Real.log (2 * Bf (liftB (pt c)) (hypVec y)) := fun d hd y => by
      rw [horo, cuspVec, hd, Bf_smul_left, mul_left_comm, Real.log_mul (h.pos d).ne' (mul_pos two_pos (hb y)).ne']
    obtain ⟨y, -, hy⟩ := h.toHoro.1.ray c basePt (-|horo (cuspVec pt κ c) basePt| - |Real.log (κ c') - Real.log (κ c)| - 1)
    have h1 := le_abs_self (horo (cuspVec pt κ c) basePt)
    have h2 := le_abs_self (Real.log (κ c') - Real.log (κ c))
    have h3 := abs_nonneg (Real.log (κ c') - Real.log (κ c))
    have h4 := hv c rfl y
    have h5 := hv c' hcc.symm y
    exact h.disj c c' y (by linarith) (by linarith)
  refine ⟨hinj, fun hfree γ s π hs e => ?_⟩
  set v : Fin 3 → ℝ × ℂ × ℝ := fun j => cuspVec pt κ (s j) with hv
  have hsum : ∑ j, v j = v 0 + v 1 + v 2 := Fin.sum_univ_three v
  have hC : Causal (∑ j, v j) := by rw [hsum]; exact ((causal _).add (causal _)).add (causal _)
  have hQ : 0 < Q (∑ j, v j) := by
    have h1 : 0 < Bf (v 0) (v 1) := by
      show 0 < Bf (κ (s 0) • liftB (pt (s 0))) (κ (s 1) • liftB (pt (s 1)))
      rw [Bf_smul]
      have := Bf_liftB_pos (hinj.ne (hs.ne (by decide : (0 : Fin 3) ≠ 1)))
      have := h.pos (s 0)
      have := h.pos (s 1)
      positivity
    have h2 : Q (v 0 + v 1) ≤ Q (v 0 + v 1 + v 2) := Q_add_ge ((causal _).add (causal _)) (causal _)
    rw [Q_add, null, null] at h2
    rw [hsum]
    linarith
  have hact : hermAct (ent (φ γ)) (∑ j, v j) = ∑ j, v j := by
    have h1 : ∀ j, hermAct (ent (φ γ)) (v j) = v (π j) := fun j => by
      rw [hv, ← h.equi]
      exact congrArg _ (congrFun e j)
    refine Eq.trans ?_ (Equiv.sum_comp π v)
    rw [hsum, hermAct_add, hermAct_add, h1, h1, h1, Fin.sum_univ_three]
  refine hfree γ (rayPt _ hC hQ) ?_
  rw [← h.act, smulH_rayPt]
  exact rayPt_congr hact _ _ _ _

end QOU.HyperbolicVolume

end
