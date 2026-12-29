import QOU.Core.GroupAlgebraObservableUniverse
import MathlibExt.NoetherAxioms

/-!
# The weight model satisfies N0 and N2 and fails N1

The doublet `V` of the weight model has weights `(±1, 0)`. A state of `V ⊗ V` has weight zero, so it is
`u e₀ ⊗ e₁ + v e₁ ⊗ e₀` (`state_form`).

* `noetherAxioms_doublet`: N0 and N2 hold for `V`.
* `not_hiddenFree_doublet`: N1 fails, because the state `e₀ ⊗ e₁ + e₁ ⊗ e₀` closes to zero.
* `exists_weight_model`: the model of `prop:weight-model`.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct
open QOU.Core.FunctorialModels QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat

namespace QOU.GroupAlgebraObservableUniverse

universe w

variable (R : Type w) [CommRing R] (u : Rˣ) (G : Type) [Group G] [Fintype G] [DecidableEq G]

/-- A state of the pair of doublets has weight zero, so it is antidiagonal. -/
theorem state_form (c : 𝟙_ (CartanCat R u) ⟶ objVf (R := R) u ⊗ objVf u) : ∃ a b : R,
    c.hom.hom.hom (1 : R) = a • ((eb 0 : Fin 2 → R) ⊗ₜ[R] (eb 1 : Fin 2 → R)) + b • (eb 1 ⊗ₜ[R] eb 0) := by
  let P : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] (Fin 2 → R) ⊗[R] (Fin 2 → R) :=
    ((mkBasisObj (R := R) u wtV ⊗ mkBasisObj u wtV).wtProj 0).hom.hom
  have hP : ∀ i j : Fin 2, P (eb i ⊗ₜ[R] eb j) = if wtV i + wtV j = 0 then eb i ⊗ₜ[R] eb j else 0 :=
    fun i j => tensorProj_eb_tmul u wtV wtV 0 i j
  have h1 : P (c.hom.hom.hom (1 : R)) = c.hom.hom.hom (1 : R) := by
    have h := congrArg (fun f => f.hom.hom (1 : R)) (c.comm 0)
    rw [CartanCat.tensorUnit_wtProj, if_pos rfl, Category.id_comp] at h
    exact h.symm
  have h2 : ∀ t : (Fin 2 → R) ⊗[R] (Fin 2 → R), ∃ a b : R,
      P t = a • (eb 0 ⊗ₜ[R] eb 1) + b • (eb 1 ⊗ₜ[R] eb 0) := by
    intro t
    let B := (Pi.basisFun R (Fin 2)).tensorProduct (Pi.basisFun R (Fin 2))
    refine ⟨B.repr t (0, 1), B.repr t (1, 0), ?_⟩
    conv_lhs => rw [← B.sum_repr t]
    have hB : ∀ i j : Fin 2, B (i, j) = eb i ⊗ₜ[R] eb j := fun i j => by
      rw [Module.Basis.tensorProduct_apply, Pi.basisFun_apply, Pi.basisFun_apply]; rfl
    simp only [map_add, map_smul, Fintype.sum_prod_type, Fin.sum_univ_two, hB]
    rw [(hP 0 0).trans (if_neg (by simp [wtV])), (hP 0 1).trans (if_pos (by simp [wtV])),
      (hP 1 0).trans (if_pos (by simp [wtV])), (hP 1 1).trans (if_neg (by simp [wtV])),
      smul_zero, smul_zero, zero_add, add_zero]
  obtain ⟨a, b, h⟩ := h2 (c.hom.hom.hom (1 : R))
  exact ⟨a, b, h1.symm.trans h⟩

/-- **N0 and N2 for the doublet.** -/
theorem noetherAxioms_doublet (S : MathlibExt.VolumeForm (objV R u G)) (h2 : S.degree = 2) :
    MathlibExt.Noether.NoetherAxioms (fibreA R u G) S := by
  refine MathlibExt.Noether.noetherAxioms_of_two_letters _ S h2 (Pi.basisFun R (Fin 2)) fun e c _ => ?_
  obtain ⟨a, b, h⟩ := state_form R u c.hom
  have he : ∀ i : Fin 2, (eb i : Fin 2 → R) = Pi.basisFun R (Fin 2) i := fun i => (Pi.basisFun_apply R _ i).symm
  rw [he, he] at h
  exact ⟨a, b, h⟩

