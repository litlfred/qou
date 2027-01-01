import CompactQuantumMetrics.OqMatLeibniz
import CompactQuantumMetrics.OqSL

/-!
# The quantum volume form, for every `n`

One statement that collects the results of the `OqMat` files: over every commutative ring and for
every unit `q`, the quantum exterior algebra `Λ` of the standard comodule is free with the
increasing monomials as a basis, `O_q(SL_n)` coacts on it, and the coaction on the top monomial is
trivial.
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct
open QExterior

variable (R : Type*) [CommRing R] (q : Rˣ) (n : ℕ)

/-- **The quantum volume form.** Over every commutative ring `R`, for every unit `q` and every `n`:

1. the quantum determinant is `Σ_σ (-q)^ℓ(σ) x_{0,σ(0)} ⋯ x_{n-1,σ(n-1)}`, it is group-like, and it
   is central in `O_q(M_n)`;
2. `O_q(SL_n)` is a Hopf algebra, with antipode the cofactors, and its coaction on `Λ` is
   coassociative and counital;
3. every top product `ξ_{σ(0)} ⋯ ξ_{σ(n-1)}` is `(-q)^ℓ(σ)` times the basis vector `ξ_0 ⋯ ξ_{n-1}`,
   and a top product with a repeated factor is zero;
4. `O_q(SL_n)` coacts trivially on `ξ_0 ⋯ ξ_{n-1}`. -/
theorem quantum_volume_form :
    (qdet R q n = ∑ σ : Equiv.Perm (Fin n),
        (-(q : R)) ^ inversions σ • (List.ofFn fun i => x R q n i (σ i)).prod ∧
      Coalgebra.comul (R := R) (qdet R q n) = qdet R q n ⊗ₜ[R] qdet R q n ∧
      ∀ a : OqMat R q n, qdet R q n * a = a * qdet R q n) ∧
    ((∀ i j, HopfAlgebra.antipode R (slx R q n i j) = cofactor q (slx R q n) i j) ∧
      ((Algebra.TensorProduct.assoc R R R (OqSL R q n) (OqSL R q n) (Ext R q n)).toAlgHom.comp
        (Algebra.TensorProduct.map (Bialgebra.comulAlgHom R (OqSL R q n)) (AlgHom.id R _))).comp
          (slCoaction R q n) =
        (Algebra.TensorProduct.map (AlgHom.id R _) (slCoaction R q n)).comp (slCoaction R q n) ∧
      ((Algebra.TensorProduct.lid R (Ext R q n)).toAlgHom.comp
        (Algebra.TensorProduct.map (Bialgebra.counitAlgHom R (OqSL R q n)) (AlgHom.id R _))).comp
          (slCoaction R q n) = AlgHom.id R (Ext R q n)) ∧
    (∀ f : Fin n → Fin n, (List.ofFn fun k => gen R (-(q : R)) (f k)).prod =
      if Function.Injective f then
        (-(q : R)) ^ inversions f • basis (Fin n) R (-(q : R)) Finset.univ else 0) ∧
    slCoaction R q n (basis (Fin n) R (-(q : R)) Finset.univ) =
      1 ⊗ₜ[R] basis (Fin n) R (-(q : R)) Finset.univ := by
  refine ⟨⟨qdet_eq_sum_perm, comul_qdet, qdet_mul_comm⟩, ⟨antipode_slx, slCoaction_coassoc, slCoaction_counit⟩,
    fun f => ?_, slCoaction_top⟩
  rw [prod_gen]
  split_ifs with hf
  · rw [Finset.image_univ_of_surjective (Finite.surjective_of_injective hf)]
  · rfl

end QOU.AlgebraicSubstrate.OqMat
