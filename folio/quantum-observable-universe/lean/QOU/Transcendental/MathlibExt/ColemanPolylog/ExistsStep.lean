/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvAdd
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvMono
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSmul
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsMahlerSeries
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSubFrob
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesHasDerivAt
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesMapZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompAffine
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigEqConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigExistsDiv
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigExistsPrim

/-!
# The recursion step for the Frobenius combination

Archimedean step: T3 `exists_step`

`G` vanishes at `u = 0` and `u = 1`, so the quotient is rigid and has a primitive. The primitive and
the function of index `n + 1` have the same derivative on the disc `‖u - 1‖ < 1`. The Mahler series
shows that the primitive takes the right value at `z = 0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology PadicInt fwdDiff MathlibExt.PadicPolylog

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- Let `G` be rigid in `u = 1 / (1 - z)` on the disc of radius `R > 1`, with `G 0 = 0`, equal to
`S_n(z) - p^{-n} S_n(z^p)` for `‖z‖ < 1`. Then there is such a `G'` for `n + 1`, and `G' = ∫ G du /
(u (u - 1))`. -/
theorem exists_step {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) {R : ℝ} (hR : 1 < R) (n : ℕ)
    {G : K → K} (hG : Rig R G) (h0 : G 0 = 0)
    (hS : ∀ z, ‖z‖ < 1 →
      G (1 - z)⁻¹ = S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p)) :
    ∃ G' : K → K, (Rig R G' ∧ G' 0 = 0 ∧ ∀ z, ‖z‖ < 1 →
      G' (1 - z)⁻¹ = S (n + 1) z - ((p : K) ^ (n + 1))⁻¹ * S (n + 1) (z ^ p)) ∧
      ∀ u, ‖u‖ < R → u ≠ 0 → u ≠ 1 → HasDerivAt G' (G u / (u * (u - 1))) u := by
  have hp0 := hp.out.ne_zero
  have hpK : (p : K) ≠ 0 := natCast_p_ne_zero
  -- division by `u (u - 1)`
  obtain ⟨A, hA, hGA⟩ := hG.exists_div h0
  have hG1 : G 1 = 0 := by simpa [hS₀.map_zero, hp0] using hS 0 (by simp)
  have hA1 : A 1 = 0 := by simpa [hG1] using (hGA 1 (by simpa using hR)).symm
  have hB := hA.comp_affine (r := R) 1 1 (by simpa using hR) (by simp)
  obtain ⟨C, hC, hBC⟩ := hB.exists_div (by simpa using hA1)
  have hH := hC.comp_affine (r := R) (-1) 1 (by simpa using hR) (by simp)
  have hGH (u : K) (hu : ‖u‖ < R) : G u = u * (u - 1) * C (-1 + 1 * u) := by
    have h1 : ‖-1 + 1 * u‖ < R := by
      refine (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt (by simpa using hR) ?_)
      simpa using hu
    have h2 := hBC _ h1
    have e : (1 : K) + 1 * (-1 + 1 * u) = u := by ring
    rw [e] at h2
    rw [hGA u hu, h2]; ring
  obtain ⟨G', hG', hG'0, hd⟩ := hH.exists_prim p
  have hd' (u : K) (hu : ‖u‖ < R) (h0 : u ≠ 0) (h1 : u ≠ 1) :
      HasDerivAt G' (G u / (u * (u - 1))) u := by
    have := sub_ne_zero.2 h1
    rw [hGH u hu, mul_div_cancel_left₀ _ (mul_ne_zero h0 this)]
    exact hd u hu
  refine ⟨G', ⟨hG', hG'0, ?_⟩, hd'⟩
  -- comparison with the Mahler series near `z = 0`
  obtain ⟨a, ha0, ha⟩ := exists_mahler_series hS₀ (p := p) (K := K) (n + 1)
  obtain ⟨e, he, hE⟩ := hG'.comp_affine (r := R) 1 1 (by simpa using hR) (by simp)
  set b : ℕ → K := fun j => if j = 0 then 0 else a (j - 1) with hb
  have hb0 : Tendsto b atTop (𝓝 0) := by
    refine (tendsto_add_atTop_iff_nat 1).1 ?_
    simpa [hb] using ha0
  have hM (v : K) (hv : ‖v‖ ≤ 1) : HasSum (fun j => (a j + b j) * v ^ j)
      ((1 + v) * ∑' j, a j * v ^ j) := by
    have h3 : Summable fun k => a k * v ^ k :=
      summable_of_bounded ha0 fun k => by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg v) hv
    have h4 : HasSum (fun k => b k * v ^ k) (v * ∑' k, a k * v ^ k) := by
      rw [← hasSum_nat_add_iff' 1]
      simp only [hb, range_one, sum_singleton, if_pos, zero_mul, sub_zero]
      convert h3.hasSum.mul_left v using 1
      funext k
      simp only [Nat.add_eq_zero, one_ne_zero, and_false, if_false, Nat.add_sub_cancel]; ring
    convert h3.hasSum.add h4 using 1
    · funext k; ring
    · ring
  have hbd : Conv 1 (fun j => a j + b j) := by
    intro s h0 hs
    obtain ⟨C, hC⟩ := (ha0.add hb0).norm.bddAbove_range
    refine ⟨C, fun j => ?_⟩
    have h1 : ‖a j + b j‖ ≤ C := hC ⟨j, rfl⟩
    calc _ ≤ ‖a j + b j‖ * 1 := by gcongr; exact pow_le_one₀ h0.le hs.le
      _ ≤ C := by rwa [mul_one]
  -- the values on the disc `‖v‖ < 1`
  have hzv (v : K) (hv : ‖v‖ < 1) : (1 + v) ≠ 0 ∧ ‖v * (1 + v)⁻¹‖ < 1 ∧
      (1 - v * (1 + v)⁻¹)⁻¹ = 1 + v := by
    have h1 : ‖1 + v‖ = 1 := by
      rw [norm_eq_of_sub_lt (y := (1 : K)) (by simpa using hv), norm_one]
    have h0 : 1 + v ≠ 0 := norm_ne_zero_iff.1 (by rw [h1]; exact one_ne_zero)
    refine ⟨h0, by rwa [norm_mul, norm_inv, h1, inv_one, mul_one], ?_⟩
    have : 1 - v * (1 + v)⁻¹ = (1 + v)⁻¹ := by field_simp; ring
    rw [this, inv_inv]
  set Φ : K → K := fun z => S (n + 1) z - ((p : K) ^ (n + 1))⁻¹ * S (n + 1) (z ^ p)
    with hΦ
  have hval (v : K) (hv : ‖v‖ < 1) :
      (1 + v) * ∑' j, a j * v ^ j = Φ (v * (1 + v)⁻¹) := by
    obtain ⟨h0, h1, h2⟩ := hzv v hv
    have h3 := ha _ h1
    rw [h2, add_sub_cancel_left] at h3
    rw [← (hM v hv.le).tsum_eq, (hM v hv.le).tsum_eq, mul_comm, ← tsum_mul_right]
    exact h3.tsum_eq
  -- the derivative of the difference
  have hder (v : K) (hv0 : v ≠ 0) (hv : ‖v‖ < 1) :
      HasDerivAt (fun v => G' (1 + 1 * v) - (1 + v) * ∑' j, a j * v ^ j) 0 v := by
    obtain ⟨h0, h1, h2⟩ := hzv v hv
    set z := v * (1 + v)⁻¹ with hz
    have hz0 : z ≠ 0 := mul_ne_zero hv0 (inv_ne_zero h0)
    have hzp : ‖z ^ p‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) h1 hp0
    have h3 : HasDerivAt Φ (G (1 + v) / z) z := by
      have := hasDerivAt_sub_frob hpK hp0 n hz0 (hS₀.hasDerivAt p n hz0 h1)
        (hS₀.hasDerivAt p n (pow_ne_zero p hz0) hzp)
      rwa [← hS z h1, h2] at this
    have h4 : HasDerivAt (fun v : K => v * (1 + v)⁻¹) (((1 + v) ^ 2)⁻¹) v := by
      have h5 := (hasDerivAt_id v).mul (((hasDerivAt_id v).const_add 1).inv h0)
      have e : (((1 : K) + v) ^ 2)⁻¹ = 1 * (1 + id v)⁻¹ + id v * (-1 / (1 + id v) ^ 2) := by
        simp only [id]; field_simp; ring
      rw [e]; exact h5
    have h6 : HasDerivAt (fun v => Φ (v * (1 + v)⁻¹)) (G (1 + v) / z * ((1 + v) ^ 2)⁻¹) v :=
      HasDerivAt.comp (h₂ := Φ) (h := fun v : K => v * (1 + v)⁻¹) v h3 h4
    have h7 : ‖1 + v‖ < R :=
      (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt (by simpa using hR) (hv.trans hR))
    have h8 : HasDerivAt (fun v => G' (1 + 1 * v)) (G (1 + v) / ((1 + v) * v)) v := by
      have h9 := hd' (1 + v) h7 h0 (by simpa using hv0)
      rw [add_sub_cancel_left] at h9
      have h10 : HasDerivAt (fun v : K => 1 + 1 * v) 1 v := by
        simpa using (hasDerivAt_id v).const_add 1
      have e2 : (1 : K) + 1 * v = 1 + v := by ring
      have h11 := HasDerivAt.comp v (by rw [e2]; exact h9) h10
      rw [mul_one] at h11
      exact h11
    have h12 := h8.sub h6
    have e3 : G (1 + v) / ((1 + v) * v) - G (1 + v) / z * ((1 + v) ^ 2)⁻¹ = 0 := by
      rw [hz]; field_simp; ring
    rw [e3] at h12
    refine h12.congr_of_eventuallyEq ?_
    filter_upwards [Metric.isOpen_ball.mem_nhds (show v ∈ Metric.ball (0 : K) 1 by simpa using hv)]
      with w hw
    have hw : ‖w‖ < 1 := by simpa using hw
    show _ = G' (1 + 1 * w) - Φ (w * (1 + w)⁻¹)
    rw [hval w hw]
  -- the difference is constant, and it vanishes at `v = -1`
  have hdc : Conv 1 (fun j => e j + (-1) * (a j + b j)) := (he.mono hR.le).add (hbd.smul (-1))
  have hds (v : K) (hv : ‖v‖ ≤ 1) : HasSum (fun j => (e j + (-1) * (a j + b j)) * v ^ j)
      (G' (1 + 1 * v) - (1 + v) * ∑' j, a j * v ^ j) := by
    convert (hE v (hv.trans_lt hR)).sub (hM v hv) using 1
    funext j; ring
  set δ : ℕ → K := fun j => e j + (-1) * (a j + b j)
  have hconst (v : K) (hv : ‖v‖ < 1) : G' (1 + 1 * v) - (1 + v) * ∑' j, a j * v ^ j = δ 0 := by
    have h1 := Rig.eq_const p (r := 1) one_pos ⟨δ, hdc, fun x hx => hds x hx.le⟩ hder hv
    rw [h1]
    have h2 := hasSum_single (f := fun j : ℕ => δ j * (0 : K) ^ j) 0 (by intro j hj; simp [hj])
    simpa using (hds 0 (by simp)).unique h2
  have hδ (j : ℕ) (hj : j ≠ 0) : δ j = 0 := by
    have h1 : Conv 1 (fun j => if j = 0 then 0 else δ j) := by
      intro s h0 hs
      obtain ⟨C, hC⟩ := hdc s h0 hs
      refine ⟨max C 0, fun j => ?_⟩
      by_cases h : j = 0
      · simp [h]
      · simpa [h] using Or.inl (hC j)
    have h2 := h1.eq_zero p one_pos one_pos (fun v hv => ?_) j
    · simpa [hj] using h2
    · have h3 : HasSum (fun j => δ (j + 1) * v ^ (j + 1))
          (G' (1 + 1 * v) - (1 + v) * ∑' j, a j * v ^ j - ∑ i ∈ range 1, δ i * v ^ i) :=
        (hasSum_nat_add_iff' 1).2 (hds v hv.le)
      rw [hconst v hv, sum_range_one, pow_zero, mul_one, sub_self] at h3
      rw [← hasSum_nat_add_iff' 1]
      simp only [range_one, sum_singleton, if_pos, zero_mul, sub_zero, Nat.add_eq_zero,
        one_ne_zero, and_false, if_false]
      exact h3
  have hδ0 : δ 0 = 0 := by
    have h1 := hds (-1) (by simp)
    have h2 := hasSum_single (f := fun j : ℕ => δ j * (-1 : K) ^ j) 0
      (by intro j hj; simp [hδ j hj])
    have h3 := h1.unique h2
    simpa [hG'0] using h3.symm
  intro z hz
  have h1 : ‖(1 - z)‖ = 1 := by
    rw [norm_eq_of_sub_lt (y := (1 : K)) (by simpa using hz), norm_one]
  have h0 : (1 - z) ≠ 0 := norm_ne_zero_iff.1 (by rw [h1]; exact one_ne_zero)
  have h2 : ‖z * (1 - z)⁻¹‖ < 1 := by rwa [norm_mul, norm_inv, h1, inv_one, mul_one]
  have h3 := hconst _ h2
  rw [hval _ h2, hδ0, sub_eq_zero] at h3
  have e4 : 1 + z * (1 - z)⁻¹ = (1 - z)⁻¹ := by field_simp; ring
  rw [one_mul, e4, inv_inv] at h3
  have e5 : z * (1 - z)⁻¹ * (1 - z) = z := by field_simp
  rw [h3, e5]

end MathlibExt.ColemanPolylog
