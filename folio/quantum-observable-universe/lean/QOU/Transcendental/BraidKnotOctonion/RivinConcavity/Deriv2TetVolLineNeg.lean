import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.HasDerivAtTetVolLine
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 9 of 10: `deriv2_tetVolLine_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv2_tetVolLine_neg
-/

namespace QOU.Knot.Rivin

open Real

/-- **The second derivative along the line is `−cotQuadratic`, hence negative.**
This is where `Λ″ = −cot` and `cot_quadratic_pos` meet. -/
theorem deriv2_tetVolLine_neg {α β γ u v w t : ℝ}
    (hsum : α + β + γ = π) (htan : u + v + w = 0) (hne : ¬(u = 0 ∧ v = 0))
    (ht : t ∈ tetLineDomain α β γ u v w) :
    deriv^[2] (tetVolLine α β γ u v w) t < 0 := by
  obtain ⟨h1, h2, h3⟩ := ht
  have hs := tetLine_sum α β γ u v w t hsum htan
  have b1 : α + t * u < π := by linarith
  have b2 : β + t * v < π := by linarith
  have b3 : γ + t * w < π := by linarith
  -- the domain is open, so `deriv` agrees with the formula near `t`
  have hopen : IsOpen (tetLineDomain α β γ u v w) := by
    have : tetLineDomain α β γ u v w
        = (fun s : ℝ => α + s * u) ⁻¹' (Set.Ioi 0)
          ∩ ((fun s : ℝ => β + s * v) ⁻¹' (Set.Ioi 0)
            ∩ (fun s : ℝ => γ + s * w) ⁻¹' (Set.Ioi 0)) := by
      ext s; simp [tetLineDomain]
    rw [this]
    exact ((isOpen_Ioi.preimage (by fun_prop)).inter
      ((isOpen_Ioi.preimage (by fun_prop)).inter (isOpen_Ioi.preimage (by fun_prop))))
  have hev : deriv (tetVolLine α β γ u v w)
      =ᶠ[nhds t] fun s : ℝ => -Real.log (2 * Real.sin (α + s * u)) * u
        + -Real.log (2 * Real.sin (β + s * v)) * v
        + -Real.log (2 * Real.sin (γ + s * w)) * w := by
    filter_upwards [hopen.mem_nhds ⟨h1, h2, h3⟩] with s hs'
    exact (hasDerivAt_tetVolLine hsum htan hs').deriv
  -- differentiate the formula
  have i1 : HasDerivAt (fun s : ℝ => α + s * u) u t := by
    simpa using ((hasDerivAt_id t).mul_const u).const_add α
  have i2 : HasDerivAt (fun s : ℝ => β + s * v) v t := by
    simpa using ((hasDerivAt_id t).mul_const v).const_add β
  have i3 : HasDerivAt (fun s : ℝ => γ + s * w) w t := by
    simpa using ((hasDerivAt_id t).mul_const w).const_add γ
  have d1 := ((hasDerivAt_neg_log_two_sin h1 b1).comp t i1).mul_const u
  have d2 := ((hasDerivAt_neg_log_two_sin h2 b2).comp t i2).mul_const v
  have d3 := ((hasDerivAt_neg_log_two_sin h3 b3).comp t i3).mul_const w
  have hd2 : HasDerivAt (deriv (tetVolLine α β γ u v w))
      (-(Real.cos (α + t * u) / Real.sin (α + t * u)) * u * u
        + -(Real.cos (β + t * v) / Real.sin (β + t * v)) * v * v
        + -(Real.cos (γ + t * w) / Real.sin (γ + t * w)) * w * w) t :=
    ((d1.add d2).add d3).congr_of_eventuallyEq hev
  have hq := cot_quadratic_pos (α := α + t * u) (β := β + t * v) (γ := γ + t * w)
    h1 h2 h3 hs (by linarith : u + v + w = 0) hne
  unfold cotQuadratic at hq
  have : deriv^[2] (tetVolLine α β γ u v w) t
      = -(Real.cos (α + t * u) / Real.sin (α + t * u) * u ^ 2
        + Real.cos (β + t * v) / Real.sin (β + t * v) * v ^ 2
        + Real.cos (γ + t * w) / Real.sin (γ + t * w) * w ^ 2) := by
    rw [Function.iterate_succ, Function.iterate_one, Function.comp_apply, hd2.deriv]; ring
  rw [this]
  linarith

end QOU.Knot.Rivin
