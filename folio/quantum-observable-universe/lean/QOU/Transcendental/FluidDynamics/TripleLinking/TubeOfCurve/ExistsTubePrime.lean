import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ClosedCurveE3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ClosedCurveRing3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ExistsTube
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.TubeRingOff

/-!
# The circle around a regular curve has the linking number one: `exists_tube'`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `exists_tube'`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- Tubes exist at every point of the curve. -/
theorem exists_tube' {ξ η : ℝ → E3} (sξ : ContDiff ℝ 1 ξ) (pξ : ∀ s, ξ (s + 1) = ξ s) (hη : ClosedCurve 1 η) (pη : ∀ s, η (s + 1) = η s)
    (dis : ∀ s t, ξ s ≠ η t) (inj : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, ξ s = ξ t → s = t) (reg : ∀ s, deriv ξ s ≠ 0) (s₀ : ℝ) :
    ∃ t : Tube (range ξ ∪ range η) (ξ s₀), ∃ ρ₁ > 0, ρ₁ ≤ t.r₀ ∧ ∀ ρ, 0 < ρ → ρ < ρ₁ →
      gaussInt 1 1 ξ (ring3 (ξ s₀) t.N t.M ρ) = 1 ∧ gaussInt 1 1 η (ring3 (ξ s₀) t.N t.M ρ) = 0 := by
  have hp : Function.Periodic ξ 1 := pξ
  let k := s₀ - 1 / 2
  let ζ : ℝ → E3 := fun s => ξ (s + k)
  have rζ : range ζ = range ξ := by
    ext y; constructor
    · rintro ⟨s, rfl⟩; exact ⟨_, rfl⟩
    · rintro ⟨s, rfl⟩; exact ⟨s - k, by simp [ζ]⟩
  have sζ : ContDiff ℝ 1 ζ := sξ.comp (contDiff_id.add contDiff_const)
  have pζ : ∀ s, ζ (s + 1) = ζ s := fun s => by simp only [ζ]; rw [show s + 1 + k = s + k + 1 by ring, pξ]
  have inj' : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, ζ s = ζ t → s = t := fun s hs t ht e => by
    have fr : ∀ s, ξ s = ξ (Int.fract s) := fun s => by rw [Int.fract]; simpa using (hp.sub_int_mul_eq ⌊s⌋ (x := s)).symm
    have h1 := inj _ ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩ _ ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩ ((fr (s + k)).symm.trans (e.trans (fr (t + k))))
    obtain ⟨z, hz⟩ := Int.fract_eq_fract.1 h1
    have h2 : s - t = z := by linarith
    have h3 : (z : ℝ) < 1 := by linarith [hs.2, ht.1]
    have h4 : (-1 : ℝ) < z := by linarith [hs.1, ht.2]
    have h5 : z = 0 := by have : z < 1 := by exact_mod_cast h3
                          have : -1 < z := by exact_mod_cast h4
                          omega
    rw [h5] at h2; push_cast at h2; linarith
  have half : ζ (1 / 2) = ξ s₀ := by simp only [ζ, k]; congr 1; ring
  have H := exists_tube sζ pζ hη pη (fun s t => dis _ _) inj' (s₀ := 1 / 2) (by constructor <;> norm_num)
    (by simp only [ζ]; rw [deriv_comp_add_const]; exact reg _)
  rw [rζ, half] at H
  obtain ⟨t, ρ₁, h1, h2⟩ := H
  refine ⟨t, min ρ₁ t.r₀, lt_min h1 t.r₀_pos, min_le_right _ _, fun ρ h3 h4 => ⟨?_, (h2 ρ h3 (h4.trans_le (min_le_left _ _))).2⟩⟩
  refine Eq.trans ?_ (h2 ρ h3 (h4.trans_le (min_le_left _ _))).1
  have := gaussInt_deform (a := 1) (b := 1) (Γ := fun τ s => ξ (s + τ * k)) (H := fun _ => ring3 (ξ s₀) t.N t.M ρ)
    (sξ.continuous.comp (f := fun q : ℝ × ℝ => q.2 + q.1 * k) (by fun_prop)).continuousOn
    ((closedCurve_ring3 _ _ _ ρ).cont.comp continuousOn_snd fun q hq => hq.2)
    (fun τ _ => closedCurveE3 (sξ.comp (contDiff_id.add contDiff_const)) (by show ξ (1 + τ * k) = ξ (0 + τ * k); rw [add_comm (1 : ℝ), pξ, zero_add]))
    (fun _ _ => closedCurve_ring3 _ _ _ ρ) fun τ _ s _ u _ e => t.ring_off h3 (h4.trans_le (min_le_right _ _)) u (Or.inl ⟨_, e⟩)
  simpa only [zero_mul, add_zero, one_mul] using this

end QOU.TripleLinking
