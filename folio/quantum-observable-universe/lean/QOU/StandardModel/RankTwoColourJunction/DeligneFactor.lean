import QOU.StandardModel.RankTwoColourJunction
import Mathlib.LinearAlgebra.TensorProduct.Associator

/-!
# Colour as a Deligne factor on rank-2 strands (conjecture)

§2 of the rank-2 colour-junction note. The proved half (§1: no `K`-invariant vector in an odd
tensor power of the rank-2 fibre `V`, so no trivalent colour junction on `V`-strands) is the
ring-level module `QOU.StandardModel.RankTwoColourJunction` (stage `T2`).

`RankTwoColourIsDeligneFactor` states that a braided crossing on the quark
strand `U = V ⊗ W`, compatible with the rank-2 fibre gauge on the `V` side and the colour
gauge on the `W` side, is a scalar multiple of a product crossing `λ · (X ⊗ Y)`. It is stated
on tensor products of modules, so this module is post-transcription (stage `T3`).
-/

namespace QOU.StandardModel.RankTwoColourJunction

open TensorProduct

/-- The rank-2 fibre `V = R²`. -/
abbrev Fibre (R : Type*) [CommRing R] := Fin 2 → R

/-- Two quark strands `U ⊗ U` with `U = V ⊗ W`, regrouped as `(V ⊗ V) ⊗ (W ⊗ W)`. -/
noncomputable def shuffle (R : Type*) [CommRing R] (W : Type*) [AddCommGroup W] [Module R W] :
    (Fibre R ⊗[R] W) ⊗[R] (Fibre R ⊗[R] W) ≃ₗ[R] (Fibre R ⊗[R] Fibre R) ⊗[R] (W ⊗[R] W) :=
  TensorProduct.tensorTensorTensorComm R (Fibre R) W (Fibre R) W

/-- The product crossing `X ⊗ Y` (flavour crossing `X` on `V ⊗ V`, colour crossing `Y` on
`W ⊗ W`), transported to `U ⊗ U`. -/
noncomputable def productCrossing (R : Type*) [CommRing R] (W : Type*) [AddCommGroup W]
    [Module R W] (X : Module.End R (Fibre R ⊗[R] Fibre R)) (Y : Module.End R (W ⊗[R] W)) :
    Module.End R ((Fibre R ⊗[R] W) ⊗[R] (Fibre R ⊗[R] W)) :=
  (shuffle R W).symm.toLinearMap ∘ₗ TensorProduct.map X Y ∘ₗ (shuffle R W).toLinearMap

/-- The Yang–Baxter (braid) relation `S₁₂ S₂₃ S₁₂ = S₂₃ S₁₂ S₂₃` for a crossing `S` on
`M ⊗ M`, with `S₁₂ = S ⊗ 1` and `S₂₃ = 1 ⊗ S` read through the associator. -/
def YangBaxter (R : Type*) [CommRing R] (M : Type*) [AddCommGroup M] [Module R M]
    (S : Module.End R (M ⊗[R] M)) : Prop :=
  let S₁₂ : Module.End R ((M ⊗[R] M) ⊗[R] M) := S.rTensor M
  let S₂₃ : Module.End R ((M ⊗[R] M) ⊗[R] M) :=
    (TensorProduct.assoc R M M M).symm.toLinearMap ∘ₗ S.lTensor M ∘ₗ
      (TensorProduct.assoc R M M M).toLinearMap
  S₁₂ * S₂₃ * S₁₂ = S₂₃ * S₁₂ * S₂₃

/-- **Conjecture (rank-2 fibre forces colour as a Deligne factor).**
@conjecture: primary

Fix the rank-2 fibre `V = R²` (forced by the Noetherian-vacuum observability axiom, owner
ruling 2026-12-18), a colour module `W`, a family `Gf` of fibre-gauge operators on `V ⊗ V`
(the intended family is the `U_q(gl₂)` generators acting through the Jimbo coproduct) and a
family `Gc` of colour-gauge operators on `W ⊗ W` (the intended family is the `U_p(gl₃)`
generators). The conjecture is that every invertible crossing `S` on two quark strands
`U ⊗ U`, `U = V ⊗ W`, that satisfies the braid relation and commutes with both gauge actions
is a scalar multiple of a product crossing: `S = λ · (X ⊗ Y)` with `X` a crossing on the
flavour factor and `Y` a crossing on the colour factor. This is the reading
`𝒯_V ⊠ Sp(A₂)_p → C` of the A12 note §0 item 3: colour is a separate Deligne factor, not a
junction on `V`-strands (which `no_trivalent_vertex_rank_two` excludes).

No global instance is provided. For the intended gauge families over an integral domain it is proved
as `deligneFactor_intended_of_domain` (`RankTwoColourJunction.RankOneSplit`). It is claimed only for
the intended gauge families. For empty families it fails over any commutative ring with `2 ≠ 0`:
`not_deligneFactor_empty` (`RankTwoColourJunction.DeligneFactorDegenerate`) exhibits a twisted flip
that is invertible and braided but not a scalar times a product crossing.

Evidence, not proof: A12 obstruction O1 and A2 Theorem A (the nine product lines of the
equivariant commutant), recorded in the note
`/mnt/project-files/alpha-s-conditional-2026-12-18/a12-spider-functor.md`, which is outside
the repository. The spider relations on the `W` factor are Kuperberg's.

Bean: `qou-ijqk`.

-- Ref: [kuperberg1996spiders] -/
class RankTwoColourIsDeligneFactor (R : Type*) [CommRing R] (W : Type*) [AddCommGroup W]
    [Module R W] {ι κ : Type*} (Gf : ι → Module.End R (Fibre R ⊗[R] Fibre R))
    (Gc : κ → Module.End R (W ⊗[R] W)) : Prop where
  /-- Every braided, invertible, gauge-commuting crossing on `U ⊗ U` has product form. -/
  product_form :
    ∀ S : Module.End R ((Fibre R ⊗[R] W) ⊗[R] (Fibre R ⊗[R] W)),
      IsUnit S →
      YangBaxter R (Fibre R ⊗[R] W) S →
      (∀ i, S * productCrossing R W (Gf i) LinearMap.id =
        productCrossing R W (Gf i) LinearMap.id * S) →
      (∀ j, S * productCrossing R W LinearMap.id (Gc j) =
        productCrossing R W LinearMap.id (Gc j) * S) →
      ∃ (c : Rˣ) (X : Module.End R (Fibre R ⊗[R] Fibre R)) (Y : Module.End R (W ⊗[R] W)),
        S = (c : R) • productCrossing R W X Y

end QOU.StandardModel.RankTwoColourJunction
