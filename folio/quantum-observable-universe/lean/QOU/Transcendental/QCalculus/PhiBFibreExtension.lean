import QOU.Transcendental.QCalculus.PhiBFibreExtension.ExtensionNeZeroOnAxis

/-!
# The def↔contour identification as an honest conjecture class (G1 remainder)

The last analytic gap of the fibre-branch `Φ_b` construction: the constructed
real-integral `phiB` (`QOU.MathlibExt.FaddeevPhiBRealIntegral`) is numerically
pinned to the Faddeev contour integral to `8e-29`, but the identification has
had no Lean shape — the contour integral itself is outside Mathlib's reach.

This file gives the identification its honest §3b form **without** the
contour: the open claim is that `phiB b` is the restriction to the real axis
of a full `Φ : ℂ → ℂ` satisfying the two modular-double shift equations
(`FaddeevPhi`).  Those functional equations characterize the contour integral
up to the pentagon/Faddeev–Volkov rigidity (see
`QOU.QBeta.CyclicDilogPentagon.faddeevPhi_unique_of_pentagon` for the
uniqueness lever on the finite fibre analog), so the class carries exactly the
def↔contour content that IS statable.  **No instance** — inhabiting it
requires the analytic continuation of the real integral, which is the open
input; the `8e-29` pin stays numerical evidence in
`computations/qbeta/qbeta_phi_b_real_form_pin.py`, never a Lean claim.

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
