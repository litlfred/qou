import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.ExistsNearHtp
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.IHtpCharQ
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.IHtpTransHasDegs

/-!
# The degrees of the characteristic map along a continuous loop: `exists_hasDegs_charQ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

Archimedean step: T2 `exists_hasDegs_charQ`

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The degrees along a continuous loop exist**, and are the linking numbers of the loop. -/
theorem exists_hasDegs_charQ {X Y c : ℝ → S3} (h : CurvePair X Y) {r : ℤ} (hr : IsLink X Y r) (hc : PerCurve c) (o : ∀ s, c s ∈ Off X Y) :
    ∃ p q : ℤ, HasDegs (charQ X Y c) ![p, q, r] ∧
      ∀ γ : ℝ → S3, S3.ClosedCurve 1 γ → (∀ s ∈ Icc (0 : ℝ) 1, γ s = c s) → IsLink γ Y p ∧ IsLink γ X q := by
  obtain ⟨C, sC, pC, uC⟩ := hc.exists_smooth
  obtain ⟨ε, hε, hn⟩ := exists_near_htp h hc o
  have cC := fun n => closedCurve_of_smooth (sC n) (pC n).per
  have cX := closedCurve_of_smooth h.smoothX h.perX
  have cY := closedCurve_of_smooth h.smoothY h.perY
  have key : ∀ n, (∀ s, ‖(C n s).v - (c s).v‖ ≤ ε) → ∃ p q : ℤ, IsLink (C n) Y p ∧ IsLink (C n) X q ∧ HasDegs (charQ X Y c) ![p, q, r] := fun n hn' => by
    obtain ⟨H, cH, pH, oH, H0, H1, -⟩ := hn _ (pC n) hn'
    have oC : ∀ s, C n s ∈ Off X Y := fun s => H1 s ▸ oH _
    obtain ⟨p, hp⟩ := exists_isLink (cC n) cY fun s _ t _ => ((oC s).2 t).symm
    obtain ⟨q, hq⟩ := exists_isLink (cC n) cX fun s _ t _ => ((oC s).1 t).symm
    have sm := sphMap_charQ h.smoothX h.smoothY (sC n) h.perX h.perY (pC n).per h.disj (fun t u => (oC u).2 t) (fun u s => ((oC u).1 s).symm)
      (isLink_symm hp) hq hr
    have ht := iHtp_charQ h cH pH oH
    simp only [H0, H1] at ht
    exact ⟨p, q, hp, hq, ht.trans_hasDegs sm⟩
  have ev : ∀ᶠ n in atTop, ∀ s, ‖(C n s).v - (c s).v‖ ≤ ε := uC ε hε
  by_cases hg : ∃ γ : ℝ → S3, S3.ClosedCurve 1 γ ∧ ∀ s ∈ Icc (0 : ℝ) 1, γ s = c s
  · obtain ⟨γ, cγ, eγ⟩ := hg
    have near : ∀ {γ : ℝ → S3}, (∀ s ∈ Icc (0 : ℝ) 1, γ s = c s) → ∀ ε > 0, ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, ‖(C n s).v - (γ s).v‖ ≤ ε :=
      fun {γ} eγ ε hε => (uC ε hε).mono fun n hn s hs => by rw [eγ s hs]; exact hn s
    have tr : ∀ {γ Z : ℝ → S3}, S3.ClosedCurve 1 γ → (∀ s ∈ Icc (0 : ℝ) 1, γ s = c s) → S3.ClosedCurve 1 Z →
        (∀ s t, Z s ≠ c t) → ∀ᶠ n in atTop, ∀ m, IsLink (C n) Z m → IsLink γ Z m := fun {γ Z} cγ eγ cZ hd => by
      have hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ Z t := fun s hs t _ => by rw [eγ s hs]; exact (hd t s).symm
      obtain ⟨p, h1, h2⟩ := S3.exists_off_curves cγ cZ
      obtain ⟨m, hm⟩ := exists_isLink cγ cZ hd'
      filter_upwards [eventually_link_eq cγ cZ hd' h1 h2 cC (near eγ)] with n hn m' hm'
      have : (m' : ℝ) = m := (hm' p hn.1 h2).symm.trans (hn.2.trans (hm p h1 h2))
      rwa [Int.cast_injective this]
    obtain ⟨n, n1, n2, n3⟩ := (ev.and ((tr cγ eγ cY fun s t => (o t).2 s).and (tr cγ eγ cX fun s t => (o t).1 s))).exists
    obtain ⟨p, q, hp, hq, hG⟩ := key n n1
    refine ⟨p, q, hG, fun γ' cγ' eγ' => ?_⟩
    obtain ⟨n', n1', n2', n3', n4', n5'⟩ := (ev.and ((tr cγ eγ cY fun s t => (o t).2 s).and ((tr cγ eγ cX fun s t => (o t).1 s).and
      ((tr cγ' eγ' cY fun s t => (o t).2 s).and (tr cγ' eγ' cX fun s t => (o t).1 s))))).exists
    obtain ⟨p', q', hp', hq', -⟩ := key n' n1'
    rw [(n2 p hp).unique cγ cY (n2' p' hp'), (n3 q hq).unique cγ cX (n3' q' hq')]
    exact ⟨n4' p' hp', n5' q' hq'⟩
  · obtain ⟨n, hn'⟩ := ev.exists
    obtain ⟨p, q, -, -, hG⟩ := key n hn'
    exact ⟨p, q, hG, fun γ cγ eγ => absurd ⟨γ, cγ, eγ⟩ hg⟩

end QOU.TripleLinking
