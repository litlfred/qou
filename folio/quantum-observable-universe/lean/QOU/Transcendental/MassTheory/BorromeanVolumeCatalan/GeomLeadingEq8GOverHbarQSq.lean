import QOU.Transcendental.MassTheory.BorromeanVolumeCatalan.VolB3NumericalBoundsViaCatalan

/-!
# `BorromeanVolumeCatalan`, step 5 of 7: `geom_leading_eq_8G_over_hbar_q_sq`

Split from `QOU.Transcendental.MassTheory.BorromeanVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanVolumeCatalan.lean`.

Archimedean step: T1 geom_leading_eq_8G_over_hbar_q_sq
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- The proton/neutron VolDensity base factor `Vol(𝓑₃)/ℏ_q²` at the
    substrate is `8·G · q²/(q−1)²`, a rational function in (q, G).

    This is the LEADING factor of the canonical mass formula
    `m(𝓑₃) = m_e · VolDensity(𝓑₃) = m_e · (8G/ℏ_q²) · linking_weight(q)`.

    -- Ref: [leitner2026] see `computations/_li_2_q_util.vol_density_borromean`
            for the production implementation; this theorem is the
            categorical statement of its first factor. -/
theorem geom_leading_eq_8G_over_hbar_q_sq (q : ℝ) (hq : q > 1) :
    vol_B3 / ((q - 1) / q) ^ 2 = 8 * catalan_G * q ^ 2 / (q - 1) ^ 2 := by
  rw [vol_B3_eq_8_catalan]
  field_simp

end QOU.Archimedean
