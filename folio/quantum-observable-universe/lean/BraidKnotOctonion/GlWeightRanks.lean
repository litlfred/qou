import BraidKnotOctonion.GlWeights
import MathlibExt.IdempotentRank

/-!
# Modules with the same weight multiplicities have the same rank

`finrank_eq_of_weights`: let `V` be a free module of finite rank over a principal ideal domain `K ⊇ ℚ` with operators `x_{ab}` that satisfy the relations of `𝔤𝔩_{m+1}`, and
`W` a weight module of `U_q(𝔰𝔩_{m+1})`, free of finite rank over a principal ideal domain `R ⊇ ℚ`. If every weight has the same multiplicity in `V` and `W`, then `V` and `W`
have the same rank.

*Proof.* `V` is a weight module (`exists_qwt`), and the rank of a weight module is the sum of the multiplicities (`finrank_eq_sum`). ∎
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness GenericSolution

theorem finrank_eq_of_weights {K R V W : Type*} {m : ℕ} [CommRing K] [IsDomain K] [IsPrincipalIdealRing K] [Algebra ℚ K] [CommRing R] [IsDomain R]
    [IsPrincipalIdealRing R] [Algebra ℚ R] [AddCommGroup V] [Module K V] [Module.Free K V] [Module.Finite K V] [AddCommGroup W] [Module R W] [Module.Free R W]
    [Module.Finite R W] {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) {q : Rˣ} (σ' : QWt q (cartanA m) (fun _ => 1) (Module.End R W))
    (hwt : ∀ μ, Module.finrank K (weightSpace x μ) = Module.finrank R (LinearMap.range (σ'.P μ))) : Module.finrank R W = Module.finrank K V := by
  haveI : CharZero K := algebraRat.charZero K
  haveI : CharZero R := algebraRat.charZero R
  obtain ⟨ρ, -, -, hP⟩ := exists_qwt hx
  have h1 : ∑ μ ∈ ρ.S ∪ σ'.S, ρ.P μ = 1 := by
    rw [← ρ.P_sum]; exact (Finset.sum_subset Finset.subset_union_left fun μ _ h => ρ.P_eq_zero h).symm
  have h2 : ∑ μ ∈ ρ.S ∪ σ'.S, σ'.P μ = 1 := by
    rw [← σ'.P_sum]; exact (Finset.sum_subset Finset.subset_union_right fun μ _ h => σ'.P_eq_zero h).symm
  rw [finrank_eq_sum _ _ (fun μ => by rw [σ'.P_mul, if_pos rfl]) h2, finrank_eq_sum _ _ (fun μ => by rw [ρ.P_mul, if_pos rfl]) h1]
  exact Finset.sum_congr rfl fun μ _ => by rw [hP, hwt]

end QOU.SchurWeyl.MatrixFock
