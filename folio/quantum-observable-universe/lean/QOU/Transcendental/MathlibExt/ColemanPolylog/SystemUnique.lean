/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConstOfZ
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtU
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogTypeEqConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogTypeSub
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormOneSubPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormPowSubOneLt
import QOU.Transcendental.MathlibExt.ColemanPolylog.OneLtNormInvPowPow
import QOU.Transcendental.MathlibExt.ColemanPolylog.Region

/-!
# Uniqueness of the polylogarithms

Archimedean step: T3 `system_unique`

Induction on `n`. The difference `C` has derivative zero, so it is constant on every residue disc
and on the two annuli. By the Frobenius equation `C(z) = p^{-(n+1)} C(z^p)`. Some power of the
Frobenius fixes the residue disc of `z`, so `C(z)` is a power of `p^{-(n+1)}` times itself, hence
zero.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- Two systems with properties (1), (2) and (3) for the same branch agree at every `z ≠ 1`. -/
theorem system_unique (hl : IsLogBranch log)
    (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N)
    (hden : ∀ a b : ℝ, 0 < a → a < b → ∃ x : K, a < ‖x‖ ∧ ‖x‖ < b)
    (hres : ∀ z : K, ‖z‖ = 1 → ∃ k : ℕ, 1 ≤ k ∧ ‖z ^ p ^ k - z‖ < 1)
    {R : ℝ} (hR : 1 < R) (hRn : R = ((p : ℝ) ^ (-(1 / ((p : ℝ) - 1))))⁻¹)
    (hroot : ∀ z : K, ‖(1 - z)⁻¹‖ < R → z ≠ 1 → z ^ p ≠ 1)
    {Li Li' : ℕ → K → K} (h : IsColemanSystem p log Li) (h' : IsColemanSystem p log Li') (n : ℕ) :
    ∀ z, z ≠ 1 → Li n z = Li' n z := by
  have hp0 := hp.out.ne_zero
  have hR0 : 0 < R := by linarith
  induction n with
  | zero => intro z hz; rw [h.index_zero z hz, h'.index_zero z hz]
  | succ n ih =>
    set C : K → K := fun z => Li (n + 1) z - Li' (n + 1) z with hC
    set t : K := 1 / (p : K) ^ (n + 1) with ht
    have ht1 (N : ℕ) (hN : 1 ≤ N) : t ^ N ≠ 1 := by
      rw [ht, one_div]; exact fun h => absurd (one_lt_norm_inv_pow_pow (p := p) (K := K) n N hN)
        (by rw [h, norm_one]; exact lt_irrefl _)
    suffices hs : ∀ z, z ≠ 1 → C z = 0 from fun z hz => sub_eq_zero.1 (hs z hz)
    have hder (z : K) (h0 : z ≠ 0) (hz : z ≠ 1) : HasDerivAt C 0 z := by
      obtain ⟨d, h1, h2⟩ := h.deriv n z hz
      obtain ⟨d', h1', h2'⟩ := h'.deriv n z hz
      have : d = d' := mul_left_cancel₀ h0 (by rw [h2, h2', ih z hz])
      subst this
      simpa using h1.fun_sub h1'
    -- constants on the residue discs
    have hz0 (z : K) (hz : ‖z‖ < 1) : C z = 0 :=
      sub_eq_zero.2 ((h.series (n + 1) z hz).unique (h'.series (n + 1) z hz))
    obtain ⟨C₁, hC₁⟩ : ∃ c, ∀ x, x ≠ 0 → ‖x‖ < 1 → C (1 + x) = c := by
      refine IsLogType.eq_const p hl hζ hden ((h.one (n + 1)).sub (h'.one (n + 1))) fun x h0 hx =>
          ?_
      have := HasDerivAt.comp (h₂ := C) (h := fun x : K => 1 + x) x
        (hder _ (one_add_ne_zero hx) (by simpa using h0)) ((hasDerivAt_id x).const_add 1)
      rwa [zero_mul] at this
    obtain ⟨Ci, hCi⟩ : ∃ c, ∀ x, x ≠ 0 → ‖x‖ < 1 → C x⁻¹ = c := by
      refine IsLogType.eq_const p hl hζ hden ((h.infty (n + 1)).sub (h'.infty (n + 1)))
        fun x h0 hx => ?_
      have := HasDerivAt.comp (h₂ := C) (h := fun x : K => x⁻¹) x
        (hder _ (inv_ne_zero h0) (by rintro e; rw [inv_eq_one.1 e] at hx; simp at hx))
        (hasDerivAt_inv h0)
      rwa [zero_mul] at this
    have hCd (a : K) (ha : ‖a‖ = 1) (ha1 : ‖a - 1‖ = 1) (x : K) (hx : ‖x‖ < 1) :
        C (a + x) = C a := by
      obtain ⟨c, hc⟩ := h.disc (n + 1) a ha.le ha1
      obtain ⟨c', hc'⟩ := h'.disc (n + 1) a ha.le ha1
      have hsum (x : K) (hx : ‖x‖ < 1) : HasSum (fun j => (c j - c' j) * x ^ j) (C (a + x)) := by
        simpa only [sub_mul] using (hc x hx).sub (hc' x hx)
      have hrig : Rig 1 fun x => C (a + x) := by
        refine ⟨_, conv_of_points fun s h0 hs => ?_, hsum⟩
        obtain ⟨y, h1, h2⟩ := hden s 1 h0 hs
        exact ⟨y, h1.le, (hsum y h2).summable⟩
      have := hrig.eq_const p one_pos (fun y _ hy => ?_) hx
      · simpa using this
      · have hy1 : ‖a + y‖ = 1 := norm_eq_one_of_near (by simpa using hy) ha
        have hy2 : a + y ≠ 1 := by
          intro e
          have : a - 1 = -y := by rw [← e]; ring
          rw [this, norm_neg] at ha1; linarith
        have h3 := HasDerivAt.comp (h₂ := C) (h := fun x : K => a + x) y
          (hder _ (norm_ne_zero_iff.1 (by rw [hy1]; exact one_ne_zero)) hy2)
          ((hasDerivAt_id y).const_add a)
        rwa [zero_mul] at h3
    -- Frobenius
    have hfrob (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) : C z = t * C (z ^ p) := by
      obtain ⟨c, hc0, hc⟩ := h.frob (n + 1)
      obtain ⟨c', hc0', hc'⟩ := h'.frob (n + 1)
      have hset (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) :
          (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) < ‖z - 1‖ := by
        have hpos : 0 < ‖1 - z‖ := norm_pos_iff.2 (sub_ne_zero.2 (Ne.symm hz1))
        rw [norm_inv, hRn, norm_sub_rev] at hz
        rw [norm_sub_rev] at hpos
        exact (inv_lt_inv₀ hpos (Real.rpow_pos_of_pos (by exact_mod_cast hp.out.pos) _)).1 hz
      have hsum (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) :
          HasSum (fun j => (c j - c' j) * (1 - z)⁻¹ ^ j) (C z - t * C (z ^ p)) := by
        have := (hc z (hset z hz hz1)).sub (hc' z (hset z hz hz1))
        simp only [one_div (1 - z)] at this
        convert this using 1
        · funext j; ring
        · simp only [hC, ht]; ring
      have hconv : Conv R fun j => c j - c' j := conv_of_points fun s h0 hs => by
        obtain ⟨u, h1, h2⟩ := hden s R h0 hs
        have hu : u ≠ 0 := norm_pos_iff.1 (h0.trans h1)
        have e : (1 - (1 - u⁻¹))⁻¹ = u := by simp
        have h3 := hsum (1 - u⁻¹) (by rwa [e]) (by simpa using hu)
        rw [e] at h3
        exact ⟨u, h1.le, h3.summable⟩
      set F : K → K := fun u => ∑' j, (c j - c' j) * u ^ j with hF
      have hFr : Rig R F := ⟨_, hconv, fun u hu => (hconv.summable hu).hasSum⟩
      have hFz (z : K) (hz : ‖(1 - z)⁻¹‖ < R) (hz1 : z ≠ 1) : F (1 - z)⁻¹ = C z - t * C (z ^ p) :=
        (hsum z hz hz1).tsum_eq
      have hF0 : F 0 = 0 := by
        have h2 := hasSum_single (f := fun j : ℕ => (c j - c' j) * (0 : K) ^ j) 0
          (by intro j hj; simp [hj])
        rw [hF]; simp only; rw [h2.tsum_eq, hc0, hc0']; simp
      have h4 := const_of_z p hR hFr (fun z hz h0 hz1 => ?_) (u := (1 - z)⁻¹) hz
      · rw [hFz z hz hz1, hF0] at h4
        exact sub_eq_zero.1 h4
      · have h5 := HasDerivAt.comp (h₂ := C) (h := fun z : K => z ^ p) z
          (hder _ (pow_ne_zero p h0) (hroot z hz hz1)) (hasDerivAt_pow p z)
        have h6 := (hder z h0 hz1).sub (h5.const_mul t)
        simp only [zero_mul, mul_zero, sub_zero] at h6
        refine h6.congr_of_eventuallyEq ?_
        have hcont : ContinuousAt (fun z : K => ‖(1 - z)⁻¹‖) z :=
          (hasDerivAt_u hz1).continuousAt.norm
        filter_upwards [isOpen_ne.mem_nhds hz1, hcont.eventually (gt_mem_nhds hz)] with w hw1 hw
        exact hFz w hw hw1
    have ht0 {x : K} (hx : x = t * x) : x = 0 := by
      have h1 : (1 - t) * x = 0 := by linear_combination hx
      refine (mul_eq_zero.1 h1).resolve_left (sub_ne_zero.2 fun e => ht1 1 le_rfl ?_)
      rw [pow_one, ← e]
    intro z hz1
    rcases region z with hz | hz | hz | hz
    · exact hz0 z hz
    · have h0 : z ≠ 0 := norm_pos_iff.1 (by linarith)
      have key (w : K) (hw : 1 < ‖w‖) : C w = Ci := by
        have := hCi w⁻¹ (inv_ne_zero (norm_pos_iff.1 (by linarith)))
          (by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hw)
        rwa [inv_inv] at this
      have h1 := hfrob z (by
        have : ‖1 - z‖ = ‖z‖ := by
          rw [← norm_neg z]; exact norm_eq_of_sub_lt (by simpa using hz)
        rw [norm_inv, this]; exact (inv_lt_one_of_one_lt₀ hz).trans hR) hz1
      rw [key (z ^ p) (by rw [norm_pow]; exact one_lt_pow₀ hz hp0), key z hz] at h1
      rw [key z hz]; exact ht0 h1
    · have hR1 : R⁻¹ < 1 := inv_lt_one_of_one_lt₀ hR
      obtain ⟨x, hx1, hx2⟩ := hden R⁻¹ 1 (inv_pos.2 hR0) hR1
      have hx0 : x ≠ 0 := norm_pos_iff.1 ((inv_pos.2 hR0).trans hx1)
      have hu : ‖(1 - (1 + x))⁻¹‖ < R := by
        rw [sub_add_cancel_left, norm_inv, norm_neg]
        exact inv_lt_of_inv_lt₀ hR0 hx1
      have hx3 : 1 + x ≠ 1 := by simpa using hx0
      have h1 := hfrob (1 + x) hu hx3
      have h2 := hC₁ ((1 + x) ^ p - 1) (sub_ne_zero.2 (hroot _ hu hx3)) (norm_pow_sub_one_lt hx2 p)
      rw [add_sub_cancel] at h2
      rw [h2, hC₁ x hx0 hx2] at h1
      have h3 := hC₁ (z - 1) (sub_ne_zero.2 hz1) (by rw [norm_sub_rev]; exact hz.2)
      rw [add_sub_cancel] at h3
      rw [h3]; exact ht0 h1
    · have hun (k : ℕ) : ‖z ^ p ^ k‖ = 1 ∧ ‖1 - z ^ p ^ k‖ = 1 := by
        induction k with
        | zero => simpa using hz
        | succ k ih =>
          rw [pow_succ, pow_mul]
          exact ⟨by rw [norm_pow, ih.1, one_pow], norm_one_sub_pow ih.1 ih.2⟩
      have hit (k : ℕ) : C z = t ^ k * C (z ^ p ^ k) := by
        induction k with
        | zero => simp
        | succ k ih =>
          have h1 := hun k
          rw [ih, hfrob _ (by rwa [norm_inv, h1.2, inv_one])
            (by intro e; rw [e] at h1; simp at h1), ← pow_mul, ← pow_succ, pow_succ t]
          ring
      obtain ⟨k, hk, hkz⟩ := hres z hz.1
      have h1 := hCd z hz.1 (by rw [norm_sub_rev]; exact hz.2) (z ^ p ^ k - z) hkz
      rw [add_sub_cancel] at h1
      have h2 := hit k
      rw [h1] at h2
      have h3 : (1 - t ^ k) * C z = 0 := by linear_combination h2
      exact (mul_eq_zero.1 h3).resolve_left (sub_ne_zero.2 (ht1 k hk).symm)

end MathlibExt.ColemanPolylog
