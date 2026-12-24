import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhiBMulConj

/-!
# `PhiBFibreExtension`, step 1 of 3: `offAxis_bridge`

Split from `QOU.Transcendental.QCalculus.PhiBFibreExtension` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBFibreExtension.lean`.

Archimedean step: T3 offAxis_bridge
-/

namespace QOU.MathlibExt

open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **The fibre-branch extension.**  The
    constructed real-integral `phiB b` extends to a full Faddeev `Φ_b` on the
    fibre branch: a function `Φ : ℂ → ℂ` that (i) restricts to `phiB b` on
    the real axis and (ii) satisfies the two modular-double shift equations.
    Inhabited for every `b > 0` whose square is not a ratio of two odd positive integers
    (`Complex.Faddeev.phiBFibreExtensionOfPos`), and empty at those ratios
    (`Complex.Faddeev.isEmpty_phiBFibreExtension`).
    (`0 < b` puts the real `b` in `FaddeevPhi`'s `Re b > 0` scope.) -/
-- Ref: [leitner2026] docs/audits/2026-07-13-phib-proof-status-and-monodromy-datum-gap-audit.md §G1
class PhiBFibreExtension (b : ℝ) where
  /-- The extension. -/
  Φ : ℂ → ℂ
  /-- (i) It restricts to the constructed real integral on the real axis. -/
  extends_phiB : ∀ x : ℝ, Φ (x : ℂ) = phiB b x
  /-- (ii) It satisfies the Faddeev modular-double shift equations. -/
  faddeev : FaddeevPhi (b : ℂ) Φ

variable {b : ℝ}

/-- **Off-axis bridge (derived).**  Quasi-periodicity pins the extension on
    the `+ib`-shifted line in terms of the CONSTRUCTED `phiB` values on the
    real axis: the identification is rigid along the `b`-lattice, not free. -/
theorem offAxis_bridge [hext : PhiBFibreExtension b] (x : ℝ) :
    phiB b x
      = (1 + Complex.exp (Complex.I * (Real.pi : ℂ) * ((b : ℂ)) ^ 2)
          * Complex.exp (2 * (Real.pi : ℂ) * (b : ℂ) * (x : ℂ)))
        * hext.Φ ((x : ℂ) + Complex.I * (b : ℂ)) := by
  haveI := hext.faddeev
  rw [← hext.extends_phiB x]
  exact phi_b_quasiperiod (x : ℂ)

end QOU.MathlibExt
