import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.BaseLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.ExistsBasedSmooth
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.IsLoopInvMul
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.KnotPair
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.PLoopPathOf

/-!
# Milnor's invariant of a three-component link exists and is unique: `isMilnor_iff`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `isMilnor_iff`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

attribute [local instance] Path.Homotopic.setoid

namespace QOU.TripleLinking

namespace Link3

/-- **Milnor's invariant is `-ζ(Z) / 2`.** It exists and is unique when the linking numbers vanish modulo `d`. -/
theorem isMilnor_iff {D : (E3 → ℍ[ℝ]) → ℤ} (L : Link3) {p q r : ℤ} (hL : L.HasLinking p q r) {d : ℕ} (dp : (d : ℤ) ∣ p) (dq : (d : ℤ) ∣ q)
    (dr : (d : ℤ) ∣ r) {P Q : PathHom (Off L.X L.Y) ℤ} {ζ : (ℝ → S3) → ℤ} (h : IsLoopInv L.X L.Y r D (L.base : Off L.X L.Y) P Q ζ) (m : ZMod d) :
    L.IsMilnor d m ↔ ∃ k : ℤ, ζ L.Z = -(2 * k) ∧ m = k := by
  let b : Off L.X L.Y := L.base
  have kp := L.knotPair
  have cX := closedCurve_of_smooth L.hX.smooth L.hX.periodic
  have cY := closedCurve_of_smooth L.hY.smooth L.hY.periodic
  have cZ := closedCurve_of_smooth L.hZ.smooth L.hZ.periodic
  have zm : ∀ {n : ℤ}, r ∣ n → ((n : ℤ) : ZMod d) = 0 := fun hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).2 (dr.trans hn)
  choose κ hκ using h.even
  let zP : Path b b := pathOf L.baseLoop
  have rZ : L.Runs zP L.Z := fun s => rfl
  have zz : ζ (pLoop zP) = ζ L.Z := congrArg ζ (pLoop_pathOf L.baseLoop)
  let φ : Path.Homotopic.Quotient b b → Magnus (ZMod d) := Quotient.lift (fun c => ⟨Q.val c, P.val c, -(κ c : ZMod d)⟩) fun c c' hc => by
    have hc : c.Homotopic c' := hc
    have e := h.zeta.htp (baseLoop_pLoop c) (baseLoop_pLoop c') (loopHtp_pLoop hc)
    rw [hκ, hκ, ← mul_sub] at e
    have := zm ((mul_dvd_mul_iff_left two_ne_zero).1 e)
    push_cast at this
    (try dsimp only)
    rw [P.htp hc, Q.htp hc, sub_eq_zero.1 this]
  have φm : ∀ c c', φ (c.trans c') = φ c * φ c' := by
    rintro ⟨c⟩ ⟨c'⟩
    have e := IsLoopInv.mul h.lk h.zeta c c'
    rw [hκ, hκ, hκ, show 2 * κ (c.trans c') - (2 * κ c + 2 * κ c' - 2 * (Q.val c * P.val c')) = 2 * (κ (c.trans c') - (κ c + κ c' - Q.val c * P.val c')) by ring] at e
    have := zm ((mul_dvd_mul_iff_left two_ne_zero).1 e)
    push_cast at this
    show (⟨Q.val (c.trans c'), P.val (c.trans c'), -(κ (c.trans c') : ZMod d)⟩ : Magnus (ZMod d)) = ⟨Q.val c, P.val c, -(κ c : ZMod d)⟩ * ⟨Q.val c', P.val c', -(κ c' : ZMod d)⟩
    ext
    · simp [Q.trans]
    · simp [P.trans]
    · simp only [Magnus.mul_z]; linear_combination -this
  have φl : ∀ (c : Path b b) (γ : ℝ → S3), L.Runs c γ → S3.ClosedCurve 1 γ → ∀ k l : ℤ, IsLink γ L.X k → IsLink γ L.Y l → P.val c = l ∧ Q.val c = k :=
    fun c γ hc cγ k l hk hl => h.lk.of_link kp hL.2.2 c cγ (fun t => (hc t).symm) hl hk
  obtain ⟨eP, eQ⟩ := φl zP L.Z rZ cZ q p hL.2.1 (isLink_symm hL.1)
  have hz : ∀ c : Path b b, L.Runs c L.Z → c = zP := fun c hc => Path.ext (funext fun s => Subtype.ext (hc s))
  have dz : ∀ {n : ℤ}, (d : ℤ) ∣ n → ((n : ℤ) : ZMod d) = 0 := fun hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).2 hn
  have hm0 : L.IsMilnor d (-(κ zP : ZMod d)) := by
    refine ⟨φ, φm, fun c γ hc cγ k l hk hl => ?_, fun c hc => ?_⟩
    · obtain ⟨e1, e2⟩ := φl c γ hc cγ k l hk hl
      exact ⟨congrArg _ e2, congrArg _ e1⟩
    · rw [hz c hc]
      show (⟨Q.val zP, P.val zP, -(κ zP : ZMod d)⟩ : Magnus (ZMod d)) = _
      rw [eP, eQ, dz dp, dz dq]
  have uniq : ∀ m', L.IsMilnor d m' → m' = -(κ zP : ZMod d) := by
    rintro m' ⟨ψ, ψm, ψl, ψz⟩
    haveI : PathConnectedSpace (Off L.X L.Y) := pathConnected_off kp
    have ab : ∀ c : Path b b, (ψ (Path.Homotopic.Quotient.mk c)).a = Q.val c ∧ (ψ (Path.Homotopic.Quotient.mk c)).b = P.val c := fun c => by
      obtain ⟨C, hC, sC, hh⟩ := exists_based_smooth kp.curves c
      have cC := closedCurve_of_smooth sC hC.per.per
      obtain ⟨l, hl⟩ := exists_isLink cC cY fun s _ t _ => ((hC.off s).2 t).symm
      obtain ⟨k, hk⟩ := exists_isLink cC cX fun s _ t _ => ((hC.off s).1 t).symm
      have rC : L.Runs (pathOf hC) C := fun s => rfl
      obtain ⟨e1, e2⟩ := φl _ C rC cC k l hk hl
      erw [show ((Path.Homotopic.Quotient.mk c) : Path.Homotopic.Quotient b b) = (Path.Homotopic.Quotient.mk (pathOf hC)) from Path.Homotopic.Quotient.eq.2 hh, P.htp hh, Q.htp hh, e1, e2]
      exact ψl _ C rC cC k l hk hl
    obtain ⟨F, hF⟩ := @exists_pathHom (Off L.X L.Y) (ZMod d) _ _ (pathConnected_off kp) b (fun c => (ψ (Path.Homotopic.Quotient.mk c)).z - (φ (Path.Homotopic.Quotient.mk c)).z)
      (fun c c' => by
        have e1 := congrArg Magnus.z (ψm (Path.Homotopic.Quotient.mk c) (Path.Homotopic.Quotient.mk c'))
        have e2 := congrArg Magnus.z (φm (Path.Homotopic.Quotient.mk c) (Path.Homotopic.Quotient.mk c'))
        rw [Magnus.mul_z, (ab c).1, (ab c').2] at e1
        rw [Magnus.mul_z] at e2
        have e3 : (φ (Path.Homotopic.Quotient.mk c)).a = Q.val c := rfl
        have e4 : (φ (Path.Homotopic.Quotient.mk c')).b = P.val c' := rfl
        rw [e3, e4] at e2
        show (ψ (Path.Homotopic.Quotient.trans (Path.Homotopic.Quotient.mk c) (Path.Homotopic.Quotient.mk c'))).z - (φ (Path.Homotopic.Quotient.trans (Path.Homotopic.Quotient.mk c) (Path.Homotopic.Quotient.mk c'))).z = _
        rw [e1, e2]; ring)
      fun {c c'} hh => by
        (try dsimp only)
        erw [show ((Path.Homotopic.Quotient.mk c) : Path.Homotopic.Quotient b b) = (Path.Homotopic.Quotient.mk c') from Path.Homotopic.Quotient.eq.2 hh]
        rfl
    obtain ⟨α, β, hc⟩ := exists_coeff kp hL.2.2 h.lk F
    have := hc _ zP
    rw [hF, eP, eQ, ← Int.cast_smul_eq_zsmul (ZMod d), ← Int.cast_smul_eq_zsmul (ZMod d), dz dp, dz dq, zero_smul, zero_smul, add_zero] at this
    erw [ψz zP rZ] at this
    exact sub_eq_zero.1 this
  constructor
  · intro hm
    refine ⟨-κ zP, by rw [← zz, hκ]; ring, by rw [uniq m hm]; push_cast; rfl⟩
  · rintro ⟨k, hk, rfl⟩
    rw [← zz, hκ] at hk
    rw [show k = -κ zP by linarith]
    push_cast; exact hm0

end Link3

end QOU.TripleLinking
