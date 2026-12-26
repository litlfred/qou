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

universe u

/-- **Tannaka–Krein reconstruction, one-object finite-free case (proved).** Let the
    fibre functor send `V` to `Rⁿ`, and let `D` be any family of matrices by which
    morphisms `V^{⊗a} ⟶ V^{⊗b}` act. The coend `End⊗(τ)` (`Coproduct.Coend D`) is an
    `R`-bialgebra, its coproduct derived rather than assumed, and its points in any
    `R`-algebra `B` are exactly the matrices over `B` that intertwine `D`, i.e. the
    tensor-natural endomorphisms of `τ ⊗ B`.

    Proved in `MathlibExt/TannakaCoendOneObject.lean` (`instBialgebraCoend`,
    `pointEquiv`). The natural and monoidal coaction is in
    `MathlibExt/TannakaFibreFunctor.lean`, and the `O_q(SU(2))` instance is in
    `QOU/LiftingDescent/OqSU2FRTCoend.lean`. -/
-- Ref: [woronowicz1988] https://doi.org/10.1007/BF01219077  Theorem 1.1
-- Ref: [deligne1990] https://doi.org/10.1007/978-0-8176-4575-5_3  Théorème 7.1
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2  Theorem XI.4.1
theorem tannaka_krein_reconstruction
    {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (D : Coproduct.IntertwinerData.{u} R n) (B : Type*) [Semiring B] [Algebra R B] :
    Nonempty (Bialgebra R (Coproduct.Coend D)) ∧
      Nonempty ((Coproduct.Coend D →ₐ[R] B) ≃ {M : Matrix n n B // Coproduct.Intertwines D M}) :=
  ⟨⟨Coproduct.instBialgebraCoend D⟩, ⟨Coproduct.pointEquiv D B⟩⟩

end QOU
