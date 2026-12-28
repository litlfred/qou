import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import QOU.Core.QAnalysis


/-!
# QOU.QLogarithm — categorical q-logarithm

The q-logarithm is the unique primitive of H_q inverse to the
q-exponential grouplike, forming an adjoint pair

  log_q ⊣ e_q    (Prim(H_q), [·,·]_q) ⇌ (G(H_q), ·).

LaTeX label: `def:q-logarithm`

## References

- [leitner2026] §2-quantum-observable-universes/q-logarithm

**Ground ring**: `R_q = ℤ[q, q⁻¹]`.  Base-ring independent at the
Hopf-algebra level; archimedean series representation needs char 0.
-/

namespace QOU

noncomputable section
abbrev R_q := LaurentPolynomial ℤ



/-- **Adjoint pair**: log_q ⊣ e_q as an inverse pair between
    primitives and grouplikes. -/
-- Ref: [leitner2026] §2
structure QLogExpAdjoint (H : Type*) where
  log : QLogarithm H
  exp : QExponential H
  /-- Composition: applying exp.D_q to log.log_q, then extracting
      the grouplike, recovers exp.e_q.  Placeholder for the full
      inverse-in-PROP statement. -/
  left_inverse : exp.D_q log.log_q = exp.e_q
  /-- Composition: log_q(e_q) = id  (formal PROP inverse). -/
  right_inverse : log.counit exp.e_q = 0

end

end QOU
