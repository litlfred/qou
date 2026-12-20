import Mathlib.Data.Nat.Notation
/-!
# The Milnor = leading-Vassiliev degree bookkeeping (DD-1), over ℕ

The natural-number half of `QOU.Transcendental.BraidKnotOctonion.MilnorVassilievGrading`:
the Vassiliev degree `A − 1` of the length-`A` Milnor invariant (Bar-Natan 1995; Lin),
the qou Brunnian deficit order `2(A − 1)`, the exact factor-of-2 relation between
them, and the DD-1 resolution as an open conjecture class with no instance.
The comparison of the two expansion variables (`q − q⁻¹ = 2 sinh (log q)`) is
archimedean and stays in the Transcendental module, which re-exports this one.

No `sorry`, no axiom, no instance of the open class.

-- Ref: [barnatan1995] On the Vassiliev knot invariants, Topology 34 (1995).
-/

namespace QOU.Core.MilnorVassilievDegree

/-! ### 2. The doubling is real: qou order = 2 × the Milnor Vassiliev degree -/

/-- Vassiliev degree of the length-`A` Milnor invariant `μ̄(12…A)` (cited:
Bar-Natan 1995 / Lin): `A − 1`. -/
def milnorVassilievDegree (A : ℕ) : ℕ := A - 1

/-- The qou Brunnian deficit's leading order (proved lower bound #4471; measured
exact #4480): `2(A − 1)`. -/
def qouDeficitLeadingOrder (A : ℕ) : ℕ := 2 * (A - 1)

/-- **The factor-of-2 discrepancy, exactly.**  The qou deficit's leading Vassiliev
degree is exactly **twice** the length-`A` Milnor invariant's Vassiliev degree.  So
the Milnor-Vassiliev bridge, invoked at face value (first non-vanishing Vassiliev
invariant = `μ̄` at degree `A−1`), does **not** predict the observed order — a real
gap, not a rescaling artifact (§1 pinned the variables). -/
theorem qou_order_is_double_milnor_degree (A : ℕ) :
    qouDeficitLeadingOrder A = 2 * milnorVassilievDegree A := rfl

/-- Sanity anchors: A=3 → 4 = 2·2; A=6 → 10 = 2·5 (the #4480 endpoints). -/
theorem doubling_A3 : qouDeficitLeadingOrder 3 = 4 ∧ milnorVassilievDegree 3 = 2 := by
  constructor <;> rfl
theorem doubling_A6 : qouDeficitLeadingOrder 6 = 10 ∧ milnorVassilievDegree 6 = 5 := by
  constructor <;> rfl

/-! ### 3. DD-1 resolution — OPEN conjecture class (content-bearing, no instance)

The mechanism proposed by #4480: a **cyclic** Markov trace annihilates the linear
(Milnor-degree `A−1`) part of the deficit — `cyclic_trace_kills_iterCommTower` proved
this for the Lie tower — so the first **surviving** contribution is a bar-symmetric
(`q ↔ q⁻¹`) **quadratic** in the tree-level data, landing at the doubled degree
`2(A−1)`.  This is the honest open resolution of DD-1; it is NOT proved here (it needs
the finite-type scaffold + the Habegger–Masbaum tree-level identity). -/

/-- **(CONJECTURE, primary — OPEN.)**  A Vassiliev-degree function `vdeg` on the
Brunnian deficit family realises DD-1: the linear (degree-`A−1`) part vanishes and
the first non-vanishing degree is the doubled `2(A−1)`.  Content-bearing; NO instance
(the honest open state).  Do not fabricate an instance — that would launder the
bridge (§"Axiomatization is NOT a Proof"). -/
class BarSymmetricDegreeDoubling (vdeg : ℕ → ℕ) : Prop where
  /-- The linear Milnor-degree part carries no deficit weight (cyclic-trace
      annihilation, #4480): the realised degree is never the bare `A−1`. -/
  linear_milnor_part_absent : ∀ A : ℕ, 2 ≤ A → vdeg A ≠ milnorVassilievDegree A
  /-- The first non-vanishing degree is the bar-symmetric doubled order. -/
  first_surviving_is_doubled : ∀ A : ℕ, 2 ≤ A → vdeg A = qouDeficitLeadingOrder A

/-- **(CONDITIONAL on the conjecture.)**  If a Vassiliev-degree function realises the
doubling, then at every `A ≥ 2` its degree is `2(A−1)` and strictly exceeds the naive
Milnor degree `A−1`.  Fully verified modulo the single open class instance. -/
theorem dd1_degree_of_doubling {vdeg : ℕ → ℕ} [hc : BarSymmetricDegreeDoubling vdeg]
    {A : ℕ} (hA : 2 ≤ A) :
    vdeg A = 2 * (A - 1) ∧ milnorVassilievDegree A < vdeg A := by
  refine ⟨hc.first_surviving_is_doubled A hA, ?_⟩
  have heq := hc.first_surviving_is_doubled A hA
  rw [heq, qouDeficitLeadingOrder, milnorVassilievDegree]
  omega

end QOU.Core.MilnorVassilievDegree
