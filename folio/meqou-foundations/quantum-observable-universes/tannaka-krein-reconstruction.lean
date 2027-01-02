import MathlibExt.TannakaCoendOneObject


/-!
# QOU.tannaka_krein_reconstruction — Tannaka–Krein reconstruction

This file proves the one-object, finite-free case: for a fibre functor
sending the fundamental object to `Rⁿ`, the coend `End⊗(τ)` is an
`R`-bialgebra whose points in any `R`-algebra `B` are the intertwining
matrices over `B` (`tannaka_krein_reconstruction`, from
`MathlibExt/TannakaCoendOneObject.lean`). The general case, with
the antipode and the monoidal equivalence of `C` with the comodules, is
`MathlibExt.FibreCoend.tannaka_krein_equivalence`.

LaTeX label: `prop:tannaka-krein-reconstruction`

## References
- [woronowicz1988] https://doi.org/10.1007/BF01219077
- [deligne1990] https://doi.org/10.1007/978-0-8176-4575-5_3
- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-/

namespace QOU

open scoped TensorProduct

universe u

/-- **Tannaka–Krein reconstruction, one-object finite-free case (proved).** Let the
    fibre functor send `V` to `Rⁿ`, and let `D` be any family of matrices by which
    morphisms `V^{⊗a} ⟶ V^{⊗b}` act. The coend `End⊗(τ)` (`Coproduct.Coend D`), with
    generators `u i j` (`Coproduct.coendMat D`), is an `R`-bialgebra for its own algebra
    structure: the algebra maps `Δ (u i j) = ∑ k, u i k ⊗ u k j` and `ε (u i j) = δ i j` are
    coassociative and counital. An algebra map `φ` to any `R`-algebra `B` corresponds to the
    matrix `φ (u i j)`, and the matrices that occur are exactly those that intertwine `D`, i.e.
    the tensor-natural endomorphisms of `τ ⊗ B`.

    Proved in `MathlibExt/TannakaCoendOneObject.lean` (`coendComul`,
    `coendCounit`, `instBialgebraCoend`, `pointEquiv`). The natural and monoidal coaction is in
    `MathlibExt/TannakaFibreFunctor.lean`, and the `O_q(SU(2))` instance is in
    `QOU/LiftingDescent/OqSU2FRTCoend.lean`. -/
-- Ref: [woronowicz1988] https://doi.org/10.1007/BF01219077  Theorem 1.1
-- Ref: [deligne1990] https://doi.org/10.1007/978-0-8176-4575-5_3  Théorème 7.1
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2  Theorem XI.4.1
theorem tannaka_krein_reconstruction
    {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (D : Coproduct.IntertwinerData.{u} R n) (B : Type*) [Semiring B] [Algebra R B] :
    (∃ (Δ : Coproduct.Coend D →ₐ[R] Coproduct.Coend D ⊗[R] Coproduct.Coend D)
        (ε : Coproduct.Coend D →ₐ[R] R),
        (∀ i j, Δ (Coproduct.coendMat D i j) =
          ∑ k, Coproduct.coendMat D i k ⊗ₜ[R] Coproduct.coendMat D k j) ∧
        (∀ i j, ε (Coproduct.coendMat D i j) = if i = j then 1 else 0) ∧
        (Algebra.TensorProduct.assoc R R R (Coproduct.Coend D) (Coproduct.Coend D)
            (Coproduct.Coend D)).toAlgHom.comp
          ((Algebra.TensorProduct.map Δ (.id R _)).comp Δ) =
            (Algebra.TensorProduct.map (.id R _) Δ).comp Δ ∧
        (Algebra.TensorProduct.map ε (.id R _)).comp Δ =
          (Algebra.TensorProduct.lid R (Coproduct.Coend D)).symm ∧
        (Algebra.TensorProduct.map (.id R _) ε).comp Δ =
          (Algebra.TensorProduct.rid R R (Coproduct.Coend D)).symm) ∧
      ∃ e : (Coproduct.Coend D →ₐ[R] B) ≃ {M : Matrix n n B // Coproduct.Intertwines D M},
        ∀ φ i j, (e φ).1 i j = φ (Coproduct.coendMat D i j) :=
  ⟨⟨Coproduct.coendComul D, Coproduct.coendCounit D, Coproduct.coendComul_coendMat D,
      Coproduct.coendCounit_coendMat D, Coproduct.coendComul_coassoc D,
      Coproduct.coendCounit_rTensor D, Coproduct.coendCounit_lTensor D⟩,
    ⟨Coproduct.pointEquiv D B, fun _ _ _ => rfl⟩⟩

end QOU