/-- The state `e₀ ⊗ e₁ + e₁ ⊗ e₀`. -/
noncomputable def symState : 𝟙_ (CartanCat R u) ⟶ objVf (R := R) u ⊗ objVf u :=
  mkHomUnitTo u (objVf u ⊗ objVf u)
    (LinearMap.toSpanSingleton R _ ((eb 0 : Fin 2 → R) ⊗ₜ[R] (eb 1 : Fin 2 → R) + eb 1 ⊗ₜ[R] eb 0)) (by
    change (((mkBasisObj (R := R) u wtV ⊗ mkBasisObj u wtV).wtProj 0).hom)
      ((1 : R) • ((eb 0 : Fin 2 → R) ⊗ₜ[R] (eb 1 : Fin 2 → R) + eb 1 ⊗ₜ[R] eb 0)) =
        (1 : R) • ((eb 0 : Fin 2 → R) ⊗ₜ[R] (eb 1 : Fin 2 → R) + eb 1 ⊗ₜ[R] eb 0)
    rw [one_smul, LinearMap.map_add, tensorProj_eb_tmul, tensorProj_eb_tmul]
    simp [wtV])

/-- **N1 fails for the doublet.** -/
theorem not_hiddenFree_doublet [Nontrivial R] [IsNoetherianRing R] : ¬ MathlibExt.Noether.HiddenFree (objV R u G) := by
  refine MathlibExt.Noether.not_hiddenFree (D := objV R u G)
    { coevaluation' := toV u (coformVC u)
      evaluation' := ofV u (detVC u) ≫ 𝟙 _
      coevaluation_evaluation' := by
        rw [← cancel_epi (ρ_ (objV R u G)).inv, ← cancel_mono (λ_ (objV R u G)).hom]
        simpa using objV_snake_right R u G
      evaluation_coevaluation' := by
        rw [← cancel_epi (λ_ (objV R u G)).inv, ← cancel_mono (ρ_ (objV R u G)).hom]
        simpa using objV_snake_left R u G } (toV u (symState R u)) (fun h => ?_) ?_
  · have h1 : (1 : R) • ((eb 0 : Fin 2 → R) ⊗ₜ[R] (eb 1 : Fin 2 → R) + eb 1 ⊗ₜ[R] eb 0) = 0 :=
      congrArg (fun f => f.hom.hom.hom.hom (1 : R)) h
    have h3 := congrArg (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj 0) (LinearMap.proj 1)) h1
    simp [eb] at h3
  · refine Action.Hom.ext (CartanCat.Hom.ext (ObjectProperty.hom_ext _ (ModuleCat.hom_ext (LinearMap.ext_ring ?_))))
    change detVL ((1 : R) • ((eb 0 : Fin 2 → R) ⊗ₜ[R] (eb 1 : Fin 2 → R) + eb 1 ⊗ₜ[R] eb 0)) = (0 : R)
    simp [eb]

/-- **The weight model.** Over a Noetherian ring with a unit `q`, `q² ≠ 1`, there is a model with twist `q` on
its fundamental object that has the other axioms, N0 and N2 for every volume form of degree two on that object,
and not N1. -/
theorem exists_weight_model (R : Type w) [CommRing R] [IsNoetherianRing R] (q : Rˣ) (hq : (q : R) ^ 2 ≠ 1) :
    ∃ M : QOUModel.{w + 1, w, w + 1, w, w} R, M.twistScalar = (q : R) ∧ TimeMoves M.base.C ∧
      Nonempty (PeterWeylFrobeniusTruncation M.transcribedHopfHaar) ∧
      (∀ (α : Type) [DistribLattice α] [OrderBot α],
        Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} M.toQUModel α)) ∧
      (∀ S : MathlibExt.VolumeForm (M.transcribe.obj M.fundamentalSource), S.degree = 2 →
        MathlibExt.Noether.NoetherAxioms M.fibre S) ∧
      ¬ MathlibExt.Noether.HiddenFree (M.transcribe.obj M.fundamentalSource) := by
  have : Nontrivial R := not_subsingleton_iff_nontrivial.1 fun _ => hq (Subsingleton.elim _ _)
  obtain ⟨p, hp, hodd, hR⟩ := exists_odd_prime R
  have : NeZero p := ⟨hp.ne_zero⟩
  have : Fact (1 < p) := ⟨hp.one_lt⟩
  let c : GoodClass R (DihedralGroup p) := reflections p hodd hR
  exact ⟨qouModel q c hq, rfl, timeMoves_action _ (timeMoves_cartan q), ⟨truncation q c hq⟩,
    fun α _ _ => ⟨causal q c hq α 0⟩, noetherAxioms_doublet R q _, not_hiddenFree_doublet R q _⟩

end QOU.GroupAlgebraObservableUniverse
