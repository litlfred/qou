import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.ZAxisShiftHeight

/-
# HyperbolicGeodesicZAxis.lean (WALL-3, upper bound) — the vertical z-axis segment
# realises hyperbolic length `|log(b/a)|`, DERIVED.

The 1-D core of geodesic uniqueness in `H³`.  Between two z-axis points
`(0,0,a)` and `(0,0,b)` (`a,b > 0`) the vertical segment
`γ(t) = (0,0, a·(b/a)^t)` — written here as `single 2 (exp(log a + t·(log b −
log a)))` — is an admissible path of CONSTANT hyperbolic speed `|log b − log a|`,
hence of hyperbolic length exactly `|log b − log a| = |log(b/a)|`.  This gives the
**existence / upper bound** half of the z-axis distance formula:

    dH (0,0,a) (0,0,b) ≤ ofReal |log(b/a)|.

The matching lower bound `dH ≥ |log(b/a)|` is the genuine calculus-of-variations
crux (an FTC/`lintegral` argument bounding every admissible path below by the
z-displacement of `log z`); it is tracked as a bean, NOT stubbed — this file stays
100 % sorry-free.

Archimedean (ℝ): `exp`, `log`, `‖·‖`, ordering `0 < z` — §7c.

  -- Ref: [thurston1978] Ch. 2 §2.3 p. 12 (the metric, vertical geodesics)
  -- Ref: [ratcliffe] §4.6 (geodesics of `H³`; the z-axis is a geodesic)
  -- Ref: [leitner2026] beans qou-6eco (T2 WALL-3), qou-473l (T2), qou-idvt (T2)
-/

/-!

The earlier steps of this file are a chain of modules under `HyperbolicGeodesicZAxis/`, one
archimedean step each (issue #12834).

Archimedean step: T1 exists_horizTranslation_to_zAxis
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **WALL-2, one-point half (DERIVED).** Every point `p ∈ H³` is carried onto the
z-axis point `(0,0,p_z)` by a horizontal translation, which preserves `dH`.  This
is the elementary half of the normalization; the two-point reduction (bean
`qou-0a0z`) additionally requires a boundary inversion. -/
theorem exists_horizTranslation_to_zAxis (p : E) :
    ∃ b : E, b 2 = 0 ∧ p + b = zpt (p 2) ∧
      ∀ x y : E, dH (x + b) (y + b) = dH x y := by
  refine ⟨zpt (p 2) - p, zAxisShift_height p, ?_, ?_⟩
  · rw [add_sub_cancel]
  · exact fun x y => dH_horizTranslation (zAxisShift_height p) x y

end QOU.Archimedean
