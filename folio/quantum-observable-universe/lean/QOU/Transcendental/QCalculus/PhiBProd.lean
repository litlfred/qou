import QOU.Transcendental.QCalculus.PhiBProd.RatioBoundedOfStripGrowth

/-!
# The modular-double product `phiBProd` — a `FaddeevPhi` inhabitant (Im b² > 0)

Discharges the `FaddeevPhi` conjecture-class on the **product-supported
substrate branch**: for `Im b² > 0` (in particular the substrate b-map
`b = √(ln q₀ / 2π)·e^{iπ/4}`, PR #3540) the Faddeev `Φ_b` equals the
modular-double product

$$\Phi_b(z) \;=\; \frac{\prod_{k\ge 0}\bigl(1 + e^{i\pi b^2(2k+1)}e^{2\pi bz}\bigr)}
                       {\prod_{k\ge 0}\bigl(1 + e^{-i\pi b^{-2}(2k+1)}e^{2\pi z/b}\bigr)},$$

verified against the contour integral to `1e-39` at both anchors
(`computations/qbeta/phi-b-substrate-regime.witness.json`, battery S5).  Here
the product is formalized as a `tprod` and **both modular-double shift
equations are proved by index re-shifting** — the infinite-product limit of the
`qPochProd_add` cocycle argument of the finite backbone (PR #3500) — yielding
`FaddeevPhi b (phiBProd b)` under explicit `Multipliable` hypotheses.

**Hypothesis discipline (§3b-cond style).** The two `Multipliable` inputs are
the *analytic* convergence facts (geometric bounds `|q|^k`, `|q̃|^k` for
`Im b² > 0`).  Their Mathlib discharge needs the norm→`Multipliable` bridge
(`Mathlib.Analysis.SpecialFunctions.Complex.LogBounds` cone), which is outside
the current sandbox olean cone — they are therefore carried as **explicit named
hypotheses** on `faddeevPhi_phiBProd`, not axiomatized and not `sorry`'d.  The
algebraic content (factor shift identities + telescoping + the guarded dual
shift) is proved unconditionally.  Route decision + follow-up:
`docs/audits/2026-07-11-phib-lean-route-memo.md`.

-- Ref: [faddeev1995] Faddeev, Lett. Math. Phys. 34 (1995) 249.
--        https://doi.org/10.1007/BF01872779
-- Ref: [leitner2026] docs/audits/2026-07-11-phib-lean-route-memo.md

The earlier steps of this file are a chain of modules under `PhiBProd/`, one
archimedean step each (issue #12834).

Archimedean step: T3 stripGrowth_of_periodic_fkvBound
-/

namespace QOU.QBeta

namespace FaddeevStripGrowthConstructor

open Module

/-- **`FaddeevPhiStripGrowth` from the FKV eq-22 compact bound + same-divisor.** -/
theorem stripGrowth_of_periodic_fkvBound {b : ℂ} {Φ : ℂ → ℂ}
    {bas : Basis (Fin 2) ℝ ℂ} {C : ℝ} (hC : 0 < C)
    (hper : ∀ (i : Fin 2) (z : ℂ),
      (Φ (z + bas i) / QOU.MathlibExt.PhiBProd.phiBProd b (z + bas i)) =
        Φ z / QOU.MathlibExt.PhiBProd.phiBProd b z)
    (hballU : ∀ w : ℂ, ‖w‖ ≤ ‖bas 0‖ + ‖bas 1‖ →
      ‖Φ w / QOU.MathlibExt.PhiBProd.phiBProd b w‖ ≤ C)
    (hballL : ∀ w : ℂ, ‖w‖ ≤ ‖bas 0‖ + ‖bas 1‖ →
      1 / C ≤ ‖Φ w / QOU.MathlibExt.PhiBProd.phiBProd b w‖)
    (hDiv : ∀ z : ℂ, QOU.MathlibExt.PhiBProd.phiBProd b z = 0 → Φ z = 0) :
    FaddeevPhiStripGrowth b Φ :=
  stripGrowthComparable_of_periodic_fkvBound hC hper hballU hballL hDiv

end FaddeevStripGrowthConstructor

end QOU.QBeta
