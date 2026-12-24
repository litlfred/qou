import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.IsLoopInvMul

/-!
# Milnor's invariant of a three-component link exists and is unique: `of_zeta`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `of_zeta`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The integer `ζ` is even** if it is divisible by `2r` on two meridians. -/
theorem IsLoopInv.of_zeta {D : (E3 → ℍ[ℝ]) → ℤ} {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {b : Off X Y}
    {P Q : PathHom (Off X Y) ℤ} (lk : IsLk X Y r P Q) {ζ : (ℝ → S3) → ℤ} (hζ : IsZeta X Y b r D ζ) {c c' : Path b b} (c1 : P.val c = 0) (c2 : Q.val c = 1)
    (c1' : P.val c' = 1) (c2' : Q.val c' = 0) (z1 : 2 * r ∣ ζ (pLoop c)) (z2 : 2 * r ∣ ζ (pLoop c')) : IsLoopInv X Y r D b P Q ζ := by
  haveI := pathConnected_off h
  have zm : ∀ {n : ℤ}, 2 * r ∣ n → ((n : ℤ) : ZMod 2) = 0 := fun hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).2 ((Dvd.intro _ rfl).trans hn)
  obtain ⟨F, hF⟩ := exists_pathHom (b := b) (χ := fun γ => (ζ (pLoop γ) : ZMod 2))
    (fun γ γ' => by
      have := zm (IsLoopInv.mul lk hζ γ γ')
      push_cast at this
      rw [show (2 : ZMod 2) = 0 from rfl, zero_mul, sub_zero] at this
      exact sub_eq_zero.1 this)
    fun hh => by
      have := zm (hζ.htp (baseLoop_pLoop _) (baseLoop_pLoop _) (loopHtp_pLoop hh))
      push_cast at this
      exact sub_eq_zero.1 this
  obtain ⟨α, β, hc⟩ := exists_coeff h hr lk F
  have a0 : α = 0 := by have := hc _ c; rw [hF, zm z1, c1, c2] at this; simpa using this.symm
  have b0 : β = 0 := by have := hc _ c'; rw [hF, zm z2, c1', c2'] at this; simpa using this.symm
  refine ⟨lk, hζ, fun γ => (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 ?_⟩
  have := hc _ γ
  rw [hF, a0, b0, smul_zero, smul_zero, add_zero] at this
  exact this

end QOU.TripleLinking
