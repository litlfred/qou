import QOU.Transcendental.MathlibExt.Kesten.CompactQuantumGroup
import QOU.Transcendental.MathlibExt.Kesten.Norm

/-!
# Banica's theorem: coamenability and the norm of the fusion graph

Let `u` be a unitary corepresentation of dimension `n` of a compact quantum group, with self-adjoint character and with coefficients that
generate the algebra. Its fusion graph has the irreducible corepresentations as vertices and the multiplicity of `b` in `u ⊗ a` as the
entry `N_{ab}`; the dimensions are a positive eigenvector for the eigenvalue `n`.

`PositiveHaarAlgebra.banica`: the norm of the fusion graph on `ℓ²` equals `n` exactly when the quantum group is coamenable, that is, when
the counit is bounded by the norm of left multiplication on the `L²` space of the Haar state.

The proof is `PositiveHaarAlgebra.coamenable_iff_form` over an archimedean ordered commutative ring, together with the theorem of Kesten for the
norm of a weighted graph.

Archimedean step: T3 banica

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1, Corollary 6.2.
-/

set_option autoImplicit false

namespace MathlibExt.PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable (G : CompactQuantumGroup.{u, v, w} A)

/-- **Banica's theorem.** Let `u` be a unitary corepresentation of a compact quantum group whose coefficients generate the algebra and whose
character is self-adjoint. The quantum group is coamenable exactly when the norm of the fusion graph of `u` is the dimension of `u`. -/
theorem banica (𝕜 : Type*) [RCLike 𝕜] {ι : Type w} [Fintype ι] [DecidableEq ι] {u : UnitaryCorep ℂ A ι} (hu : Generates u)
    (hχ : star u.character = u.character) : G.Coamenable ↔ ‖(G.fusionGraph hχ).l2op 𝕜‖ = Fintype.card ι :=
  haveI : Nonempty G.Irr := ⟨G.triv⟩
  (G.coamenable_iff_amenable hu hχ).trans (G.fusionGraph hχ).kesten_norm.2.symm

end MathlibExt.PositiveHaarAlgebra
