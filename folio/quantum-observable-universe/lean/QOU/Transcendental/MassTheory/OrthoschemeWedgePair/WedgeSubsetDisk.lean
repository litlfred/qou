import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.LobNonnegOfLtPiDivTwo

/-!
# `OrthoschemeWedgePair`, step 11 of 13: `wedge_subset_disk`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T3 wedge_subset_disk
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 5. H4-5b — the wedge value -/

/-- The wedge lies strictly inside the disk.

`|y| < x tan ψ` and `x < R cos ψ` give `x² + y² < x²(1 + tan²ψ) = x²/cos²ψ < R²`.
Its two far vertices are ON the circle, but the wedge is open.

No `0 < R` hypothesis: for `R ≤ 0` the wedge is empty (`0 < x < R cos ψ` is
unsatisfiable) and the statement holds vacuously. -/
theorem wedge_subset_disk {R ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∀ w ∈ wedge R ψ, w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
  intro w hw
  have hπ : 0 < π := Real.pi_pos
  have hx : 0 < w.1 := wedge_fst_pos hψ0 hψ hw
  obtain ⟨hxlt, habs⟩ := hw
  have hcosψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hpyth := Real.sin_sq_add_cos_sq ψ
  rw [Real.tan_eq_sin_div_cos] at habs
  -- `|y| cos ψ < x sin ψ`
  have hy' : |w.2| * Real.cos ψ < w.1 * Real.sin ψ := by
    rw [show w.1 * (Real.sin ψ / Real.cos ψ) = w.1 * Real.sin ψ / Real.cos ψ by ring,
      lt_div_iff₀ hcosψ] at habs
    exact habs
  have habs2 : |w.2| ^ 2 = w.2 ^ 2 := sq_abs w.2
  have hsq : w.2 ^ 2 * Real.cos ψ ^ 2 < w.1 ^ 2 * Real.sin ψ ^ 2 := by
    have h := mul_self_lt_mul_self (by positivity : (0:ℝ) ≤ |w.2| * Real.cos ψ) hy'
    nlinarith [h, habs2]
  have hx2 : w.1 ^ 2 < R ^ 2 * Real.cos ψ ^ 2 := by nlinarith
  nlinarith [hsq, hx2, hpyth, sq_nonneg (Real.cos ψ)]

end QOU.Archimedean.HyperbolicVolume
