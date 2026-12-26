/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.AnnulusConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsSplit
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtOneShape
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSubFrob
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchRig
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormPowSubOneLt
import QOU.Transcendental.MathlibExt.ColemanPolylog.OneLtNormInvPowPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigExistsDiv
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigExistsPrim
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigInvAdd
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSub

/-!
# The recursion step on the disc of one

Archimedean step: T3 `exists_one_step`

Integrate the rigid part. The Frobenius defect has derivative zero on the annulus `1/R < ‖x‖ < 1`,
hence is constant there, and a constant added to `g₁` removes it because `p^{-(m+2)} ≠ 1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- From the rigid part `g` of index `m` one gets a rigid part `g₁` of index `m + 1`, with the
differential equation and the Frobenius equation. -/
theorem exists_one_step (hl : IsLogBranch log) (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N)
    {R : ℝ} (hR : 1 < R) (hx₀ : ∃ x₀ : K, x₀ ≠ 0 ∧ ‖x₀‖ < 1 ∧ ‖x₀⁻¹‖ < R)
    {G : ℕ → K → K} (hG : ∀ n, Rig R (G n))
    (hd : ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
        HasDerivAt (fun z => G (n + 1) (1 - z)⁻¹) (G n (1 - z)⁻¹ / z) z)
    (hlog : ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → z ^ p ≠ 1 ∧
      - log (1 - z) + (p : K)⁻¹ * log (1 - z ^ p) = G 1 (1 - z)⁻¹)
    (m : ℕ) {g : K → K} (hg : Rig 1 g)
    (hF : ∀ x, x ≠ 0 → ‖x‖ < 1 → ‖x⁻¹‖ < R → oneShape log m g x -
      ((p : K) ^ (m + 1))⁻¹ * oneShape log m g ((1 + x) ^ p - 1) = G (m + 1) (-x⁻¹)) :
    ∃ g' : K → K, (Rig 1 g' ∧ ∀ x, x ≠ 0 → ‖x‖ < 1 → ‖x⁻¹‖ < R → oneShape log (m + 1) g' x -
      ((p : K) ^ (m + 1 + 1))⁻¹ * oneShape log (m + 1) g' ((1 + x) ^ p - 1) =
        G (m + 1 + 1) (-x⁻¹)) ∧
      ∀ x, x ≠ 0 → ‖x‖ < 1 →
        HasDerivAt (oneShape log (m + 1) g') (oneShape log m g x / (1 + x)) x := by
  haveI := charZero_of_padic p K
  have hpK : (p : K) ≠ 0 := natCast_p_ne_zero
  have hfac : ((m + 1).factorial : K) ≠ 0 := by exact_mod_cast (m + 1).factorial_ne_zero
  -- the primitive
  have hinv : Rig 1 fun x : K => (1 + x)⁻¹ := by
    simpa using rig_inv_add (K := K) one_ne_zero
  have hℓ : Rig 1 fun x : K => log (1 + x) ^ (m + 1) / ((m + 1).factorial : K) :=
    (((hl.rig p).pow (m + 1)).smul ((m + 1).factorial : K)⁻¹).congr fun x _ => by
      rw [div_eq_mul_inv, mul_comm]
  obtain ⟨q, hq, hq'⟩ := hℓ.exists_div (by simp [hl.one])
  obtain ⟨g₁, hg₁, -, hg₁'⟩ := ((hg.mul hinv).add hq).exists_prim p
  have hD (c : K) (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) :
      HasDerivAt (oneShape log (m + 1) fun x => g₁ x + c) (oneShape log m g x / (1 + x)) x := by
    refine hasDerivAt_oneShape p hl m h0 hx ?_
    rw [hq' x hx, mul_div_cancel_left₀ _ h0]
    exact (hg₁' x hx).add_const c
  set Λ := oneShape log (m + 1) g₁ with hΛ
  have hDΛ (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) :
      HasDerivAt Λ (oneShape log m g x / (1 + x)) x := by simpa using hD 0 x h0 hx
  set t : K := ((p : K) ^ (m + 1 + 1))⁻¹ with ht
  -- basic facts on the annulus
  have hz (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) (hxR : ‖x⁻¹‖ < R) :
      (1 - (1 + x))⁻¹ = -x⁻¹ ∧ ‖(1 - (1 + x))⁻¹‖ < R ∧ 1 + x ≠ 1 ∧ (1 + x) ^ p - 1 ≠ 0 := by
    have e : (1 - (1 + x))⁻¹ = -x⁻¹ := by rw [sub_add_cancel_left, inv_neg]
    have h1 : ‖(1 - (1 + x))⁻¹‖ < R := by rwa [e, norm_neg]
    have h2 : 1 + x ≠ 1 := by simpa using h0
    exact ⟨e, h1, h2, sub_ne_zero.2 (hlog _ h1 h2).1⟩
  -- splitting
  have hGneg (n : ℕ) : Rig R fun y => G n (-y) :=
    ((hG n).comp_affine 0 (-1) (by simp; linarith) (by simp)).congr fun y _ => by simp
  obtain ⟨α₁, β₁, hα₁, hβ₁, hs⟩ := exists_split hR hℓ (hGneg 1)
  have hpow : Rig 1 fun x => g₁ ((1 + x) ^ p - 1) := hg₁.comp_pow (a := 1) (by simp) p (by simp)
  set α : K → K := fun x => t * g₁ ((1 + x) ^ p - 1) - (α₁ x + g₁ x) with hα
  set β : K → K := fun y => G (m + 1 + 1) (-y) - β₁ y with hβ
  have hE (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) (hxR : ‖x⁻¹‖ < R) :
      α x + β x⁻¹ = G (m + 1 + 1) (-x⁻¹) - (Λ x - t * Λ ((1 + x) ^ p - 1)) := by
    obtain ⟨e, h1, h2, h3⟩ := hz x h0 hx hxR
    have h4 := (hlog _ h1 h2).2
    rw [e] at h4
    have h5 := hs x h0 hx hxR
    have e1 : (1 : K) - (1 + x) = -x := by ring
    have e2 : -((1 + x) ^ p - 1) = 1 - (1 + x) ^ p := by ring
    have e3 : (1 : K) + ((1 + x) ^ p - 1) = (1 + x) ^ p := by ring
    rw [e1] at h4
    simp only [hα, hβ, hΛ, oneShape, e2, e3, hl.pow (one_add_ne_zero hx)]
    have e4 : t * (p : K) ^ (m + 1) = (p : K)⁻¹ := by rw [ht]; field_simp; ring
    rw [mul_pow]
    linear_combination h5 + (log (1 + x) ^ (m + 1) / ((m + 1).factorial : K)) * h4 +
      (log (1 + x) ^ (m + 1) / ((m + 1).factorial : K)) * log (1 - (1 + x) ^ p) * e4
  obtain ⟨x₀, hx0, hx1, hx2⟩ := hx₀
  have hder (x : K) (hx : ‖x‖ = ‖x₀‖) : HasDerivAt (fun x => α x + β x⁻¹) 0 x := by
    have h0 : x ≠ 0 := norm_ne_zero_iff.1 (by rw [hx]; exact norm_ne_zero_iff.2 hx0)
    have h1 : ‖x‖ < 1 := by rwa [hx]
    have hxR : ‖x⁻¹‖ < R := by rwa [norm_inv, hx, ← norm_inv]
    obtain ⟨e, h2, h3, h4⟩ := hz x h0 h1 hxR
    have h5 : ‖(1 + x) ^ p - 1‖ < 1 := norm_pow_sub_one_lt h1 p
    have hM (y : K) (hy0 : y ≠ 0) (hy : ‖y‖ < 1) (z : K) (hzy : z = 1 + y) :
        HasDerivAt (fun z => Λ (z - 1)) (oneShape log m g (z - 1) / z) z := by
      subst hzy
      have h6 := hDΛ y hy0 hy
      have h7 := HasDerivAt.comp (h₂ := Λ) (h := fun z : K => z - 1) (1 + y)
        (show HasDerivAt Λ (oneShape log m g y / (1 + y)) (1 + y - 1) by
          rw [add_sub_cancel_left]; exact h6) ((hasDerivAt_id (1 + y)).sub_const 1)
      rw [mul_one] at h7
      rw [add_sub_cancel_left]; exact h7
    have h8 := (hd (m + 1) (1 + x) h2 (one_add_ne_zero h1) h3).sub
      (hasDerivAt_sub_frob hpK hp.out.ne_zero (m + 1) (one_add_ne_zero h1) (hM x h0 h1 _ rfl)
        (hM _ h4 h5 ((1 + x) ^ p) (by ring)))
    rw [add_sub_cancel_left, hF x h0 h1 hxR, e, sub_self] at h8
    have h9 := HasDerivAt.comp (h₂ := (fun z => G (m + 1 + 1) (1 - z)⁻¹) - fun z =>
      Λ (z - 1) - ((p : K) ^ (m + 1 + 1))⁻¹ * Λ (z ^ p - 1)) (h := fun x : K => 1 + x) x h8
        ((hasDerivAt_id x).const_add 1)
    rw [zero_mul] at h9
    refine h9.congr_of_eventuallyEq ?_
    filter_upwards [Metric.ball_mem_nhds x (norm_pos_iff.2 h0)] with w hw
    have hw : ‖w‖ = ‖x‖ := norm_eq_of_sub_lt (by simpa [dist_eq_norm] using hw)
    have hw0 : w ≠ 0 := norm_ne_zero_iff.1 (by rw [hw]; exact norm_ne_zero_iff.2 h0)
    have hwR : ‖w⁻¹‖ < R := by rwa [norm_inv, hw, ← norm_inv]
    show α w + β w⁻¹ = G (m + 1 + 1) (1 - (1 + w))⁻¹ - (Λ (1 + w - 1) - t * Λ ((1 + w) ^ p - 1))
    rw [hE w hw0 (by rwa [hw]) hwR, (hz w hw0 (by rwa [hw]) hwR).1, add_sub_cancel_left]
  have hc : (∀ x, ‖x‖ < 1 → α x = α 0) ∧ ∀ y, ‖y‖ < R → β y = β 0 :=
      annulus_const p hζ (R := R) ((hpow.smul t).sub (hα₁.add hg₁))
    ((hGneg (m + 1 + 1)).sub hβ₁) hx0 hx1 hx2 hder
  have ht1 : 1 - t ≠ 0 := by
    rw [sub_ne_zero]
    have := one_lt_norm_inv_pow_pow (p := p) (K := K) (m + 1) 1 le_rfl
    rw [pow_one] at this
    intro h
    exact absurd this (by rw [← ht, ← h, norm_one]; exact lt_irrefl _)
  set c : K := (α 0 + β 0) / (1 - t) with hcdef
  refine ⟨fun x => g₁ x + c, ⟨hg₁.add (rig_const 1 c), fun x h0 hx hxR => ?_⟩, hD c⟩
  have h1 : α x + β x⁻¹ = α 0 + β 0 := by rw [hc.1 x hx, hc.2 _ hxR]
  rw [hE x h0 hx hxR] at h1
  have e (y : K) : oneShape log (m + 1) (fun x => g₁ x + c) y = Λ y + c := by
    simp only [hΛ, oneShape]; ring
  rw [e, e]
  have h2 : c * (1 - t) = α 0 + β 0 := by rw [hcdef]; field_simp
  linear_combination -h1 + h2

end MathlibExt.ColemanPolylog
