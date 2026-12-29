import QOU.InformationTheory.ToffoliHadamardUniversality
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Toffoli and Hadamard gates as orthogonal operators

Real states on `k` wires form a Euclidean space of dimension `2 ^ k`, and each gate is an orthogonal
operator on it. Circuits read from left to right, operators compose from right to left, so a circuit
corresponds to the product of its gates in reverse order.

Archimedean step: T3 `prod_gateU_apply`
-/

namespace QOU.InformationTheory.ToffoliHadamard

/-- Real states on `k` wires, with the Euclidean norm. -/
abbrev WireSpace (k : ℕ) : Type := EuclideanSpace ℝ (BitVec k)

/-- Operators on the real states of `k` wires. -/
abbrev WireOp (k : ℕ) : Type := WireSpace k →L[ℝ] WireSpace k

/-- Shortcut for instance search. -/
noncomputable instance (k : ℕ) : NormedRing (WireOp k) := inferInstance

/-- Shortcut for instance search. -/
noncomputable instance (k : ℕ) : Ring (WireOp k) := inferInstance

/-- Shortcut for instance search. -/
noncomputable instance (k : ℕ) : Monoid (WireOp k) := inferInstance

/-- The operator with a given real kernel. -/
noncomputable def kernelOp {k : ℕ} (κ : BitVec k → BitVec k → ℝ) : WireOp k :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => (WithLp.toLp 2 (applyRealOp κ (WithLp.ofLp v)) : WireSpace k)
      map_add' := fun v w => by
        ext x; simp [applyRealOp, mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => by
        ext x
        change ∑ y, κ x y * (c * v y) = c * ∑ y, κ x y * v y
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun y _ => mul_left_comm _ _ _ }

/-- The operator of one gate. -/
noncomputable def gateOp {k : ℕ} (s : ℝ) (g : THGate k) : WireOp k :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => (WithLp.toLp 2 (evalTHGate s g (WithLp.ofLp v)) : WireSpace k)
      map_add' := fun v w => by
        ext x
        have := evalTHGate_linear s g 1 1 (WithLp.ofLp v) (WithLp.ofLp w) x
        simp only [one_mul] at this
        exact this
      map_smul' := fun c v => by
        ext x
        have := evalTHGate_linear s g c 0 (WithLp.ofLp v) (WithLp.ofLp v) x
        simp only [zero_mul, add_zero] at this
        exact this }

/-- One gate as a unitary (that is, orthogonal) operator. It preserves the norm and is its own
inverse, so it is its own adjoint. -/
noncomputable def gateU {k : ℕ} {s : ℝ} (hs : 2 * s ^ 2 = 1) (g : THGate k) :
    unitary (WireOp k) := ⟨gateOp s g, by
  have h1 : star (gateOp s g) * gateOp s g = 1 := by
    refine (ContinuousLinearMap.norm_map_iff_adjoint_comp_self (gateOp s g)).1 fun v => ?_
    have := evalTHGate_normSq_preserved hs g (k := k) v
    have h2 : ‖gateOp s g v‖ ^ 2 = ‖v‖ ^ 2 := by
      simp only [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _),
        Real.norm_eq_abs, sq_abs]
      exact this
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h2
  have h2 : gateOp s g * gateOp s g = 1 := by
    ext1 v; exact congrArg (WithLp.toLp 2) (evalTHGate_involution hs g v.ofLp)
  have h3 : star (gateOp s g) = gateOp s g := by
    calc star (gateOp s g) = star (gateOp s g) * (gateOp s g * gateOp s g) := by rw [h2, mul_one]
      _ = _ := by rw [← mul_assoc, h1, one_mul]
  exact Unitary.mem_iff.2 ⟨h1, by rw [h3, h2]⟩⟩

/-- The product of the gates of a circuit, in reverse order, acts on states as the circuit. -/
theorem prod_gateU_apply {k : ℕ} {s : ℝ} (hs : 2 * s ^ 2 = 1) (C : THCircuit k) (v : WireSpace k) :
    ((C.reverse.map (gateU hs)).prod : unitary (WireOp k)).1 v = evalTHCircuit s C v := by
  induction C generalizing v with
  | nil => rfl
  | cons g C ih =>
    rw [List.reverse_cons, List.map_append, List.prod_append, evalTHCircuit_cons,
      show evalTHGate s g v = gateOp s g v from rfl, ← ih]
    simp [gateU]

end QOU.InformationTheory.ToffoliHadamard
