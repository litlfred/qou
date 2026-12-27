/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsDiscStep
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsIsGlued
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsOneStep
import QOU.Transcendental.MathlibExt.ColemanPolylog.FrobSymm
import QOU.Transcendental.MathlibExt.ColemanPolylog.InftyShapeFrob
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsGluedDeriv
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsGluedIndexZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchInv
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogTypeOfRig
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsPolylogSeriesRig
import QOU.Transcendental.MathlibExt.ColemanPolylog.LogFrob

/-!
# Existence of the polylogarithms

Archimedean step: T3 `exists_system`

Solve the differential equation on every region with the Frobenius equation as normalisation, and
glue.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- For a branch of the logarithm there are functions `Li_n` with properties (1), (2) and (3) of the
theorem, `Li_n(1) = 0`, and `Li_n(z) - p^{-n} Li_n(z^p) = G_n(1 / (1 - z))`. -/
theorem exists_system {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) (hl : IsLogBranch log)
    (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N)
    {R : ℝ} (hR : 1 < R) (hRp : R ^ (p - 1) = p)
    (hRn : R = ((p : ℝ) ^ (-(1 / ((p : ℝ) - 1))))⁻¹)
    (hx₀ : ∃ x₀ : K, x₀ ≠ 0 ∧ ‖x₀‖ < 1 ∧ ‖x₀⁻¹‖ < R)
    {G : ℕ → K → K} (hG : ∀ n, Rig R (G n)) (hG0 : ∀ n, G n 0 = 0)
    (hGz : ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → G 0 (1 - z)⁻¹ = z / (1 - z) - z ^ p / (1 - z ^ p))
    (hS : ∀ n z, ‖z‖ < 1 →
        G n (1 - z)⁻¹ = S n z - ((p : K) ^ n)⁻¹ * S n (z ^ p))
    (hd : ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 →
        HasDerivAt (fun z => G (n + 1) (1 - z)⁻¹) (G n (1 - z)⁻¹ / z) z) :
    ∃ Li : ℕ → K → K, IsColemanSystem p log Li ∧ (∀ n, Li n 1 = 0) ∧
      ∀ n z, ‖(1 - z)⁻¹‖ < R → z ≠ 1 →
        Li n z - ((p : K) ^ n)⁻¹ * Li n (z ^ p) = G n (1 - z)⁻¹ := by
  haveI := charZero_of_padic p K
  have hp0 := hp.out.ne_zero
  have hlog := log_frob hl hR hRp hG hG0 hGz hd
  have hsymm := frob_symm hS₀ hR hG hG0 hGz hS hd fun z hz hz1 => (hlog z hz hz1).1
  have hRu (z : K) (hz1 : ‖1 - z‖ = 1) : ‖(1 - z)⁻¹‖ < R := by rwa [norm_inv, hz1, inv_one]
  have hu1 (z : K) (hz1 : ‖1 - z‖ = 1) : z ≠ 1 := by rintro rfl; simp at hz1
  -- the discs away from `1`
  obtain ⟨L, hL0, hLP, hLQ⟩ := exists_seq_of_step
    (P := fun n (L : K → K) => (∀ a, ‖a‖ = 1 → ‖1 - a‖ = 1 → Rig 1 fun x => L (a + x)) ∧
      ∀ z, ‖z‖ = 1 → ‖1 - z‖ = 1 → L z - ((p : K) ^ n)⁻¹ * L (z ^ p) = G n (1 - z)⁻¹)
    (Q := fun _ L L' => ∀ z, ‖z‖ = 1 → ‖1 - z‖ = 1 → HasDerivAt L' (L z / z) z)
    (a := fun z => z / (1 - z))
    ⟨fun a ha ha1 => by
      have h1 := ((rig_const 1 a).add (rig_id 1)).mul ((rig_id R).comp_u hR ha1)
      exact h1.congr fun x _ => div_eq_mul_inv _ _,
      fun z hz hz1 => by rw [hGz z (hRu z hz1) (hu1 z hz1)]; simp⟩
    (fun n L hL => by
      obtain ⟨L', h1, h2⟩ := exists_disc_step (p := p) hR n (hG (n + 1)) hL.1 fun z hz hz1 => by
        rw [hL.2 z hz hz1]
        exact hd n z (hRu z hz1) (norm_ne_zero_iff.1 (by rw [hz]; exact one_ne_zero)) (hu1 z hz1)
      exact ⟨L', ⟨h1, fun z hz hz1 => (h2 z hz hz1).2⟩, fun z hz hz1 => (h2 z hz hz1).1⟩)
  -- the disc of `1`
  obtain ⟨g, hg0, hgP, hgQ⟩ := exists_seq_of_step
    (P := fun m (g : K → K) => Rig 1 g ∧ ∀ x, x ≠ 0 → ‖x‖ < 1 → ‖x⁻¹‖ < R → oneShape log m g x -
      ((p : K) ^ (m + 1))⁻¹ * oneShape log m g ((1 + x) ^ p - 1) = G (m + 1) (-x⁻¹))
    (Q := fun m g g' => ∀ x, x ≠ 0 → ‖x‖ < 1 →
        HasDerivAt (oneShape log (m + 1) g') (oneShape log m g x / (1 + x)) x)
    (a := 0)
    ⟨rig_const 1 0, fun x h0 hx hxR => by
      have e : (1 - (1 + x))⁻¹ = -x⁻¹ := by rw [sub_add_cancel_left, inv_neg]
      have h1 := (hlog (1 + x) (by rwa [e, norm_neg]) (by simpa using h0)).2
      rw [e] at h1
      rw [zero_add, ← h1]
      simp only [oneShape, pow_zero, Nat.factorial_zero, Nat.cast_one, div_one, mul_one,
        Pi.zero_apply, add_zero, pow_one, neg_sub, sub_add_cancel_left]
      ring⟩
    (fun m g hg => exists_one_step hl hζ hR hx₀ hG hd hlog m hg.1 hg.2)
  obtain ⟨Li, hLi⟩ := exists_isGlued S log L g
  have hidx (z : K) (hz1 : z ≠ 1) : Li 0 z = z / (1 - z) :=
    hLi.index_zero hS₀ (fun z => by rw [hL0]) hz1
  have hfrob (n : ℕ) (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) :
      Li n z - ((p : K) ^ n)⁻¹ * Li n (z ^ p) = G n (1 - z)⁻¹ := by
    rcases region z with h | h | h | h
    · have hz' : ‖z ^ p‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) h hp0
      rw [hLi.zero n _ h, hLi.zero n _ hz', hS n z h]
    · have hz' : 1 < ‖z ^ p‖ := by rw [norm_pow]; exact one_lt_pow₀ h hp0
      rw [hLi.infty n _ h, hLi.infty n _ hz', inftyShape_frob hl hR hS hsymm n h]
    · have hx0 : z - 1 ≠ 0 := sub_ne_zero.2 hz1
      have hx : ‖z - 1‖ < 1 := by rw [norm_sub_rev]; exact h.2
      have hzp := (hlog z hz hz1).1
      cases n with
      | zero => rw [hidx z hz1, hidx _ hzp, hGz z hz hz1]; simp
      | succ m =>
        have h1 : ‖1 - z ^ p‖ < 1 := by
          rw [norm_sub_rev]; simpa using norm_pow_sub_one_lt hx p
        rw [hLi.one_succ m _ hz1 h.2, hLi.one_succ m _ hzp h1]
        have e : -(z - 1)⁻¹ = (1 - z)⁻¹ := by rw [← inv_neg, neg_sub]
        have h2 := (hgP m).2 (z - 1) hx0 hx (by rwa [← norm_neg, e])
        rwa [add_sub_cancel, e] at h2
    · rw [hLi.unit n _ h.1 h.2, hLi.unit n _ (by rw [norm_pow, h.1, one_pow])
        (norm_one_sub_pow h.1 h.2), (hLP n).2 z h.1 h.2]
  refine ⟨Li, ?_, hLi.at_one, hfrob⟩
  refine ⟨fun n a ha ha1 => ?_, fun n => ?_, fun n => ?_, hidx, fun n z hz1 => ?_, fun n z hz => ?_,
    fun n => ?_⟩
  · rcases ha.lt_or_eq with h | h
    · obtain ⟨c, -, hc⟩ := (hS₀.rig p n).comp_affine (r := 1) a 1 h (by simp)
      refine ⟨c, fun x hx => ?_⟩
      have h1 : ‖a + x‖ < 1 := (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt h hx)
      rw [hLi.zero n _ h1]
      simpa using hc x hx
    · have ha1' : ‖1 - a‖ = 1 := by rw [norm_sub_rev]; exact ha1
      obtain ⟨c, -, hc⟩ := (hLP n).1 a h ha1'
      refine ⟨c, fun x hx => ?_⟩
      have h1 : ‖a + x‖ = 1 := norm_eq_one_of_near (by simpa using hx) h
      have h2 : ‖1 - (a + x)‖ = 1 := by
        refine norm_eq_one_of_near ?_ ha1'
        have e : 1 - (a + x) - (1 - a) = -x := by ring
        rw [e, norm_neg]; exact hx
      rw [hLi.unit n _ h1 h2]
      exact hc x hx
  · cases n with
    | zero =>
      refine ⟨1, fun _ m => if m = -1 ∨ m = 0 then -1 else 0, fun x h0 hx =>
        ⟨fun _ => (1 + x) / (1 - (1 + x)), fun _ => ?_, ?_⟩⟩
      · have h1 : HasSum (fun m : ℤ => (if m = -1 ∨ m = 0 then (-1 : K) else 0) * x ^ m)
            (∑ m ∈ ({-1, 0} : Finset ℤ), (if m = -1 ∨ m = 0 then (-1 : K) else 0) * x ^ m) :=
          hasSum_sum_of_ne_finset_zero fun m hm => by
            rw [if_neg (by simpa using hm), zero_mul]
        convert h1 using 1
        rw [sum_pair (by decide), sub_add_cancel_left]
        simp only [true_or, or_true, if_true, zpow_neg_one, zpow_zero]
        field_simp; ring
      · simp [hidx (1 + x) (by simpa using h0)]
    | succ m =>
      have hm0 : (m.factorial : K) ≠ 0 := by exact_mod_cast m.factorial_ne_zero
      refine isLogType_of_rig 2 (φ := fun i => if i = 0 then g m else
        fun x => (-(m.factorial : K)⁻¹) * log (1 + x) ^ m) (fun i => ?_) fun x h0 hx => ?_
      · by_cases h : i = 0
        · simp only [h, if_true]; exact (hgP m).1
        · simp only [if_neg h]; exact ((hl.rig p).pow m).smul _
      · have h1 : ‖1 - (1 + x)‖ < 1 := by rwa [sub_add_cancel_left, norm_neg]
        have h2 : log (-x) = log x := by
          rw [← neg_one_mul, hl.mul _ _ (by simp) h0, hl.of_pow_eq_one p two_ne_zero (by simp),
            zero_add]
        show Li (m + 1) (1 + x) = _
        rw [hLi.one_succ m _ (by simpa using h0) h1, add_sub_cancel_left,
          oneShape, h2, sum_range_succ, sum_range_one]
        simp only [if_true, one_ne_zero, if_false, pow_zero, pow_one]
        rw [div_eq_mul_inv]; ring
  · refine isLogType_of_rig (n + 1) (φ := fun i x => (if i = 0 then -(-1) ^ n else 0) *
      S n x + if i = n then -(-1) ^ n / (n.factorial : K) else 0)
      (fun i => ((hS₀.rig p n).smul _).add (rig_const 1 _)) fun x h0 hx => ?_
    have h1 : 1 < ‖x⁻¹‖ := by
      rw [norm_inv]; exact (one_lt_inv₀ (norm_pos_iff.2 h0)).2 hx
    show Li n x⁻¹ = _
    rw [hLi.infty n _ h1, inftyShape, inv_inv, hl.inv h0]
    simp only [add_mul, sum_add_distrib, ite_mul, zero_mul, sum_ite_eq', mem_range,
      Nat.succ_pos, if_true, Nat.lt_succ_self, pow_zero, mul_one]
    rw [neg_pow (log x)]; ring
  · by_cases h0 : z = 0
    · subst h0
      obtain ⟨h, -, hh⟩ := (hS₀.rig p (n + 1)).exists_deriv
      refine ⟨h 0, (hh 0 (by simp)).congr_of_eventuallyEq ?_, ?_⟩
      · filter_upwards [Metric.ball_mem_nhds (0 : K) one_pos] with w hw
        exact hLi.zero _ _ (by simpa using hw)
      · rw [zero_mul, hLi.zero n _ (by simp), hS₀.map_zero]
    · exact ⟨_, hLi.deriv p hS₀ hl hLQ hg0 hgQ n h0 hz1, by rw [mul_div_cancel₀ _ h0]⟩
  · rw [hLi.zero n _ hz]
    have h := (hasSum_nat_add_iff' 1).2 (hS₀ n z hz)
    simp only [range_one, sum_singleton, if_pos, zero_mul, sub_zero] at h
    convert h using 1
    funext j
    rw [if_neg j.succ_ne_zero, div_eq_mul_inv, mul_comm]
  · obtain ⟨c, hc, hc'⟩ := hG n
    have hR0 : 0 < R := by linarith
    refine ⟨c, ?_, fun z hz => ?_⟩
    · have h2 := hasSum_single (f := fun j : ℕ => c j * (0 : K) ^ j) 0 (by intro j hj; simp [hj])
      have := (hc' 0 (by simpa using hR0)).unique h2
      rw [hG0] at this
      simpa using this.symm
    · have hpos : 0 < (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) :=
        Real.rpow_pos_of_pos (by exact_mod_cast hp.out.pos) _
      have hz1 : z ≠ 1 := by
        rintro rfl; rw [sub_self, norm_zero] at hz; exact absurd hz (not_lt.2 hpos.le)
      have hz2 : ‖(1 - z)⁻¹‖ < R := by
        rw [norm_inv, hRn, norm_sub_rev]
        exact inv_strictAnti₀ hpos hz
      rw [one_div, one_div, hfrob n z hz2 hz1]
      exact hc' _ hz2

end MathlibExt.ColemanPolylog
