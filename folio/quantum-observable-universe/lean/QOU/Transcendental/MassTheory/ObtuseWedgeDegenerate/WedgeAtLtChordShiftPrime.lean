import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtSubLtChordAlpha

/-!
# `ObtuseWedgeDegenerate`, step 11 of 18: `wedgeAt_lt_chord_shift'`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_lt_chord_shift'
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The mirror shift**, in the `+δ` direction.  Same bound `R cos(ψ − δ)`,
but the positive quantity in the certificate is now `−⟨w,v_{θ+ψ}⟩`, supplied by
`wedgeAt_upper`, where `wedgeAt_lt_chord_shift` used `wedgeAt_lower`:

  cos ψ · (R cos(ψ−δ) − ⟨w,u_{θ+δ}⟩)
      = cos(ψ−δ) · (R cos ψ − S)  +  (−⟨w,v_{θ+ψ}⟩) · sin δ

Derived rather than assumed from symmetry — the two lemmas consume *different*
edge bounds, so neither follows from the other by a rewrite. -/
theorem wedgeAt_lt_chord_shift' {R θ ψ δ : ℝ}
    (hψ0 : 0 < ψ) (hψ : ψ < π / 2) (hδ0 : 0 ≤ δ) (hδ : δ ≤ ψ) :
    ∀ w ∈ wedgeAt R θ ψ,
      w.1 * Real.cos (θ + δ) + w.2 * Real.sin (θ + δ) < R * Real.cos (ψ - δ) := by
  intro w hw
  have hπ : 0 < π := Real.pi_pos
  have hcψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hcψ' : 0 < Real.cos (ψ - δ) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsδ : 0 ≤ Real.sin δ :=
    Real.sin_nonneg_of_nonneg_of_le_pi hδ0 (by linarith)
  have hQ : 0 < -(-(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ)) := by
    have := wedgeAt_upper hψ0 hψ w hw; linarith
  have hG : 0 < R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ) := by
    have := hw.1; linarith
  have key :
      Real.cos ψ * (R * Real.cos (ψ - δ)
          - (w.1 * Real.cos (θ + δ) + w.2 * Real.sin (θ + δ)))
        = Real.cos (ψ - δ) * (R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ))
          + (-(-(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ))) * Real.sin δ := by
    simp only [Real.sin_add, Real.cos_add, Real.cos_sub]
    ring
  nlinarith [mul_pos hcψ' hG, mul_nonneg hQ.le hsδ]

end QOU.Archimedean.HyperbolicVolume
