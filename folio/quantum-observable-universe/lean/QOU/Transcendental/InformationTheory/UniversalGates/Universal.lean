import QOU.Transcendental.InformationTheory.UniversalGates.NormSqWire

/-!
# Universal sets of real gates

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `IsUniversal.universalGates`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

/-- **Universality** of a set of real gates, with the Euclidean norm: every orthogonal operator `U`
on `r` wires is approximated within every `ε` by a circuit over `G`, applied to the input and to
extra wires whose state is made by a circuit over `G` from a basis state. -/
def UniversalGates (G : Set (RealGate ℝ)) : Prop :=
  ∀ (r : ℕ) (U : BitVec r → BitVec r → ℝ), IsOrthogonal U → ∀ ε : ℝ, 0 < ε →
    ∃ (a : ℕ) (b : BitVec a) (A : Circuit G a) (C : Circuit G (r + a)), ∀ ξ : WireSpace r,
      ‖(WithLp.toLp 2 (C.eval (tensor ξ (A.eval (basisState b)))) : WireSpace (r + a)) -
        WithLp.toLp 2 (tensor (applyRealOp U ξ) (A.eval (basisState b)))‖ ≤ ε * ‖ξ‖

/-- The definition by sums of squares, over an ordered ring, gives the one by the norm. -/
theorem IsUniversal.universalGates {G : Set (RealGate ℝ)} (h : IsUniversal G) :
    UniversalGates G := by
  intro r U hU ε hε
  obtain ⟨a, b, A, C, hC⟩ := h r U hU ε hε
  refine ⟨a, b, A, C, fun ξ => ?_⟩
  refine (sq_le_sq₀ (norm_nonneg _) (by positivity)).1 ?_
  rw [mul_pow, norm_sq_wire, norm_sq_wire]
  exact hC ξ

end QOU.InformationTheory.ToffoliHadamard.Universal
