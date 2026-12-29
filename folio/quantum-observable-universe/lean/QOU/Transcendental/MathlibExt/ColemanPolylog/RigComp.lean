/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvTendsto
import QOU.Transcendental.MathlibExt.ColemanPolylog.GaussPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumPowSeries

/-!
# Composition of rigid functions

Archimedean step: T3 `Rig.comp`

Expand every power of `t` and exchange the two sums. The Gauss bound of `t^k` is the `k`-th power of
that of `t`, so the double family tends to `0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- If `T` is given on the disc of radius `r` by a series `t` whose Gauss norm in every smaller
radius is below `ρ`, and `F` is rigid on the disc of radius `ρ`, then `F ∘ T` is rigid on the disc
of radius `r`. -/
theorem Rig.comp {r ρ : ℝ} {F T : K → K} (hF : Rig ρ F) {t : ℕ → K}
    (ht : ∀ s, 0 < s → s < r → ∃ τ, 0 < τ ∧ τ < ρ ∧ ∀ j, ‖t j‖ * s ^ j ≤ τ)
    (hT : ∀ x, ‖x‖ < r → HasSum (fun j => t j * x ^ j) (T x)) : Rig r fun x => F (T x) := by
  obtain ⟨a, ha, hF⟩ := hF
  have key (s : ℝ) (h0 : 0 < s) (hs : s < r) (j : ℕ) :
      Summable fun k => a k * PowerSeries.coeff j ((PowerSeries.mk t) ^ k) := by
    obtain ⟨τ, hτ0, hτ, ht⟩ := ht s h0 hs
    refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
    rw [Nat.cofinite_eq_atTop]
    have h1 := (ha.tendsto hτ0.le hτ).mul_const (s ^ j)⁻¹
    rw [zero_mul] at h1
    refine squeeze_zero_norm (fun k => ?_) h1
    rw [norm_mul, mul_assoc]
    gcongr
    rw [← div_eq_mul_inv, le_div_iff₀ (by positivity)]
    exact gauss_pow h0 hτ0.le (by simpa using ht) k j
  refine ⟨fun j => ∑' k, a k * PowerSeries.coeff j ((PowerSeries.mk t) ^ k), fun s h0 hs => ?_,
      fun x hx => ?_⟩
  · obtain ⟨τ, hτ0, hτ, ht⟩ := ht s h0 hs
    obtain ⟨C, hC0, hC⟩ := ha.bound hτ0 hτ
    refine ⟨C, fun j => ?_⟩
    rw [← le_div_iff₀ (by positivity)]
    refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun k => ?_
    rw [le_div_iff₀ (by positivity), norm_mul, mul_assoc]
    refine le_trans ?_ (hC k)
    gcongr
    exact gauss_pow h0 hτ0.le (by simpa using ht) k j
  · obtain ⟨s, h1, h2⟩ := exists_between hx
    have h0 : 0 < s := (norm_nonneg x).trans_lt h1
    obtain ⟨τ, hτ0, hτ, htb⟩ := ht s h0 h2
    have hS : Summable fun q : ℕ × ℕ => a q.1 * PowerSeries.coeff q.2 ((PowerSeries.mk t) ^ q.1) *
        x ^ q.2 := by
      refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
      have e1 : Tendsto (fun k => ‖a k‖ * τ ^ k) cofinite (𝓝 0) := by
        rw [Nat.cofinite_eq_atTop]; exact ha.tendsto hτ0.le hτ
      have e2 : Tendsto (fun j : ℕ => (‖x‖ / s) ^ j) cofinite (𝓝 0) := by
        rw [Nat.cofinite_eq_atTop]
        exact tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) ((div_lt_one h0).2 h1)
      refine squeeze_zero_norm (fun q => ?_) (tendsto_mul_cofinite_nhds_zero e1 e2)
      have := gauss_pow h0 hτ0.le (f := PowerSeries.mk t) (by simpa using htb) q.1 q.2
      calc _ = ‖a q.1‖ * (‖PowerSeries.coeff q.2 ((PowerSeries.mk t) ^ q.1)‖ * s ^ q.2) *
            (‖x‖ / s) ^ q.2 := by
            rw [norm_mul, norm_mul, norm_pow, div_pow]; field_simp
        _ ≤ _ := by gcongr
    have hTx : ‖T x‖ < ρ := by
      refine lt_of_le_of_lt ?_ hτ
      rw [← (hT x hx).tsum_eq]
      refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg hτ0.le fun j => ?_
      rw [norm_mul, norm_pow]
      refine le_trans ?_ (htb j)
      gcongr
    have hV : HasSum (fun k => a k * T x ^ k) (∑' q : ℕ × ℕ,
        a q.1 * PowerSeries.coeff q.2 ((PowerSeries.mk t) ^ q.1) * x ^ q.2) := by
      refine hS.hasSum.prod_fiberwise fun k => ?_
      simpa [mul_assoc] using
        (hasSum_pow_series (f := PowerSeries.mk t) (by simpa using hT x hx) k).mul_left (a k)
    show HasSum _ (F (T x))
    rw [(hF _ hTx).unique hV]
    have hS' := (Equiv.prodComm ℕ ℕ).hasSum_iff.2 hS.hasSum
    refine hS'.prod_fiberwise fun j => ?_
    exact (key s h0 h2 j).hasSum.mul_right (x ^ j)

end MathlibExt.ColemanPolylog
