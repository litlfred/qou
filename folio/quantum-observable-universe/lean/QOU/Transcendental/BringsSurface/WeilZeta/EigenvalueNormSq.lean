import QOU.Transcendental.BringsSurface.WeilZeta.CastelnuovoSeveriBound

/-!
# `WeilZeta`, step 3 of 6: `eigenvalue_norm_sq`

Split from `QOU.Transcendental.BringsSurface.WeilZeta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WeilZeta.lean`.

Archimedean step: T3 eigenvalue_norm_sq
-/

set_option autoImplicit false
namespace QOU.AlgebraicSubstrate

/-- The functional equation + Castelnuovo–Severi together force
    |αᵢ|² = q (not just ≤).

    The functional equation gives |αᵢ| · |q/αᵢ| = q for paired
    eigenvalues, so |αᵢ|² ≥ q. Combined with CS, equality holds.
    See [rosen2002] Ch 5, proof of Thm 5.12.

    This step is *derived*, not assumed: it is the one piece of the Hasse–Weil
    argument the corpus proves itself. -/
-- Ref: [rosen2002] Rosen, "Number Theory in Function Fields," Springer GTM 210, 2002
theorem eigenvalue_norm_sq
    (Z : LocalQZetaFunction) [IsWeilZeta Z] (i : Fin 8)
    (h_cs : ‖Z.eigenvalues i‖ ^ 2 ≤ Z.q)
    (h_fe : ∃ j, Z.eigenvalues j = ↑Z.q / Z.eigenvalues i) :
    ‖Z.eigenvalues i‖ ^ 2 = Z.q := by
  obtain ⟨j, hj⟩ := h_fe
  have hq : 0 < Z.q := Z.q_pos
  have hnorm : ‖Z.eigenvalues i‖ ≠ 0 := norm_ne_zero_iff.mpr (Z.eigenvalues_ne_zero i)
  have hsq : (0 : ℝ) < ‖Z.eigenvalues i‖ ^ 2 := by positivity
  -- The paired eigenvalue has norm q / ‖αᵢ‖ …
  have hj_norm : ‖Z.eigenvalues j‖ = Z.q / ‖Z.eigenvalues i‖ := by
    rw [hj, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  -- … and Castelnuovo–Severi applies to it too, giving the reverse bound.
  have h_cs_j := castelnuovo_severi_bound Z j
  rw [hj_norm, div_pow, div_le_iff₀ hsq] at h_cs_j
  nlinarith [h_cs, h_cs_j, hq, hsq]

end QOU.AlgebraicSubstrate
