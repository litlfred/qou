/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.DeformationClasses

/-!
# A sheaf with partitions of unity is fine relative to every parameter algebra

Let `𝔞` be a finitely generated maximal ideal of `R` that acts as zero on `𝒪`. A contraction of
the Čech complex of the additive groups of `𝒪` on a cover (for example, by a partition of unity)
gives one of every layer `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` (`exists_layer_contraction`): apply it to each of the
finitely many coordinates along `𝔞ⁿ⁺¹/𝔞ⁿ⁺²`. So if every open cover has such a contraction, `𝒪`
is fine relative to `𝔞` (`isFine_of_contraction`).

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Ex. 2.5 (bean qou-glgn)
-/

set_option autoImplicit false

universe w u

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech MathlibExt.AdicDeformation
open scoped TensorProduct

variable {X : Type u} [TopologicalSpace X] {I : Type w} {R : Type w} [CommRing R] {𝔞 : Ideal R}
  {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R} {U : I → Opens X}

/-- The additive groups of `𝒪`, written multiplicatively. -/
def additive (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R) : (Opens X)ᵒᵖ ⥤ GrpCat.{w} where
  obj T := GrpCat.of (Multiplicative (𝒪.obj T))
  map f := GrpCat.ofHom (AddMonoidHom.toMultiplicative (𝒪.map f).hom.toRingHom.toAddMonoidHom)
  map_id T := GrpCat.hom_ext <| MonoidHom.ext fun (x : Multiplicative (𝒪.obj T)) =>
    congrArg (fun F : 𝒪.obj T ⟶ 𝒪.obj T => F.hom (Multiplicative.toAdd x)) (𝒪.map_id T)
  map_comp {T _ T'} f g := GrpCat.hom_ext <| MonoidHom.ext fun (x : Multiplicative (𝒪.obj T)) =>
    congrArg (fun F : 𝒪.obj T ⟶ 𝒪.obj T' => F.hom (Multiplicative.toAdd x)) (𝒪.map_comp f g)

/-- **A contraction of the Čech complex of `𝒪` contracts every layer.** -/
theorem exists_layer_contraction [𝔞.IsMaximal] (hfg : 𝔞.FG)
    (h𝔞 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)
    (K : Contraction (additive 𝒪) U) (n : ℕ) : Nonempty (Contraction (layer 𝔞 𝒪 n) U) := by
  obtain ⟨ι, _, m, c, hc⟩ := exists_coordinates hfg (n + 1)
  let g : ∀ T, R ⧸ 𝔞 →ₐ[R] 𝒪.obj T := fun T => Ideal.Quotient.liftₐ 𝔞 (Algebra.ofId R _) (h𝔞 T)
  let p : ∀ T : Opens X, (∀ i, 𝒪.obj (op (T ⊓ U i))) → 𝒪.obj (op T) := fun T f =>
    Multiplicative.toAdd (K.P T fun i => Multiplicative.ofAdd (f i))
  have p_add : ∀ T f f', p T (fun i => f i + f' i) = p T f + p T f' := fun T f f' =>
    congrArg Multiplicative.toAdd (K.map_mul T _ _)
  have p_nat : ∀ {T T' : Opens X} (φ : T ⟶ T') (f : ∀ i, 𝒪.obj (op (T' ⊓ U i))),
      (𝒪.map φ.op).hom (p T' f) =
        p T fun i => (𝒪.map (homOfLE (inf_le_inf_right (U i) (leOfHom φ))).op).hom (f i) :=
    fun φ f => congrArg Multiplicative.toAdd (K.naturality φ _)
  have p_res : ∀ (T : Opens X) (x : 𝒪.obj (op T)),
      p T (fun i => (𝒪.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom x) = x := fun T x =>
    congrArg Multiplicative.toAdd (K.restrict T (Multiplicative.ofAdd x))
  let q : ∀ T : Opens X, (∀ i, LayerGroup 𝔞 n (𝒪.obj (op (T ⊓ U i)))) →
      LayerGroup 𝔞 n (𝒪.obj (op T)) := fun T f =>
    Multiplicative.ofAdd (∑ a, m a ⊗ₜ[R] p T fun i => coordMap (c a) (g _) (f i).toAdd)
  have q_mul : ∀ T f f', q T (fun i => f i * f' i) = q T f * q T f' := fun T f f' => by
    refine congrArg Multiplicative.ofAdd ?_
    rw [toAdd_ofAdd, toAdd_ofAdd, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← TensorProduct.tmul_add, ← p_add]
    refine congrArg (m a ⊗ₜ[R] p T ·) (funext fun i => ?_)
    exact map_add (coordMap (c a) (g _)) _ _
  have q_nat : ∀ {T T' : Opens X} (φ : T ⟶ T')
      (f : ∀ i, LayerGroup 𝔞 n (𝒪.obj (op (T' ⊓ U i)))),
      LayerGroup.map 𝔞 n (𝒪.map φ.op).hom (q T' f) = q T fun i =>
        LayerGroup.map 𝔞 n (𝒪.map (homOfLE (inf_le_inf_right (U i) (leOfHom φ))).op).hom (f i) :=
    fun {T T'} φ f => by
      refine congrArg Multiplicative.ofAdd ?_
      refine (map_sum ((𝒪.map φ.op).hom.toLinearMap.lTensor _) _ _).trans ?_
      refine Finset.sum_congr rfl fun a _ => ?_
      refine congrArg (m a ⊗ₜ[R] ·) ((p_nat φ _).trans ?_)
      exact congrArg (p T) (funext fun i => map_coordMap (c a) (g _) (g _) _ _)
  have q_res : ∀ (T : Opens X) (x : LayerGroup 𝔞 n (𝒪.obj (op T))),
      q T (fun i => LayerGroup.map 𝔞 n (𝒪.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom x) =
        x := fun T x => by
    refine congrArg Multiplicative.ofAdd (Eq.trans ?_ (sum_coordMap hc (g (op T)) x.toAdd))
    refine Finset.sum_congr rfl fun a _ => congrArg (m a ⊗ₜ[R] ·) ?_
    refine Eq.trans ?_ (p_res T _)
    exact congrArg (p T) (funext fun i => (map_coordMap (c a) (g _) (g _) _ _).symm)
  exact ⟨⟨q, q_mul, q_nat, q_res⟩⟩

/-- **A sheaf whose additive Čech complexes are contractible on all covers is fine relative to
`𝔞`.** -/
theorem isFine_of_contraction [𝔞.IsMaximal] (hfg : 𝔞.FG)
    (h𝔞 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)
    (K : ∀ (J : Type w) (W : J → Opens X), ⨆ j, W j = ⊤ →
      Nonempty (Contraction (additive 𝒪) W)) : IsFine 𝔞 𝒪 := fun J W hW =>
  (K J W hW).elim fun k => exists_layer_contraction hfg h𝔞 k

end QOU.LiftingDescent
