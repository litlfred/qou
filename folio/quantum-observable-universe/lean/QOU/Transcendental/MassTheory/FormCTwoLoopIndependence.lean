import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCCoeffPhaseSpace
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.GaugeLineSlot
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeContentUnique
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.EvenPartConvergesTo
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotConvergesTo
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCSecondRoot
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCCoeffNoEvenExtension
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCExcludesTwoModesAndFermi
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.EvenPartHasDerivAt
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.TwoLoopCoefficientFree

/-!
# The two-loop coefficient of `1/α`: what the other terms leave open

Write `T(q) = q[9][10] + 2/(3π)`, `H = [2]/(8π)`, `h = q − q⁻¹`, and consider
`1/α = T + α H (1 − h² α) + c α²`. The two-loop conjecture is `c = H Δ/(8π)` with
`Δ = ζ(3) − Li₃(q⁻²)`. Audit: `docs/audits/2026-12-23-two-loop-alpha-independence.md`.

* **Free coefficient.** For `q > 1` and every `c ≥ 0` there is one solution with `0 < α`, `T α ≤ 1`
  (`existsUnique_window`), and `α` determines `c` (`coeff_injective`). So the other terms do not
  decide the conjecture (`independent`).
* **All of it in one statement.** `two_loop_coefficient_free` bundles `existsUnique_window`,
  `coeff_injective`, `independent` and the ring statement
  `QOU.Electromagnetism.ZeroModeReadingFree.twoLoop_coeff_existsUnique` (`prop:two-loop-coefficient-free`).
* **The conjecture names one coupling** once `T α ≤ 1` is part of it (`FormCInWindow`,
  `formCInWindow_existsUnique`). With `α > 0` alone there is a second solution as soon as
  `π < 48 h` (`formC_second_root`).
* **Bar parity.** Near `q = 1` the coefficient agrees with no function that is invariant under
  `q ↦ q⁻¹` and differentiable at `q = 1` (`formCCoeff_no_even_extension`). The odd part of the
  defect is `(π²/3)ħ − (2/3)ħ³`, `ħ = log q` (`deltaB3_eq_odd_add_even`, `evenPart_neg`,
  `evenPart_hasDerivAt`).
* **One Bose mode.** The quantum plane gives `2Δ` and one Fermi mode gives less than `Δ`; both
  contradict the conjecture (`formC_excludes_two_modes_and_fermi`).
* **The mode content is forced.** At any one `q > 1`, `b` Bose and `f` Fermi modes give `Δ` only for
  `b = 1`, `f = 0` (`mode_content_unique`).
* **A gauge field has that content.** On the contact space (a plane and the Reeb direction) a massless
  gauge field has one transverse mode
  (`QOU.Observations.PhotonPolarisationCount.contactTransverseEquiv`), so if it is
  Bose its slot is `Δ` (`gauge_line_slot`).
* **The second loop factor.** `c` is `H/4` times the free energy per unit area of that mode
  (`formCCoeff_eq_phase_space`): the `π` in `1/(8π)` is the count of plane modes, and `1/4` is left.

The ordered-ring statement about the cubic is `QOU.Core.TwoLoopCubicWindow`. No measured value enters.
-/
