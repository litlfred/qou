import QOU.Transcendental.MathlibExt.RealPointsTrace.BlockSwapMul

/-!
# Traces on products of algebras of operators, step 14 of 24: `exists_isSpinFamily`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.exists_isSpinFamily`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- Anticommuting self-adjoint operators with square `1` exist in every number. -/
theorem exists_isSpinFamily (𝕜 : Type) [RCLike 𝕜] (n : ℕ) :
    ∃ v : Fin n → EndAlgebra 𝕜 (Fin (2 ^ n)), IsSpinFamily v := by
  induction n with
  | zero => exact ⟨Fin.elim0, fun i => i.elim0, fun i => i.elim0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨v, h⟩ := ih
    let e : Fin (2 ^ n) ⊕ Fin (2 ^ n) ≃ Fin (2 ^ (n + 1)) :=
      finSumFinEquiv.trans (finCongr (by rw [pow_succ, mul_two]))
    refine ⟨_, h.double (s := blockSwap e) (blockEnd (𝕜 := 𝕜) e).toAlgHom.toRingHom
      (fun x => (map_star (blockEnd e) x).symm) ?_ ?_ fun a b => ?_⟩
    · exact star_conjOp e fun x y => add_comm _ _
    · exact (conjOp_mul e _ _).symm.trans (conjOp_one e)
    · exact blockSwap_mul e a b

end Operators

end MathlibExt.GeneralLinear
