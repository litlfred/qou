import QOU.VariationalBicomplex.PointDerivationLeibniz
import QOU.MathlibExt.EndComodule

/-!
# Premise (a) on `End(L)` from premise (a) on `L`, with no extra hypothesis

`Comodule.act_end_eq_adActL` (in `PointDerivationLeibniz`) assumes that the
coaction on `End(L)` makes evaluation a comodule map. For a Hopf algebra `A` and
a comodule `L` that is free of finite rank, `HopfAlgebra.EndComodule` builds
that coaction (`endComodule`) and proves the evaluation property
(`EndComodule.eval_comm`), with evaluation written `L ⊗ End(L) → L`.

Here the infinitesimal statement is restated for that order
(`actBy_end_eq_adActL_right`) and the hypothesis is discharged
(`act_endComodule_eq_adActL`): a tangent vector at the counit that acts on `L`
as `ad y` acts on `End(L)` as the commutator `[ad y, -]`.

What stays a hypothesis is premise (a) on `L` itself (`hy`): the core gives no
Lie algebra and no comodule `L`, so that is the definition of the Lie algebra of
the aether as tangent vectors at the counit (Hochschild, *Basic theory of
algebraic groups and Lie algebras*, Ch. 4; Waterhouse, *Introduction to affine
group schemes*, §12).

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

open TensorProduct Coalgebra HopfAlgebra

variable {K A L : Type*} [CommRing K] [Ring A] [Bialgebra K A] [LieRing L] [LieAlgebra K L]

/-- **The infinitesimal action on `End(L)`, with `End(L)` on the right of the
evaluation.** If evaluation `L ⊗ End(L) → L`, `l ⊗ f ↦ f l`, is a comodule map and
a tangent vector `x` at the counit acts on `L` as `ad y`, then it acts on `End(L)`
as `[ad y, -]`. -/
theorem actBy_end_eq_adActL_right (δL : L →ₗ[K] A ⊗[K] L)
    (δE : (L →ₗ[K] L) →ₗ[K] A ⊗[K] (L →ₗ[K] L)) (x : A →ₗ[K] K) (y : L)
    (hx : ∀ a b, x (a * b) = Coalgebra.counit a * x b + x a * Coalgebra.counit b)
    (hL : actBy δL Coalgebra.counit = LinearMap.id)
    (hE : actBy δE Coalgebra.counit = LinearMap.id)
    (hev : δL ∘ₗ TensorProduct.lift (LinearMap.id (R := K) (M := L →ₗ[K] L)).flip =
      (LinearMap.lTensor A (TensorProduct.lift (LinearMap.id (R := K) (M := L →ₗ[K] L)).flip))
        ∘ₗ tensorCoaction δL δE)
    (hy : ∀ l, actBy δL x l = ⁅y, l⁆) (w : L →ₗ[K] L) :
    actBy δE x w = adActLin y w := by
  apply LinearMap.ext; intro l
  have h := LinearMap.congr_fun (comodule_hom_comm_actBy (tensorCoaction δL δE) δL x
    (TensorProduct.lift (LinearMap.id (R := K) (M := L →ₗ[K] L)).flip) hev) (l ⊗ₜ w)
  rw [actBy_tensorCoaction δL δE x hx hL hE] at h
  simp only [LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
    LinearMap.id_apply, map_add, TensorProduct.lift.tmul, LinearMap.flip_apply, hy] at h
  show actBy δE x w l = ⁅y, w l⁆ - w ⁅y, l⁆
  rw [← h]; abel

variable {K A L ι : Type*} [CommRing K] [Ring A] [HopfAlgebra K A] [LieRing L] [LieAlgebra K L]
  [Comodule K A L] [Fintype ι] [DecidableEq ι]

/-- **Premise (a) on `End(L)` from premise (a) on `L`.** Let `L` be a comodule
over a Hopf algebra, free of finite rank with basis `b`, and give `End(L)` the
coaction of `EndComodule.endComodule b`. If a tangent vector `x` at the counit
acts on `L` as `ad y`, it acts on `End(L)` as `[ad y, -]`. -/
theorem act_endComodule_eq_adActL (b : Module.Basis ι K L)
    {x : ConvDual K A} (hx : x ∈ tangentLie K A) (y : L)
    (hy : ∀ l, Comodule.act (M := L) x l = ⁅y, l⁆) (w : L →ₗ[K] L) :
    actBy (EndComodule.endCoact (A := A) b) (ConvDual.toLinearMap x) w = adActLin y w :=
  actBy_end_eq_adActL_right (Comodule.coact (K := K) (A := A)) (EndComodule.endCoact b)
    (ConvDual.toLinearMap x) y hx Comodule.counit_coact
    (EndComodule.endComodule (A := A) b).counit_coact (EndComodule.eval_comm b) hy w

end QOU.VariationalBicomplex
