import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.Cofinite
import Mathlib.Tactic.Linarith

/-!
# The maximum principle on a lattice

The largest value of a harmonic function that vanishes at infinity spreads along a step, so to
infinitely many points, unless it is `0`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 eq_of_laplacian_eq
-/

set_option autoImplicit false

namespace LatticeGreen

open Set Filter Topology

variable {ι : Type*}

/-- **Uniqueness.** Two functions with the same discrete Laplacian that vanish at infinity
agree, as soon as some nonzero step has positive weight. -/
theorem eq_of_laplacian_eq {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    {a : ι → ℤ} (haS : a ∈ S) (ha : 0 < w a) (ha0 : a ≠ 0) {F G : (ι → ℤ) → ℝ}
    (hF : Tendsto F cofinite (𝓝 0)) (hG : Tendsto G cofinite (𝓝 0))
    (h : ∀ v, ∑ e ∈ S, w e * (F v - F (v + e)) = ∑ e ∈ S, w e * (G v - G (v + e))) : F = G := by
  suffices key : ∀ u : (ι → ℤ) → ℝ, Tendsto u cofinite (𝓝 0) →
      (∀ v, ∑ e ∈ S, w e * (u v - u (v + e)) = 0) → ∀ v, u v ≤ 0 by
    have h1 : ∀ v, ∑ e ∈ S, w e * ((F v - G v) - (F (v + e) - G (v + e))) = 0 := fun v => by
      rw [← sub_eq_zero.2 (h v), ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun e _ => by ring
    have h2 : ∀ v, ∑ e ∈ S, w e * ((G v - F v) - (G (v + e) - F (v + e))) = 0 := fun v => by
      rw [← sub_eq_zero.2 (h v).symm, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun e _ => by ring
    funext v
    have a1 := key (fun v => F v - G v) (by simpa using hF.sub hG) h1 v
    have a2 := key (fun v => G v - F v) (by simpa using hG.sub hF) h2 v
    linarith
  intro u hu hh v₁
  by_contra hv₁
  push_neg at hv₁
  -- the maximum is attained, at `v₀`
  have hfin : {v | u v₁ ≤ u v}.Finite := by
    have := hu.eventually_lt_const hv₁
    simpa [eventually_cofinite] using this
  obtain ⟨v₀, hv₀, hmax⟩ := hfin.exists_maximalFor u _ ⟨v₁, le_refl (u v₁)⟩
  have hmax' : ∀ v, u v ≤ u v₀ := fun v => by
    by_contra hlt
    push_neg at hlt
    exact absurd (hmax (show u v₁ ≤ u v from (show u v₁ ≤ u v₀ from hv₀).trans hlt.le) hlt.le) hlt.not_ge
  -- and it spreads along the step `a`
  have hstep : ∀ v, u v = u v₀ → u (v + a) = u v₀ := fun v hv => by
    have hz := (Finset.sum_eq_zero_iff_of_nonneg fun e he => mul_nonneg (hw e he)
      (by rw [hv]; exact sub_nonneg.2 (hmax' _))).1 (hh v) a haS
    have := (mul_eq_zero.1 hz).resolve_left ha.ne'
    linarith
  have hall : ∀ n : ℕ, u (v₀ + n • a) = u v₀ := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [succ_nsmul, ← add_assoc]; exact hstep _ ih
  refine (Set.infinite_of_injective_forall_mem (f := fun n : ℕ => v₀ + n • a) ?_ fun n => ?_) hfin
  · intro m n hmn
    obtain ⟨j, hj⟩ := Function.ne_iff.1 ha0
    have := congrFun (add_left_cancel hmn) j
    simp only [Pi.smul_apply, nsmul_eq_mul] at this
    exact_mod_cast mul_right_cancel₀ hj this
  · change u v₁ ≤ u (v₀ + n • a)
    rw [hall]; exact hv₀

end LatticeGreen
