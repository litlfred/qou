import CompactQuantumMetrics.OqMatQdetCentral

/-!
# The coproduct `Δ : O_q(M₃) → O_q(M₃) ⊗ O_q(M₃)` as an algebra map

`Δ` is the universal lift of the coproduct matrix `cop` (FRT-valid, `cop_isFRT3`).
Next step (bean `qou-7l5v`): `Δ(qdet3) = qdet3 ⊗ qdet3`.
-/

namespace QOU.AlgebraicSubstrate.OqMat
section FieldPart
variable {R : Type*} [Field R] {q : Rˣ}

/-- The coproduct on `O_q(M₃)`. -/
noncomputable def Delta3 : OqMat R q 3 →ₐ[R] TensorProduct R (OqMat R q 3) (OqMat R q 3) :=
  lift (cop R q 3) cop_isFRT3

theorem Delta3_x (i j : Fin 3) : Delta3 (R := R) (q := q) (x R q 3 i j) = ∑ k, x R q 3 i k ⊗ₜ[R] x R q 3 k j := by
  simp [Delta3, lift_x, cop]

end FieldPart
end QOU.AlgebraicSubstrate.OqMat
#print axioms QOU.AlgebraicSubstrate.OqMat.Delta3_x
