import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.GammaChordOfMemAlpha

/-
  `wedgeAt` is acute-ONLY by construction — the obtuse case cannot be obtained
  by substituting an obtuse half-angle (bean `qou-w3eg`, H4-5).

  WHY THIS FILE EXISTS.  The obtuse case of Milnor's identity needs a
  replacement for the wedge subtending the obtuse angle, and the tempting move
  is to reuse `wedgeAt R θ ψ` at `ψ > π/2` and let the geometry supply Milnor's
  minus sign.  **That does not work, and this file proves why** — so that a
  later agent does not spend a session discovering it.

  `wedgeAt R θ ψ` is
  `{w | ⟨w,u_θ⟩ < R cos ψ ∧ |⟨w,v_θ⟩| < ⟨w,u_θ⟩ · tan ψ}`
  (`OrthoschemeRotation.lean`), whose docstring calls it "the open isoceles
  triangle with apex at the circumcentre, apex angle `2ψ`".  For `ψ ∈ (π/2, π)`
  we have `tan ψ < 0`, and since `|⟨w,v_θ⟩| ≥ 0` the second conjunct forces
  `⟨w,u_θ⟩ < 0`: every point of the set lies **strictly on the far side of the
  circumcentre**, so the set opens away from the apex rather than towards it.
  Together with `⟨w,u_θ⟩ < R cos ψ < 0` (unbounded below) it is not a triangle
  at all.

  So the acuteness hypotheses carried throughout the wedge machinery
  (`hypVolume_chimney_wedgeAt`, `disjoint_wedgeAt_adjacent`, the tiling) are
  **structural, not technical** — they are what make `wedgeAt` denote the object
  its name claims.

  WHAT THE OBTUSE CASE ACTUALLY NEEDS instead: the wedge in the OPPOSITE
  direction with the ACUTE half-angle `π − γ = α + β`, SUBTRACTED —

      inscribedTriangle R t α β γ
        =ᵐ (wedgeAt R (t+2γ+α) α ∪ wedgeAt R (t+2γ+2α+β) β)
             \ wedgeAt R (t+γ+π) (π−γ)

  every half-angle on the right being acute when `γ` is obtuse, which is the
  set-level counterpart of `IdealTetObtuseReduction.lob_sum_eq_reflected`.  That
  identity is measured (zero mismatches over ~117k grid points,
  `computations/milnor_obtuse_wedge_decomposition_probe.py`) and is **not**
  proved here.

  Nothing in this file asserts anything about a volume.

  Archimedean (ℝ): `Real.tan`, `Real.pi`, ordering — §7c.

  -- Ref: [milnor1982] https://doi.org/10.1090/S0273-0979-1982-14958-8
  -- Ref: [leitner2026] bean qou-w3eg (H4-5 obtuse)

The earlier steps of this file are a chain of modules under `ObtuseWedgeDegenerate/`, one
archimedean step each (issue #12834).

Archimedean step: T3 gamma_chord_of_mem_beta
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The `γ`-chord for a point of `W_β` outside `W_sub`.**  Mirror: the upper
edge is shared with `W_sub`, and the lower is
`wedgeAt_beta_perp_lower_of_obtuse`. -/
theorem gamma_chord_of_mem_beta {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ wedgeAt R (t + 2 * γ + 2 * α + β) β)
    (hnot : w ∉ wedgeAt R (t + γ + π) (π - γ)) :
    w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) ≤ R * Real.cos γ := by
  obtain ⟨-, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  have hup : -(w.1 * Real.sin (t + 2 * π)) + w.2 * Real.cos (t + 2 * π) < 0 := by
    have h := wedgeAt_upper hβ0 hβ w hw
    rwa [show t + 2 * γ + 2 * α + β + β = t + 2 * π by linarith] at h
  exact gamma_chord_of_notMem_sub hα0 hβ0 hγ hsum
    (wedgeAt_beta_perp_lower_of_obtuse hα0 hβ0 hγ hsum w hw) hup hnot

end QOU.Archimedean.HyperbolicVolume
