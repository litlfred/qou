import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.DisjointWedgeAtObtusePair

/-!
# `ObtuseWedgeDegenerate`, step 9 of 18: `wedgeAt_lt_chord_shift`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_lt_chord_shift
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ### The missing chord helper: a wedge fits under the chord of any SHRUNK
half-angle, in the correspondingly rotated direction

`wedgeAt_lt_chord_next` / `_prev` place a wedge under the chords of its two
NEIGHBOURS, at directions `θ ± ψ ± ψ'`.  The obtuse decomposition needs
something they cannot give: the chord of a SUB-angle of the wedge's own,
at direction `θ − δ`.  Solving `θ − ψ − ψ' = θ − δ` forces `ψ' = δ − ψ ≤ 0`,
and both existing lemmas require `0 < ψ'` — which is why this step has no
existing helper.

The statement: for `w` in the wedge of half-angle `ψ` about `θ`, and any
`0 ≤ δ ≤ ψ`,

    ⟨w, u_{θ−δ}⟩  <  R cos (ψ − δ).

Sharp at `δ = 0` (the wedge's own chord) and at `δ = ψ`, where the bound `R`
is attained in the limit at the wedge's far vertex on that side.

The certificate is the same shape as the two existing chord lemmas, and it is
*simpler* than theirs: writing `S = ⟨w,u_θ⟩` and `P = ⟨w,v_{θ−ψ}⟩`,

  cos ψ · (R cos(ψ−δ) − ⟨w,u_{θ−δ}⟩)
      = cos(ψ−δ) · (R cos ψ − S)  +  P · sin δ,

which is a pure `ring` identity once the angle-differences are expanded — no
Pythagorean rewrite is needed, unlike `wedgeAt_lt_chord_next`/`_prev`.  Both
summands on the right are non-negative (the first strictly), the first from the
wedge's own chord bound and the second from `wedgeAt_lower`. -/
theorem wedgeAt_lt_chord_shift {R θ ψ δ : ℝ}
    (hψ0 : 0 < ψ) (hψ : ψ < π / 2) (hδ0 : 0 ≤ δ) (hδ : δ ≤ ψ) :
    ∀ w ∈ wedgeAt R θ ψ,
      w.1 * Real.cos (θ - δ) + w.2 * Real.sin (θ - δ) < R * Real.cos (ψ - δ) := by
  intro w hw
  have hπ : 0 < π := Real.pi_pos
  have hcψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hcψ' : 0 < Real.cos (ψ - δ) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsδ : 0 ≤ Real.sin δ :=
    Real.sin_nonneg_of_nonneg_of_le_pi hδ0 (by linarith)
  have hP : 0 < -(w.1 * Real.sin (θ - ψ)) + w.2 * Real.cos (θ - ψ) :=
    wedgeAt_lower hψ0 hψ w hw
  have hG : 0 < R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ) := by
    have := hw.1; linarith
  have key :
      Real.cos ψ * (R * Real.cos (ψ - δ)
          - (w.1 * Real.cos (θ - δ) + w.2 * Real.sin (θ - δ)))
        = Real.cos (ψ - δ) * (R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ))
          + (-(w.1 * Real.sin (θ - ψ)) + w.2 * Real.cos (θ - ψ)) * Real.sin δ := by
    simp only [Real.sin_sub, Real.cos_sub]
    ring
  nlinarith [mul_pos hcψ' hG, mul_nonneg hP.le hsδ]

end QOU.Archimedean.HyperbolicVolume
