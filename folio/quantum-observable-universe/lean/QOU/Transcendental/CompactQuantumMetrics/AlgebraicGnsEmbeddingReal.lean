import CompactQuantumMetrics.AlgebraicGnsEmbedding
import Mathlib.Analysis.InnerProductSpace.Basic

/-!
# Hilbert-Space Completion Carrier for the Markov-Trace GNS Embedding

Provides the Hilbert-space completion class `HasMarkovGnsEmbedding` (`[InnerProductSpace ℝ H]`
`[CompleteSpace H]`) pairing with the algebraic `*`-algebra null-ideal and pre-Hilbert theorems in
`CompactQuantumMetrics.AlgebraicGnsEmbedding` ([jones1985], [wenzl1988]).
-/

set_option autoImplicit false

namespace QOU.Observations.AlgebraicGnsEmbedding

universe u v

/-- **Markov-trace GNS embedding data.**

A class witnessing the Jones–Wenzl GNS embedding of the inductive limit Hecke algebra `H_∞(q)` into
bounded operators on a Hilbert space `H`. -/
class HasMarkovGnsEmbedding (A : Type u) (H : Type v)
    [NonUnitalNonAssocRing A] [Star A]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] where
  /-- The real-valued Markov trace. -/
  trM : A → ℝ
  /-- Linearity of `trM`. -/
  trM_add : ∀ (x y : A), trM (x + y) = trM x + trM y
  /-- Traciality (cyclicity): `tr_M(x · y) = tr_M(y · x)`. -/
  trM_cyclic : ∀ (x y : A), trM (x * y) = trM (y * x)
  /-- Positivity: `tr_M(x* x) ≥ 0`. -/
  trM_pos : ∀ (x : A), 0 ≤ trM (star x * x)
  /-- Trace ideal predicate on `A`. -/
  traceIdeal : A → Prop
  /-- Faithfulness on the GNS quotient: `tr_M(x* x) = 0 ↔ traceIdeal x`. -/
  trM_faithful : ∀ (x : A), trM (star x * x) = 0 ↔ traceIdeal x
  /-- The GNS representation `A → (H → H)` extended to `H` by continuity. -/
  repr : A → (H → H)
  /-- Additivity of `repr` in its algebra argument. -/
  repr_add : ∀ (x y : A) (h : H), repr (x + y) h = repr x h + repr y h
  /-- Multiplicativity of `repr`. -/
  repr_mul : ∀ (x y : A) (h : H), repr (x * y) h = repr x (repr y h)
  /-- Faithfulness of `repr`: zero action implies membership in `traceIdeal`. -/
  repr_faithful : ∀ (x : A), (∀ h : H, repr x h = 0) → traceIdeal x

end QOU.Observations.AlgebraicGnsEmbedding
