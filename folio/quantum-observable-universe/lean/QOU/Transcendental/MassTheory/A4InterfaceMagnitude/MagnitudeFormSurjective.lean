import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.DetGMStar

/-!
# `A4InterfaceMagnitude`, step 7 of 9: `magnitude_form_surjective`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 magnitude_form_surjective
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- **(MAIN) The derived magnitude form is SURJECTIVE onto `(0, ∞)` in its one free
scalar.**  For every positive target `t`, there exists a per-pair bond magnitude
`m ∈ (0, 1/√5)` (equivalently `5m² < 1`) with `b₄(m) = t`, given by the closed form
`m = √((6 − √(16 + 20·e^{−t}))/10)`.

Consequence for the A=4 program: because `b₄(m)` attains EVERY positive value, matching an
AME target (`b₄ ≈ 9.243 MeV`, or `|μ₄| ≈ 4.591`, or `B(⁴He) ≈ 28.30`) does not constrain
the framework at all UNLESS an independent categorical driver fixes `m`.  The witness `m`
here is a function of the target `t` — an anchor-inversion = **FIT** — so this is a
reachability (NOT scope-(b) excluded) statement, never a derivation and never wired. -/
theorem magnitude_form_surjective (t : ℝ) (ht : 0 < t) :
    ∃ m : ℝ, 0 < m ∧ 5 * m ^ 2 < 1 ∧ b4 m = t := by
  set D : ℝ := Real.exp (-t) with hDdef
  have hD0 : 0 < D := Real.exp_pos _
  have hD1 : D < 1 := by rw [hDdef]; exact Real.exp_lt_one_iff.mpr (by linarith)
  refine ⟨Real.sqrt (uStar D), ?_, ?_, ?_⟩
  · -- 0 < √u* since 0 < u*
    exact Real.sqrt_pos.mpr (uStar_mem_Ioo D hD0 hD1).1
  · -- 5 m² < 1 since m² = u* < 1/5
    have husq : Real.sqrt (uStar D) ^ 2 = uStar D := Real.sq_sqrt (le_of_lt (uStar_mem_Ioo D hD0 hD1).1)
    have : uStar D < 1 / 5 := (uStar_mem_Ioo D hD0 hD1).2
    rw [husq]; linarith
  · -- b4 m = -log(detG m) = -log D = -(-t) = t
    have hdet : detG (Real.sqrt (uStar D)) = D := detG_mStar D hD0 hD1
    unfold b4
    rw [hdet, hDdef, Real.log_exp]
    ring

/-! ### Documented AME targets are all positive ⇒ all reachable (each match is a fit) -/

end QOU.MassTheory.A4InterfaceMagnitude
