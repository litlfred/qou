import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ExplicitFormula.RateHalf

/-!
# The volume formula for the explicit truncated tetrahedron: `twoVol_eq_rate_of_ne`

A step of `ExplicitFormula.lean`.

Archimedean step: T3 twoVol_eq_rate_of_ne
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky QOU.Archimedean.FiveTermProof

/-- **The volume formula when no dihedral angle is zero.** -/
theorem twoVol_eq_rate_of_ne {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (hne : ∀ e, θ e ≠ 1 / 2)
    {x : ℝ} (hx : Split (aOf θ x) (bOf θ x)) (hc : Crit (aOf θ x) (bOf θ x)) :
    twoVol (angle θ) = rate (aOf θ x) (bOf θ x) := by
  set v : Fin 6 → ℝ := fun e => θ e - 1 / 2 with hv
  have hvne : ∀ e, 0 < |v e| := fun e => abs_pos.2 (sub_ne_zero.2 (hne e))
  have hray : ∀ s, 0 ≤ s → s ≤ 1 → IsHyperbolicType (ray v s) := fun s h0 h1 => by
    have := (isHyperbolicType_const (c := 1 / 2) (by norm_num) (by norm_num)).combine h h0 h1
    rwa [show (fun e => (1 - s) * (1 / 2) + s * θ e) = ray v s from
      funext fun e => by simp only [ray, hv]; ring] at this
  have hang : ∀ s, 0 ≤ s → angle (ray v s) = fun e => 2 * π * |v e| * s := fun s h0 => by
    funext e
    rw [angle, ray, show 2 * π * (1 / 2 + s * v e - 1 / 2) = 2 * π * s * v e by ring, abs_mul,
      abs_of_nonneg (mul_nonneg two_pi_pos.le h0)]
    ring
  have hr0 : ray v 0 = fun _ => 1 / 2 := funext fun e => by simp [ray]
  have hr1 : ray v 1 = θ := funext fun e => by simp [ray, hv]
  have hex : ∀ s, ∃ y, 0 ≤ s → s ≤ 1 → Split (aOf (ray v s) y) (bOf (ray v s) y) ∧
      Crit (aOf (ray v s) y) (bOf (ray v s) y) := fun s => by
    by_cases hs : 0 ≤ s ∧ s ≤ 1
    · obtain ⟨y, hy⟩ := exists_crit (hray s hs.1 hs.2)
      exact ⟨y, fun _ _ => hy⟩
    · exact ⟨0, fun h0 h1 => absurd ⟨h0, h1⟩ hs⟩
  choose X hX using hex
  have hcr : Continuous (ray v) := continuous_pi fun e => by unfold ray; fun_prop
  have hXc : ∀ s ∈ Set.Icc (0 : ℝ) 1, Tendsto X (𝓝[Set.Icc 0 1] s) (𝓝 (X s)) := fun s hs =>
    tendsto_crit ((hcr.tendsto s).mono_left nhdsWithin_le_nhds) (hray s hs.1 hs.2)
      (hX s hs.1 hs.2).1 (hX s hs.1 hs.2).2
      (eventually_nhdsWithin_of_forall fun r hr => hX r hr.1 hr.2)
  have hβ : Continuous fun s : ℝ => fun e => 2 * π * |v e| * s :=
    continuous_pi fun e => by fun_prop
  have hcont : ContinuousOn (fun s => twoVol (fun e => 2 * π * |v e| * s) -
      rate (aOf (ray v s) (X s)) (bOf (ray v s) (X s))) (Set.Icc 0 1) := fun s hs =>
    (tendsto_twoVol ((hβ.tendsto s).mono_left nhdsWithin_le_nhds)
      (by rw [← hang s hs.1]; exact isAngles_of_hyperbolic (hray s hs.1 hs.2))
      (eventually_nhdsWithin_of_forall fun r hr => by
        rw [← hang r hr.1]; exact isAngles_of_hyperbolic (hray r hr.1 hr.2))).sub
      (tendsto_rate ((hcr.tendsto s).mono_left nhdsWithin_le_nhds) (hXc s hs))
  have hder : ∀ t ∈ Set.Ioo (0 : ℝ) 1, HasDerivAt (fun s => twoVol (fun e => 2 * π * |v e| * s) -
      rate (aOf (ray v s) (X s)) (bOf (ray v s) (X s))) 0 t := by
    intro t ht
    have hnt : Set.Icc (0 : ℝ) 1 ∈ 𝓝 t := Icc_mem_nhds ht.1 ht.2
    have hA : IsAngles fun e => 2 * π * |v e| * t := by
      rw [← hang t ht.1.le]; exact isAngles_of_hyperbolic (hray t ht.1.le ht.2.le)
    have d1 := hasDerivAt_twoVol (α := fun s e => 2 * π * |v e| * s) (α' := fun e => 2 * π * |v e|)
      (t := t) (fun e => by simpa using (hasDerivAt_id t).const_mul (2 * π * |v e|))
      (by filter_upwards [hnt] with r hr
          show IsAngles fun e => 2 * π * |v e| * r
          rw [← hang r hr.1]; exact isAngles_of_hyperbolic (hray r hr.1 hr.2))
      (fun e => mul_pos (mul_pos two_pi_pos (hvne e)) ht.1)
    have hXt : ContinuousAt X t := by
      have := hXc t ⟨ht.1.le, ht.2.le⟩
      rwa [nhdsWithin_eq_nhds.2 hnt] at this
    have d2 := hasDerivAt_rate (Y := cosv fun e => 2 * π * |v e| * t) ht.1
      (by filter_upwards [hnt] with r hr using hray r hr.1 hr.2)
      (fun e => by
        have h1 := hA.lt_pi e
        rw [abs_mul, abs_of_pos ht.1]
        nlinarith [pi_pos])
      hXt (by filter_upwards [hnt] with r hr using hX r hr.1 hr.2) (signs_cos hA) (fun e => by
        rw [cosv, ray, show 2 * π * (1 / 2 + t * v e) = 2 * π * t * v e + π by ring, cos_add_pi,
          neg_neg, ← cos_abs (2 * π * t * v e), abs_mul, abs_of_pos (mul_pos two_pi_pos ht.1)]
        congr 1; ring)
    exact (d1.sub d2).congr_deriv (sub_self _)
  obtain ⟨c, hc1, hc2⟩ := exists_hasDerivAt_eq_slope _ (fun _ => (0 : ℝ)) one_pos hcont hder
  have h0 := hX 0 le_rfl zero_le_one
  have h1 := hX 1 zero_le_one le_rfl
  have e0 : twoVol (fun e => 2 * π * |v e| * 0) = 8 * blochD Complex.I := by
    simp only [mul_zero]; exact twoVol_zero
  have e1 : (fun e => 2 * π * |v e| * 1) = angle θ := by rw [← hang 1 zero_le_one, hr1]
  rw [hr0] at h0
  rw [hr1] at h1
  have e2 := rate_half h0.1 h0.2
  have e3 := rate_eq_of_isMaxOn (isMaxOn_of_crit h hx hc) (isMaxOn_of_crit h h1.1 h1.2)
  simp only [hr0, hr1, e0, e1, e2] at hc2
  rw [e3]
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
