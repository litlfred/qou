import QOU.Transcendental.QCalculus.PhiBFibreExtension.ExtensionNeZeroOnAxis
import QOU.Transcendental.QCalculus.PhiBFibreExtension.IsEmptyPhiBFibreExtension
import QOU.Transcendental.QCalculus.PhiBFibreExtension.PhiBFibreExtensionOfPos

/-!
# The real integral as the axis values of Faddeev's quantum dilogarithm

`PhiBFibreExtension b` says that the real integral `phiB b`
(`QOU.MathlibExt.FaddeevPhiBRealIntegral`) is the restriction to the real axis of a
total function `Φ : ℂ → ℂ` satisfying the two modular-double shift equations (`FaddeevPhi`).

What is proved, for real `b > 0`:

* `Complex.Faddeev.phiB_eq_extension_inv`: `phiB b x` is the reciprocal of the exponential of
  Faddeev's contour integral, continued by its shift equation, at `(b + 1/b)/2 - ix`. This is the
  identity between the real integral and the contour integral, with no condition on `b`.
* `Complex.Faddeev.phiBFibreExtensionOfPos`: the class is inhabited unless `b²` is a ratio of two odd
  positive integers.
* `Complex.Faddeev.isEmpty_phiBFibreExtension`: at a ratio of two odd positive integers (for example
  `b = 1`) it is empty. There a pole of `Φ_b` meets a zero of the shift factor `1 + e^{2πbz}`, the
  meromorphic identity reads `0 · ∞`, and the unguarded field `shift_b` of `FaddeevPhi` forces the value
  `0` at the origin.

The derived theorems show the class is rigid rather than decorative: any
extension is pinned by the constructed `phiB` on the real axis AND on the
`ib`-shifted lattice lines (via quasi-periodicity), and it can never vanish on
the real axis (unimodularity of the constructed phase) — so the zero lattice
of a genuine extension is strictly off-axis, matching the known analytic
structure of the Faddeev integral.

-- Ref: [faddeev1995] Faddeev, Lett. Math. Phys. 34 (1995) 249. https://doi.org/10.1007/BF01872779
-- Ref: [leitner2026] conj:algebraic-geometric-dilog-equivalence; docs/audits/2026-07-13-phib-proof-status-and-monodromy-datum-gap-audit.md §G1

The earlier steps of this file are a chain of modules under `PhiBFibreExtension/`, one
archimedean step each (issue #12834).

Archimedean step: T3 extension_mul_conj_on_axis
-/

namespace QOU.MathlibExt

open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.MathlibExt.FaddeevPhiBRealIntegral

variable {b : ℝ}
/-- **σ-unitarity transfers to the axis values of any extension (derived).** -/
theorem extension_mul_conj_on_axis [hext : PhiBFibreExtension b] (x : ℝ) :
    hext.Φ (x : ℂ) * (starRingEnd ℂ) (hext.Φ (x : ℂ)) = 1 := by
  rw [hext.extends_phiB x]
  exact phiB_mul_conj b x

end QOU.MathlibExt
