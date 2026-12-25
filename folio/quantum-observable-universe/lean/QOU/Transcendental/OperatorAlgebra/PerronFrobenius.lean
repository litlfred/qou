import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Algebra.Order.Module.Defs
import Mathlib.Tactic.Module

/-!
# Perron and Frobenius for a strictly positive map of an ordered space

Let `V` be a finite-dimensional ordered real normed space with an order unit `e`, and `Ψ` a linear
map that sends each non-zero positive vector above a positive multiple of `e`. Then `Ψ` has a
positive eigenvector `T ≥ c e` with a positive eigenvalue, and every positive eigenvector for that
eigenvalue is a multiple of `T`.

Why it holds. On the compact set of pairs `(x, m)` with `x ≥ 0`, `‖x‖ = 1` and `Ψ x ≥ m x`, take one
with `m` largest. If `Ψ x ≠ m x`, then applying `Ψ` to `Ψ x - m x ≥ 0` gives a strict inequality
that allows a larger `m`. For uniqueness, subtract from a second eigenvector `S` the largest multiple
of `T` below it; strict positivity shows that the difference is zero.

Archimedean step: T3 `perronFrobenius`
-/

namespace QOU.OperatorAlgebra

/-- A strictly positive map has a positive eigenvector above a multiple of the order unit, unique up
to a scalar. -/
theorem perronFrobenius {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    [PartialOrder V] [IsOrderedAddMonoid V] [IsOrderedModule ℝ V] [OrderClosedTopology V] {e : V}
    (he : 0 ≤ e) (he0 : e ≠ 0) (hunit : ∀ x : V, 0 ≤ x → ∃ r : ℝ, 0 < r ∧ x ≤ r • e)
    (hnorm : ∀ x y : V, 0 ≤ x → x ≤ y → ‖x‖ ≤ ‖y‖) (Ψ : V →ₗ[ℝ] V)
    (hΨ : ∀ x, 0 ≤ x → x ≠ 0 → ∃ c : ℝ, 0 < c ∧ c • e ≤ Ψ x) :
    ∃ (μ c : ℝ) (T : V), 0 < μ ∧ 0 < c ∧ c • e ≤ T ∧ Ψ T = μ • T ∧
      ∀ S, 0 ≤ S → Ψ S = μ • S → ∃ t : ℝ, 0 ≤ t ∧ S = t • T := by
  have hc : Continuous Ψ := Ψ.continuous_of_finiteDimensional
  have hproper : ProperSpace V := FiniteDimensional.proper ℝ V
  obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ x, ‖Ψ x‖ ≤ M * ‖x‖ :=
    ⟨‖LinearMap.toContinuousLinearMap Ψ‖, (LinearMap.toContinuousLinearMap Ψ).le_opNorm⟩
  -- the pairs `(x, μ)` with `Ψ x ≥ μ x`
  let K : Set (V × ℝ) := {p | 0 ≤ p.1 ∧ ‖p.1‖ = 1 ∧ 0 ≤ p.2 ∧ p.2 • p.1 ≤ Ψ p.1}
  have hKb : K ⊆ Metric.closedBall 0 1 ×ˢ Set.Icc 0 M := by
    rintro ⟨x, μ⟩ ⟨h1, h2, h3, h4⟩
    refine ⟨by simp [h2], h3, ?_⟩
    have := hnorm _ _ (smul_nonneg h3 h1) h4
    rw [norm_smul, h2, Real.norm_of_nonneg h3, mul_one] at this
    simpa [h2] using this.trans (hM x)
  have hKc : IsClosed K := by
    refine (isClosed_le continuous_const continuous_fst).inter
      ((isClosed_eq (continuous_norm.comp continuous_fst) continuous_const).inter
        ((isClosed_le continuous_const continuous_snd).inter
          (isClosed_le (continuous_snd.smul continuous_fst) (hc.comp continuous_fst))))
  have hK : IsCompact K :=
    ((isCompact_closedBall _ _).prod isCompact_Icc).of_isClosed_subset hKc hKb
  have norm1 : ∀ x : V, x ≠ 0 → ‖(‖x‖⁻¹ : ℝ) • x‖ = 1 := fun x hx => by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hx)]
  have mem : ∀ x : V, ∀ μ : ℝ, 0 ≤ x → x ≠ 0 → 0 ≤ μ → μ • x ≤ Ψ x → ((‖x‖⁻¹ : ℝ) • x, μ) ∈ K := by
    intro x μ h1 h2 h3 h4
    refine ⟨smul_nonneg (by positivity) h1, norm1 x h2, h3, ?_⟩
    simp only [map_smul]
    rw [smul_comm]
    exact smul_le_smul_of_nonneg_left h4 (by positivity)
  have hKn : K.Nonempty := by
    obtain ⟨c, hc0, h⟩ := hΨ e he he0
    exact ⟨_, mem e 0 he he0 le_rfl (by rw [zero_smul]; exact (smul_nonneg hc0.le he).trans h)⟩
  obtain ⟨⟨x, μ⟩, ⟨hx0, hx1, hμ0, hxμ⟩, hmax⟩ := hK.exists_isMaxOn hKn continuous_snd.continuousOn
  have hxne : x ≠ 0 := fun h => by simp [h] at hx1
  -- the maximal pair is an eigenvector
  have hstep : ∀ y : V, 0 ≤ y → y ≠ 0 → ∀ c : ℝ, 0 < c → μ • y + c • e ≤ Ψ y → False := by
    intro y hy hy0 c hc0 h
    obtain ⟨r, hr, hyr⟩ := hunit y hy
    have h1 : (μ + c / r) • y ≤ Ψ y := by
      refine le_trans ?_ h
      rw [add_smul]
      refine add_le_add_right ?_ _
      calc (c / r) • y ≤ (c / r) • r • e := smul_le_smul_of_nonneg_left hyr (by positivity)
        _ = c • e := by rw [smul_smul, div_mul_cancel₀ _ hr.ne']
    have := hmax (mem y (μ + c / r) hy hy0 (by positivity) h1)
    have h2 : 0 < c / r := by positivity
    simp only [Set.mem_setOf_eq] at this
    linarith
  obtain ⟨c₁, hc₁, hce⟩ := hΨ x hx0 hxne
  have hΨx : 0 ≤ Ψ x := (smul_nonneg hc₁.le he).trans hce
  have hΨx0 : Ψ x ≠ 0 := by
    intro h
    rw [h] at hce
    have h1 : c₁ • e = 0 := le_antisymm hce (smul_nonneg hc₁.le he)
    exact he0 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_left hc₁.ne')
  have heig : Ψ x = μ • x := by
    by_contra hne
    obtain ⟨c, hc0, h⟩ := hΨ (Ψ x - μ • x) (sub_nonneg.2 hxμ) (sub_ne_zero.2 hne)
    refine hstep (Ψ x) hΨx hΨx0 c hc0 ?_
    rw [map_sub, map_smul] at h
    rw [add_comm]
    exact le_sub_iff_add_le.1 h
  have hμ : 0 < μ := lt_of_le_of_ne hμ0 fun h => hΨx0 (by rw [heig, ← h, zero_smul])
  have hxc : (μ⁻¹ * c₁) • e ≤ x := by
    have := smul_le_smul_of_nonneg_left (heig ▸ hce) (inv_nonneg.2 hμ0)
    rwa [smul_smul, smul_smul, inv_mul_cancel₀ hμ.ne', one_smul] at this
  refine ⟨μ, μ⁻¹ * c₁, x, hμ, by positivity, hxc, heig, fun S hS hSe => ?_⟩
  -- uniqueness: the largest multiple of `x` below `S`
  let J : Set ℝ := {t | 0 ≤ t ∧ t • x ≤ S}
  have hJ : IsCompact J := by
    refine isCompact_Icc.of_isClosed_subset (s := Set.Icc 0 ‖S‖) ((isClosed_le continuous_const
      continuous_id).inter (isClosed_le (continuous_id.smul continuous_const) continuous_const)) ?_
    rintro t ⟨h1, h2⟩
    have := hnorm _ _ (smul_nonneg h1 hx0) h2
    rw [norm_smul, hx1, Real.norm_of_nonneg h1, mul_one] at this
    exact ⟨h1, this⟩
  obtain ⟨t, ⟨ht0, htS⟩, htmax⟩ := hJ.exists_isMaxOn ⟨0, le_rfl, by simpa using hS⟩
    continuous_id.continuousOn
  refine ⟨t, ht0, ?_⟩
  by_contra hne
  obtain ⟨c, hc0, h⟩ := hΨ (S - t • x) (sub_nonneg.2 htS) (sub_ne_zero.2 hne)
  obtain ⟨r, hr, hxr⟩ := hunit x hx0
  have h1 : (c / r / μ) • x ≤ S - t • x := by
    have h2 : (c / r) • x ≤ μ • (S - t • x) := by
      calc (c / r) • x ≤ (c / r) • r • e := smul_le_smul_of_nonneg_left hxr (by positivity)
        _ = c • e := by rw [smul_smul, div_mul_cancel₀ _ hr.ne']
        _ ≤ _ := h
        _ = _ := by rw [map_sub, map_smul, heig, hSe]; module
    have := smul_le_smul_of_nonneg_left h2 (inv_nonneg.2 hμ0)
    rwa [smul_smul, smul_smul, inv_mul_cancel₀ hμ.ne', one_smul, mul_comm, ← div_eq_mul_inv] at this
  have h3 := htmax (show t + c / r / μ ∈ J from ⟨by positivity, by
    rw [add_smul, add_comm]; exact le_sub_iff_add_le.1 h1⟩)
  have h4 : 0 < c / r / μ := by positivity
  simp only [Set.mem_setOf_eq, id] at h3
  linarith

end QOU.OperatorAlgebra
