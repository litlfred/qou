import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealTube
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftOfContDiff
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul

/-!
# The horoball at a cusp on which the frame is linear

Archimedean step: T1 exists_ideal_horoball
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **A linear frame in a horoball** has a smooth sign, the linear form that vanishes at the cusp has a logarithm on its second column, and the
forms are bounded in the hyperbolic metric. -/
theorem exists_ideal_horoball {u : (Fin 3 → ℝ) → SL2C} {h : SL2} {s : ℝ} (hs : 0 ≤ s) {ρ : Circle}
    (hu : ∀ (x y t : ℝ) (ht : 0 < t), s < t ^ 2 → SameFrame (u ((toSL2C h)⁻¹ • ![x, y, t])) ((toSL2C h)⁻¹ * linearFrame x y t ht * rotation ρ))
    {x : Fin 2 → ℂ} (hx0 : x ≠ 0) (hx : x 0 * (toSL2C h)⁻¹ 0 0 + x 1 * (toSL2C h)⁻¹ 1 0 = 0) :
    ∃ β l K, IsIdealChart u x (idealNbhd h (horoTube 0 s)) β l K := by
  set H := toSL2C h with hH
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  have hent : ∀ (a b t : ℝ) (ht : 0 < t), linearFrame a b t ht 0 0 = (Real.sqrt t : ℂ) ∧ linearFrame a b t ht 0 1 = (a + b * Complex.I) / Real.sqrt t ∧
      linearFrame a b t ht 1 0 = 0 ∧ linearFrame a b t ht 1 1 = 1 / Real.sqrt t := fun a b t ht => slMk_entries _ _ _ _ _
  have hrot : rotation ρ 0 0 = (ρ : ℂ) ∧ rotation ρ 0 1 = 0 ∧ rotation ρ 1 0 = 0 ∧ rotation ρ 1 1 = star (ρ : ℂ) := slMk_entries _ _ _ _ _
  -- the linear frame on the whole space
  let F : (Fin 3 → ℝ) → SL2C := fun ξ => if ht : 0 < ξ 2 then linearFrame (ξ 0) (ξ 1) (ξ 2) ht else 1
  have hF : ∀ ξ (hq : 0 < ξ 2), F ξ = linearFrame (ξ 0) (ξ 1) (ξ 2) hq := fun ξ hq => dif_pos hq
  let w : (Fin 3 → ℝ) → SL2C := fun p => H⁻¹ * F (H • p) * rotation ρ
  have hFs : ∀ ξ ∈ upperHalfSpace, ∀ i j, ContDiffAt ℝ 2 (fun ξ => F ξ i j) ξ := fun ξ hq i j => by
    have hq' : 0 < ξ 2 := hq
    have h2 : ContDiffAt ℝ 2 (fun ξ : Fin 3 → ℝ => ((Real.sqrt (ξ 2) : ℝ) : ℂ)) ξ :=
      Complex.ofRealCLM.contDiff.contDiffAt.comp ξ ((contDiff_apply ℝ (fun _ => ℝ) (2 : Fin 3)).contDiffAt.sqrt hq'.ne')
    have h3 : ((Real.sqrt (ξ 2) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 hq').ne'
    have h0 : ∀ k : Fin 3, ContDiffAt ℝ 2 (fun ξ : Fin 3 → ℝ => ((ξ k : ℝ) : ℂ)) ξ := fun k =>
      Complex.ofRealCLM.contDiff.contDiffAt.comp ξ (contDiff_apply ℝ (fun _ => ℝ) k).contDiffAt
    have hev : ∀ᶠ r in 𝓝 ξ, 0 < r 2 := isOpen_upperHalfSpace.mem_nhds hq
    fin_cases i <;> fin_cases j
    · exact h2.congr_of_eventuallyEq (hev.mono fun r hr => by show F r 0 0 = _; rw [hF r hr, (hent _ _ _ hr).1])
    · exact (((h0 0).add ((h0 1).mul (contDiffAt_const (c := Complex.I)))).mul (h2.inv h3)).congr_of_eventuallyEq
        (hev.mono fun r hr => by show F r 0 1 = _; rw [hF r hr, (hent _ _ _ hr).2.1, div_eq_mul_inv]; rfl)
    · exact (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq (hev.mono fun r hr => by show F r 1 0 = _; rw [hF r hr, (hent _ _ _ hr).2.2.1])
    · exact ((contDiffAt_const (c := (1 : ℂ))).mul (h2.inv h3)).congr_of_eventuallyEq
        (hev.mono fun r hr => by show F r 1 1 = _; rw [hF r hr, (hent _ _ _ hr).2.2.2, div_eq_mul_inv]; rfl)
  have hsm : ∀ p ∈ upperHalfSpace, ContDiffAt ℝ 2 (fun p : Fin 3 → ℝ => H • p) p := fun p hp =>
    ((contDiffAt_poincareExt H p hp).1.of_le (WithTop.coe_le_coe.2 le_top)).congr_of_eventuallyEq
      ((isOpen_upperHalfSpace.eventually_mem hp).mono fun r hr => mobiusSMul_of_mem hr)
  have hws : ∀ p ∈ upperHalfSpace, ∃ β, IsLift w p β := fun p hp => by
    refine ⟨w, IsLift.of_contDiffAt fun i j => ?_⟩
    have h1 : ∀ i j, ContDiffAt ℝ 2 (fun p => F (H • p) i j) p := fun i j =>
      ContDiffAt.comp (g := fun ξ => F ξ i j) p (hFs (H • p) (hsu _ p hp) i j) (hsm p hp)
    have h2 : (fun ξ => w ξ i j) = fun ξ => (H⁻¹ i 0 * F (H • ξ) 0 0 + H⁻¹ i 1 * F (H • ξ) 1 0) * rotation ρ 0 j +
        (H⁻¹ i 0 * F (H • ξ) 0 1 + H⁻¹ i 1 * F (H • ξ) 1 1) * rotation ρ 1 j := funext fun ξ => by
      show (H⁻¹ * F (H • ξ) * rotation ρ) i j = _
      rw [mul_entry, mul_entry, mul_entry]
    rw [h2]
    exact ((((contDiffAt_const.mul (h1 0 0)).add (contDiffAt_const.mul (h1 1 0))).mul contDiffAt_const).add
      (((contDiffAt_const.mul (h1 0 1)).add (contDiffAt_const.mul (h1 1 1))).mul contDiffAt_const))
  -- the linear form
  have hHH : ∀ i j, H i 0 * H⁻¹ 0 j + H i 1 * H⁻¹ 1 j = (1 : SL2C) i j := fun i j => by rw [← mul_entry, mul_inv_cancel]
  have hform : ∀ p ∈ upperHalfSpace, columnForm x w p ≠ 0 := fun p hp h0 => by
    have hp' : 0 < (H • p) 2 := hsu _ p hp
    have h3 : ((Real.sqrt ((H • p) 2) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 hp').ne'
    have h4 : (star (ρ : ℂ)) ≠ 0 := star_ne_zero.2 (Circle.coe_ne_zero ρ)
    have h1 : columnForm x w p = (x 0 * H⁻¹ 0 1 + x 1 * H⁻¹ 1 1) * (1 / Real.sqrt ((H • p) 2) * star (ρ : ℂ)) := by
      show x 0 * (H⁻¹ * F (H • p) * rotation ρ) 0 1 + x 1 * (H⁻¹ * F (H • p) * rotation ρ) 1 1 = _
      rw [mul_entry, mul_entry, mul_entry, mul_entry, mul_entry, mul_entry, hrot.2.1, hrot.2.2.2, hF _ hp', (hent _ _ _ hp').2.1, (hent _ _ _ hp').2.2.2]
      linear_combination ((((H • p) 0 : ℝ) + ((H • p) 1 : ℝ) * Complex.I) / Real.sqrt ((H • p) 2) * star (ρ : ℂ)) * hx
    rw [h1] at h0
    have h2 : x 0 * H⁻¹ 0 1 + x 1 * H⁻¹ 1 1 = 0 := (mul_eq_zero.1 h0).resolve_right (mul_ne_zero (one_div_ne_zero h3) h4)
    obtain ⟨i0, i1, i2, i3⟩ := inv_entries H
    have hd := sl_det H
    rw [i0, i2] at hx
    rw [i1, i3] at h2
    refine hx0 (funext fun j => ?_)
    fin_cases j
    · show x 0 = 0
      linear_combination (-(x 0)) * hd + H 0 0 * hx + H 1 0 * h2
    · show x 1 = 0
      linear_combination (-(x 1)) * hd + H 0 1 * hx + H 1 1 * h2
  -- the translations and the real dilations
  have hmem : ∀ {s : ℝ}, 0 ≤ s → ∀ p, p ∈ idealNbhd h (horoTube 0 s) ↔ p ∈ upperHalfSpace ∧ 0 * ((H • p) 0 ^ 2 + (H • p) 1 ^ 2) + s < (H • p) 2 ^ 2 :=
    fun hs => (idealNbhd_space le_rfl hs h).1
  have hM : ∀ p, p ∈ idealNbhd h (horoTube 0 0) ↔ p ∈ upperHalfSpace := fun p => by
    refine (hmem le_rfl p).trans ⟨fun h => h.1, fun hp => ⟨hp, ?_⟩⟩
    have : 0 < (H • p) 2 := hsu _ p hp
    rw [zero_mul, zero_add]; positivity
  have hFg : ∀ (g : SL2C) (a : ℝ), 0 < a → g 0 0 = a → g 1 0 = 0 → ∀ ξ ∈ upperHalfSpace, F (g • ξ) = g * F ξ := fun g a ha h0 h1 ξ hq => by
    have hq' : 0 < ξ 2 := hq
    have hq'' : 0 < (g • ξ) 2 := hsu _ ξ hq
    obtain ⟨e1, e2⟩ := smul_of_upper h1 hq
    rw [h0, Complex.normSq_ofReal] at e2
    have e3 : Real.sqrt ((g • ξ) 2) = a * Real.sqrt (ξ 2) := by rw [e2, Real.sqrt_mul (mul_self_nonneg a), Real.sqrt_mul_self ha.le]
    have h3 : ((Real.sqrt (ξ 2) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 hq').ne'
    have ha' : (a : ℂ) ≠ 0 := by exact_mod_cast ha.ne'
    have h4 : g 1 1 = 1 / a := by
      have := sl_det g
      rw [h0, h1, mul_zero, sub_zero] at this
      rw [eq_div_iff ha', mul_comm]; exact this
    have hz : ∀ p : Fin 3 → ℝ, ((p 0 : ℝ) : ℂ) + (p 1 : ℝ) * Complex.I = ⟨p 0, p 1⟩ := fun p => (Complex.mk_eq_add_mul_I _ _).symm
    rw [hF _ hq'', hF _ hq']
    obtain ⟨a1, a2, a3, a4⟩ := hent ((g • ξ) 0) ((g • ξ) 1) _ hq''
    obtain ⟨b1, b2, b3, b4⟩ := hent (ξ 0) (ξ 1) _ hq'
    refine sl_ext fun i j => ?_
    rw [mul_entry]
    fin_cases i <;> fin_cases j
    · show linearFrame _ _ _ hq'' 0 0 = g 0 0 * linearFrame _ _ _ hq' 0 0 + g 0 1 * linearFrame _ _ _ hq' 1 0
      rw [a1, b1, b3, e3, h0]; push_cast; ring
    · show linearFrame _ _ _ hq'' 0 1 = g 0 0 * linearFrame _ _ _ hq' 0 1 + g 0 1 * linearFrame _ _ _ hq' 1 1
      rw [a2, b2, b4, e3, hz, hz, e1, h0]; push_cast; field_simp
    · show linearFrame _ _ _ hq'' 1 0 = g 1 0 * linearFrame _ _ _ hq' 0 0 + g 1 1 * linearFrame _ _ _ hq' 1 0
      rw [a3, b3, h1]; ring
    · show linearFrame _ _ _ hq'' 1 1 = g 1 0 * linearFrame _ _ _ hq' 0 1 + g 1 1 * linearFrame _ _ _ hq' 1 1
      rw [a4, b4, h1, h4, e3]; push_cast; field_simp; ring
  have hFo : ∀ ξ ∈ upperHalfSpace, F ξ • origin = ξ := fun ξ hq => by
    have hq' : 0 < ξ 2 := hq
    obtain ⟨b1, b2, b3, b4⟩ := hent (ξ 0) (ξ 1) _ hq'
    obtain ⟨e1, e2⟩ := smul_of_upper (g := F ξ) (by rw [hF ξ hq', b3]) (p := origin) (show (0 : ℝ) < 1 from one_pos)
    have h3 : ((Real.sqrt (ξ 2) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 hq').ne'
    rw [hF ξ hq'] at e1 e2 ⊢
    rw [b1, b2, show (⟨origin 0, origin 1⟩ : ℂ) = 0 from rfl, mul_zero, zero_add, mul_div_cancel₀ _ h3] at e1
    rw [b1, Complex.normSq_ofReal, Real.mul_self_sqrt hq'.le, show origin 2 = 1 from rfl, mul_one] at e2
    have r := congrArg Complex.re e1
    have i := congrArg Complex.im e1
    simp at r i
    funext k
    fin_cases k
    exacts [r, i, e2]
  haveI := (idealNbhd_space le_rfl le_rfl h).2.2
  obtain ⟨β, l, hβ, hl, he⟩ := exists_global_log (idealNbhd_space le_rfl le_rfl h).2.1 (fun p hp => hws p hp.1) (x := x) fun p hp => hform p hp.1
  obtain ⟨K, hK⟩ := exists_form_bound (fun p hp => hp.1) hβ hl he (G := {δ | ∃ a : ℝ, 0 < a ∧ (H * δ * H⁻¹) 0 0 = a ∧ (H * δ * H⁻¹) 1 0 = 0})
    (M₁ := idealNbhd h (horoTube 0 0)) (A := {H⁻¹ • origin})
    (by
      rintro δ ⟨a, ha, h0, h1⟩ p hp
      refine ⟨(hM _).2 (hsu _ _ hp.1), .inl ?_⟩
      show H⁻¹ * F (H • δ • p) * rotation ρ = δ * (H⁻¹ * F (H • p) * rotation ρ)
      have : H • δ • p = (H * δ * H⁻¹) • (H • p) := by rw [← mul_smul, ← mul_smul]; congr 1; group
      rw [this, hFg _ a ha h0 h1 _ (hsu _ _ hp.1)]; group)
    (by rintro δ ⟨a, ha, h0, h1⟩; exact diag_zpow_and_row.2 hx h1)
    isCompact_singleton (singleton_subset_iff.2 ((hM _).2 (hsu _ _ (show (0 : ℝ) < 1 from one_pos)))) subset_rfl
    (fun p hp => by
      have hq : 0 < (H • p) 2 := hsu _ p hp.1
      obtain ⟨b1, b2, b3, b4⟩ := hent ((H • p) 0) ((H • p) 1) _ hq
      obtain ⟨i0, i1, i2, i3⟩ := inv_entries (F (H • p))
      have e : H * (H⁻¹ * (F (H • p))⁻¹ * H) * H⁻¹ = (F (H • p))⁻¹ := by group
      refine ⟨H⁻¹ * (F (H • p))⁻¹ * H, ⟨1 / Real.sqrt ((H • p) 2), one_div_pos.2 (Real.sqrt_pos.2 hq), ?_, ?_⟩, ?_⟩
      · rw [e, i0, hF _ hq, b4]; push_cast; rfl
      · rw [e, i2, hF _ hq, b3, neg_zero]
      · show _ = _
        rw [mul_smul, mul_smul, inv_smul_eq_iff.2 (hFo _ (hsu _ p hp.1)).symm])
  have hsub : idealNbhd h (horoTube 0 s) ⊆ idealNbhd h (horoTube 0 0) := fun p hp => (hM p).2 hp.1
  refine ⟨β, l, K, ⟨(idealNbhd_space le_rfl hs h).2.1, fun i j => (hβ.smooth i j).mono hsub, fun p hp => ?_⟩, hl.mono hsub,
    fun p hp => he p (hsub hp), fun p hp => (hK p (hsub hp)).1, fun p hp => (hK p (hsub hp)).2.1, fun p hp => (hK p (hsub hp)).2.2⟩
  obtain ⟨h1, h2⟩ := (hmem hs p).1 hp
  have hq : 0 < (H • p) 2 := hsu _ p h1
  have h3 := hu ((H • p) 0) ((H • p) 1) ((H • p) 2) hq (by linarith)
  have h4 : (![(H • p) 0, (H • p) 1, (H • p) 2] : Fin 3 → ℝ) = H • p := by funext i; fin_cases i <;> rfl
  rw [h4, inv_smul_smul, ← hF _ hq] at h3
  exact h3.trans (hβ.same p (hsub hp))

end QOU.HyperbolicVolume.Neumann
