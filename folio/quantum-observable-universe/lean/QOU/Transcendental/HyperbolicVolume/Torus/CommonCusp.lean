import QOU.Transcendental.HyperbolicVolume.Torus.VerticalLine
import QOU.Transcendental.HyperbolicVolume.Torus.ShortTranslation
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Isometry
import QOU.Transcendental.MathlibExt.TwoTranslations
import QOU.Transcendental.MathlibExt.CuspSmearing.ShortElement
import QOU.Core.HyperbolicVolume.SL2Conjugacy

/-!
# Two independent commuting elements fix a common cusp

Let `Γ` act freely and discretely on `H³` through `SL₂(ℂ)`, with a system of cusps. Let `α` and `β` be commuting
elements such that `α ^ m * β ^ n = 1` only for `m = n = 0`. Then `α` and `β` fix a common cusp.

**Why.** If the trace of `α` is not `±2`, then `α` has an axis, and `β` commutes with `α`, so both translate this axis.
Two translations of one line in a discrete group satisfy a relation, a contradiction. So the trace is `±2`, and `α²` is
conjugate to a translation. It moves some points by arbitrarily small distances, so it fixes a cusp `c`. Now `α` and `β`
commute with `α²`, so `α²` also fixes the cusps `α c` and `β c`. Only `1` fixes two cusps.

Archimedean step: T3 CuspSystem.exists_common_cusp
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MathlibExt.CuspChains MathlibExt.TwoTranslations

/-- **Two independent commuting elements fix a common cusp.** -/
theorem CuspSystem.exists_common_cusp {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ →* SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    (hfin : ∀ (y : H3) (r : ℝ), {g : Γ | dist y (g • y) ≤ r}.Finite) {α β : Γ} (hc : α * β = β * α)
    (hind : ∀ m n : ℤ, α ^ m * β ^ n = 1 → m = 0 ∧ n = 0) : ∃ c : S, α • c = c ∧ β • c = c := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  obtain ⟨H, -, h2⟩ := h.toHoro
  have hα2 : α ^ 2 ≠ 1 := fun e => two_ne_zero (hind 2 0 (by
    rw [zpow_zero, mul_one]; exact_mod_cast e)).1
  by_cases ht : trE (ent (φ α)) ^ 2 = 4
  · -- the square is conjugate to a translation
    have ht2 : trE (ent (φ (α ^ 2))) = 2 := by
      have hd := det_SL (φ α)
      rw [map_pow, sq, trE, ent_mul, e00_mul, e11_mul]
      rw [trE] at ht
      linear_combination ht - 2 * hd
    have hne : φ (α ^ 2) ≠ 1 := fun e => hα2 (hfree _ basePt (by rw [← h.act, e, smulH_one]))
    obtain ⟨k, b, -, e⟩ := exists_conj_Tm ht2 hne
    obtain ⟨c, hcu⟩ := H.exists_fix_of_short hfin hfree hα2 fun ε hε => by
      obtain ⟨p, hp⟩ := exists_dist_transH_lt b hε
      refine ⟨smulH k p, ?_⟩
      have e1 : α ^ 2 • smulH k p = smulH k (transH b p) := by
        rw [← h.act, ← smulH_Tm, ← e, ← smulH_mul, ← smulH_mul]; congr 1; group
      rwa [e1, dist_smulH]
    have key : ∀ g : Γ, α ^ 2 * g = g * α ^ 2 → g • c = c := fun g hg => by
      by_contra hne'
      exact hα2 (h2 hfree (α ^ 2) c (g • c) (Ne.symm hne') hcu (by rw [smul_smul, hg, mul_smul, hcu]))
    exact ⟨c, key α (by group), key β (by rw [sq, mul_assoc, hc, ← mul_assoc, hc, mul_assoc])⟩
  · -- both elements translate the axis
    exfalso
    obtain ⟨k, l, hl, e, el⟩ := exists_conj_Dm ht
    have hl' : l - l⁻¹ ≠ 0 := fun h0 => sub_ne_zero.2 ht (by rw [← el, h0]; ring)
    have hcu : Dm l hl * (k⁻¹ * φ β * k) = k⁻¹ * φ β * k * Dm l hl := by
      rw [← e]
      calc _ = k⁻¹ * (φ α * φ β) * k := by group
        _ = k⁻¹ * (φ β * φ α) * k := by rw [← map_mul, hc, map_mul]
        _ = _ := by group
    obtain ⟨u, hu⟩ : ∃ u, u = k⁻¹ * φ β * k := ⟨_, rfl⟩
    rw [← hu] at hcu
    obtain ⟨-, h3, h4⟩ := (mul_comm_iff _ _).1 hcu
    have h3 : (l - l⁻¹) * e01 (ent u) = 0 * _ := h3
    have h4 : (l - l⁻¹) * e10 (ent u) = 0 * _ := h4
    rw [zero_mul] at h3 h4
    have h3 := (mul_eq_zero.1 h3).resolve_left hl'
    have h4 := (mul_eq_zero.1 h4).resolve_left hl'
    have hd := det_SL u
    rw [h3, zero_mul, sub_zero] at hd
    have ha : e00 (ent u) ≠ 0 := left_ne_zero_of_mul_eq_one hd
    have hu' : u = Dm (e00 (ent u)) ha := SL_ext rfl h3 h4 (eq_inv_of_mul_eq_one_right hd)
    have hline : ∀ (g : Γ) (a : ℂ) (ha : a ≠ 0), k⁻¹ * φ g * k = Dm a ha → ∀ x,
        g • smulH k (vline x) = smulH k (vline (x + 2 * Real.log ‖a‖)) := fun g a ha e x => by
      have e1 : smulH (Dm a ha) (vline x) = vline (x + 2 * Real.log ‖a‖) := by
        rw [smulH_Dm']
        refine H3.ext (mul_zero _) ?_
        show ‖a‖ ^ 2 * Real.exp x = Real.exp (x + 2 * Real.log ‖a‖)
        rw [Real.exp_add, two_mul, Real.exp_add, Real.exp_log (norm_pos_iff.2 ha)]; ring
      rw [← e1, ← e, ← h.act, ← smulH_mul, ← smulH_mul]; congr 1; group
    obtain ⟨m, n, hmn, e1⟩ := exists_zpow_mul_zpow_eq_one (V := fun x => smulH k (vline x))
      (fun x y => by rw [dist_smulH, dist_vline]) (hfin _) (hline α l hl e) (hline β _ ha (hu ▸ hu'))
    exact hmn (hind m n e1)

end QOU.HyperbolicVolume
