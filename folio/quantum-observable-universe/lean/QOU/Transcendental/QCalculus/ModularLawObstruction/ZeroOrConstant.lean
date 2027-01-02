import QOU.Transcendental.QCalculus.ModularLawObstruction.NomeAddNat
import QOU.Transcendental.QCalculus.ModularLawObstruction.TendstoS
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# A modular law forces zero or a constant norm

Archimedean step: T3 law_forces_zero_or_constant
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- **A modular law of weight `k` and the behaviour at `q = 1`.**  Let `G(q̃) = c(τ) • H(q)` on the
upper half-plane with `|c(τ)| = |τ|^k`, and let `G` be meromorphic at `q = 1`.  Then `H` vanishes,
or `k = 0` and `H` has constant norm. -/
theorem law_forces_zero_or_constant {G H : ℂ → E} {c : ℂ → ℂ} {k : ℝ} (hG : MeromorphicAt G 1)
    (hc : ∀ τ : ℂ, 0 < τ.im → ‖c τ‖ = ‖τ‖ ^ k)
    (law : ∀ τ : ℂ, 0 < τ.im → G (nome (-1 / τ)) = c τ • H (nome τ)) :
    (∀ τ : ℂ, 0 < τ.im → H (nome τ) = 0) ∨
      (k = 0 ∧ ∃ r : ℝ, ∀ τ : ℂ, 0 < τ.im → ‖H (nome τ)‖ = r) := by
  have hg : MeromorphicAt (fun w => G (nome w)) 0 := by
    have hn : AnalyticAt ℂ nome 0 := by unfold nome; fun_prop
    have hG' : MeromorphicAt G (nome 0) := by simpa [nome] using hG
    exact hG'.comp_analyticAt hn
  have key (τ : ℂ) (h : 0 < τ.im) (n : ℕ) :
      ‖G (nome (-1 / (τ + n)))‖ = ‖τ + n‖ ^ k * ‖H (nome τ)‖ := by
    have h' : 0 < (τ + n).im := by simpa using h
    rw [law _ h', nome_add_nat, norm_smul, hc _ h']
  have hpos (τ : ℂ) (h : 0 < τ.im) (n : ℕ) : 0 < ‖τ + n‖ := by
    rw [norm_pos_iff]; intro h0
    have := congrArg im h0
    simp at this; linarith
  have tend (τ : ℂ) (h : 0 < τ.im) :
      Tendsto (fun n : ℕ => -1 / (τ + n)) atTop (𝓝[≠] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_S_add_nat τ, .of_forall fun n =>
      div_ne_zero (neg_ne_zero.mpr one_ne_zero) (norm_pos_iff.mp (hpos τ h n))⟩
  by_cases hz : ∀ᶠ w in 𝓝[≠] (0 : ℂ), G (nome w) = 0
  · left
    intro τ h
    obtain ⟨n, hn⟩ := ((tend τ h).eventually hz).exists
    have := key τ h n
    rw [hn, norm_zero, eq_comm, mul_eq_zero, norm_eq_zero] at this
    exact this.resolve_left (Real.rpow_pos_of_pos (hpos τ h n) k).ne'
  obtain ⟨m, u, hu, hu0, hev⟩ : ∃ (m : ℤ) (u : ℂ → E), AnalyticAt ℂ u 0 ∧ u 0 ≠ 0 ∧
      ∀ᶠ w in 𝓝[≠] (0 : ℂ), G (nome w) = (w - 0) ^ m • u w := by
    obtain ⟨u, h1, h2, h3⟩ :=
      (meromorphicOrderAt_ne_top_iff hg).mp fun e => hz (meromorphicOrderAt_eq_top_iff.mp e)
    exact ⟨_, u, h1, h2, h3⟩
  -- the leading coefficient at `0` controls the growth in `n`
  have lim (τ : ℂ) (h : 0 < τ.im) :
      Tendsto (fun n : ℕ => ‖τ + n‖ ^ (k + m) * ‖H (nome τ)‖) atTop (𝓝 ‖u 0‖) := by
    have h1 := (hu.continuousAt.tendsto.comp (tendsto_S_add_nat τ)).norm
    refine h1.congr' ?_
    filter_upwards [(tend τ h).eventually hev] with n hn
    have h2 := key τ h n
    rw [hn, sub_zero, norm_smul, norm_zpow, norm_div, norm_neg, norm_one] at h2
    have h3 := hpos τ h n
    simp only [Function.comp]
    rw [Real.rpow_add h3, Real.rpow_intCast, mul_right_comm, ← h2, one_div, inv_zpow,
      mul_right_comm, inv_mul_cancel₀ (zpow_pos h3 m).ne', one_mul]
  by_cases hH : ∀ τ : ℂ, 0 < τ.im → H (nome τ) = 0
  · exact Or.inl hH
  right
  push Not at hH
  obtain ⟨τ, h, hτ⟩ := hH
  have hkm : k + m = 0 := by
    have hHp : 0 < ‖H (nome τ)‖ := norm_pos_iff.mpr hτ
    rcases lt_trichotomy (k + m) 0 with hlt | he | hgt
    · have h1 : Tendsto (fun n : ℕ => ‖τ + n‖ ^ (k + m)) atTop (𝓝 0) := by
        have := (tendsto_rpow_neg_atTop (neg_pos.mpr hlt)).comp (tendsto_norm_add_nat τ)
        simpa [Function.comp_def] using this
      have h2 := h1.mul_const ‖H (nome τ)‖
      rw [zero_mul] at h2
      exact absurd (norm_eq_zero.mp (tendsto_nhds_unique (lim τ h) h2)) hu0
    · exact he
    · have h1 := ((tendsto_rpow_atTop hgt).comp (tendsto_norm_add_nat τ)).atTop_mul_const hHp
      exact absurd (lim τ h) (not_tendsto_nhds_of_tendsto_atTop h1 _)
  have hconst (σ : ℂ) (hs : 0 < σ.im) : ‖H (nome σ)‖ = ‖u 0‖ := by
    have := lim σ hs
    simp only [hkm, Real.rpow_zero, one_mul] at this
    exact tendsto_nhds_unique tendsto_const_nhds this
  -- `|G(nome w)| = |w|^(-k) |u 0|` on the upper half-plane is not periodic unless `k = 0`
  have hk : k = 0 := by
    have hp : 0 < ‖u 0‖ := norm_pos_iff.mpr hu0
    have val (w : ℂ) (hw : 0 < w.im) : ‖G (nome w)‖ = ‖-1 / w‖ ^ k * ‖u 0‖ := by
      have := law (-1 / w) (S_im_pos hw)
      rw [S_S] at this
      rw [this, norm_smul, hc _ (S_im_pos hw), hconst _ (S_im_pos hw)]
    have e1 := val I (by simp)
    have e2 := val (I + (1 : ℕ)) (by simp)
    rw [nome_add_nat, e1] at e2
    have e3 := mul_right_cancel₀ hp.ne' e2
    have n1 : ‖(-1 / I : ℂ)‖ = 1 := by simp
    have n2 : ‖(-1 / (I + (1 : ℕ)) : ℂ)‖ < 1 := by
      rw [norm_div, norm_neg, norm_one, div_lt_one (hpos I (by simp) 1)]
      have := Complex.sq_norm (I + (1 : ℕ))
      norm_num [normSq_apply] at this
      norm_num
      nlinarith [norm_nonneg (I + 1 : ℂ)]
    have n3 : 0 < ‖(-1 / (I + (1 : ℕ)) : ℂ)‖ := by
      rw [norm_div, norm_neg, norm_one]; exact one_div_pos.mpr (hpos I (by simp) 1)
    rw [n1, Real.one_rpow] at e3
    have e4 := congrArg Real.log e3
    rw [Real.log_one, Real.log_rpow n3, zero_eq_mul] at e4
    exact e4.resolve_right (Real.log_neg n3 n2).ne
  exact ⟨hk, _, hconst⟩

end QOU.Transcendental.QCalculus.ModularLaw
