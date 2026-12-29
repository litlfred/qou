import Mathlib.CategoryTheory.Preadditive.Biproducts
import MathlibExt.PivotalTrace
import QOU.MassTheory.MTower.MixedCableCovariance

/-!
# QOU.MassTheory.MTower.MixedCableTrace

**The gluing formula across a direct-sum cable, from the categorical trace** (2026-12-13).

In a preadditive pivotal monoidal category, let the cable be a finite biproduct `⨁ F` of channel
objects `F i`, and let two pieces act on it channel by channel, `biproduct.map p` and
`biproduct.map r`. Using only the right trace `MathlibExt.qTrRight` (cyclic, additive,
`End (𝟙_ C)`-linear):

* `qTrRight_biproduct_map`: the trace is additive over the cable, `tr (⨁ p) = ∑ tr (p i)`.
* `biproduct_map_comp`: gluing the pieces is channel-wise composition.
* `qTrRight_glued_scalars`: if each piece acts on channel `i` by a closed diagram (`a i`, `b i`),
  the glued trace is `∑ dim (F i) · a i · b i` and the pieces' traces are `∑ dim (F i) · a i`,
  `∑ dim (F i) · b i`, with `dim (F i) = tr (𝟙 (F i))`.
* `cable_two_mul_defect`: hence twice the gluing defect is the covariance of
  `MixedCableCovariance.two_mul_defect_eq` with weights the channel dimensions.

No braiding is used. No `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.MixedCableTrace

open CategoryTheory MonoidalCategory Limits MathlibExt QOU.MTower.MixedCableCovariance

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C] [Preadditive C] [MonoidalPreadditive C] [HasFiniteBiproducts C]
  {ι : Type} [Fintype ι] (F : ι → C)

/-- The right trace, read as an element of the commutative ring `End (𝟙_ C)`. -/
noncomputable abbrev tr {X : C} (f : X ⟶ X) : End (𝟙_ C) := End.of (qTrRight f)

omit [MonoidalCategory C] [RightRigidCategory C] [PivotalCategory C] [MonoidalPreadditive C]
  [HasFiniteBiproducts C] in
/-- Lean v4.35 port: `End X` is a structure; `End.of` commutes with finite sums. -/
theorem end_of_sum {X : C} {κ : Type*} (s : Finset κ) (f : κ → (X ⟶ X)) :
    End.of (∑ i ∈ s, f i) = ∑ i ∈ s, End.of (f i) := by
  ext1; rw [End.sum_asHom]

/-- The trace is additive over a direct-sum cable. -/
theorem qTrRight_biproduct_map (p : ∀ i, F i ⟶ F i) :
    qTrRight (biproduct.map p) = ∑ i, qTrRight (p i) := by
  rw [biproduct.map_eq]
  change qTrRightAddHom (⨁ F) _ = _
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  change qTrRight (biproduct.π F i ≫ p i ≫ biproduct.ι F i) = qTrRight (p i)
  rw [qTrRight_comp_comm, Category.assoc, biproduct.ι_π_self, Category.comp_id]

omit [MonoidalCategory C] [RightRigidCategory C] [PivotalCategory C] [MonoidalPreadditive C] in
/-- Gluing two channel-wise pieces is channel-wise composition. -/
theorem biproduct_map_comp (p r : ∀ i, F i ⟶ F i) :
    biproduct.map p ≫ biproduct.map r = biproduct.map (fun i => p i ≫ r i) := by
  ext i j
  simp

/-- The action of a closed diagram on a channel. -/
def scal (s : End (𝟙_ C)) (X : C) : X ⟶ X := (λ_ X).inv ≫ (s.asHom ▷ X) ≫ (λ_ X).hom

omit [Preadditive C] [MonoidalPreadditive C] [HasFiniteBiproducts C] in
theorem qTrRight_scal_comp (s : End (𝟙_ C)) {X : C} (f : X ⟶ X) :
    tr (scal s X ≫ f) = tr f * s := by
  ext1
  unfold tr scal
  rw [Category.assoc, Category.assoc, qTrRight_leftScalar_comp]; rfl

/-- **The gluing formula.** With channel dimensions `d i = tr (𝟙 (F i))` and pieces acting on
channel `i` by the closed diagrams `a i`, `b i`, the glued trace is `∑ d i · a i · b i`. -/
theorem qTrRight_glued_scalars (a b : ι → End (𝟙_ C)) :
    tr (biproduct.map (fun i => scal (a i) (F i)) ≫ biproduct.map (fun i => scal (b i) (F i)))
      = ∑ i, tr (𝟙 (F i)) * a i * b i := by
  unfold tr
  rw [biproduct_map_comp, qTrRight_biproduct_map, end_of_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h := qTrRight_scal_comp (a i) (scal (b i) (F i))
  have h' := qTrRight_scal_comp (b i) (𝟙 (F i))
  rw [Category.comp_id] at h'
  unfold tr at h h'
  rw [h, h']
  ring

/-- One piece alone: its trace is `∑ d i · a i`. -/
theorem qTrRight_piece (a : ι → End (𝟙_ C)) :
    tr (biproduct.map (fun i => scal (a i) (F i))) = ∑ i, tr (𝟙 (F i)) * a i := by
  unfold tr
  rw [qTrRight_biproduct_map, end_of_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h' := qTrRight_scal_comp (a i) (𝟙 (F i))
  rw [Category.comp_id] at h'
  exact h'

/-- **The cable gluing defect is the channel covariance**, with the channel dimensions as weights:
`2 [d(cable)·tr(glued) − tr(A)·tr(B)] = ∑ᵢⱼ dᵢ dⱼ (aᵢ − aⱼ)(bᵢ − bⱼ)`. -/
theorem cable_two_mul_defect (a b : ι → End (𝟙_ C)) :
    2 * (tr (𝟙 (⨁ F)) *
          tr (biproduct.map (fun i => scal (a i) (F i)) ≫
            biproduct.map (fun i => scal (b i) (F i)))
        - tr (biproduct.map (fun i => scal (a i) (F i))) *
          tr (biproduct.map (fun i => scal (b i) (F i))))
      = ∑ i, ∑ j, tr (𝟙 (F i)) * tr (𝟙 (F j)) * (a i - a j) * (b i - b j) := by
  have hd : tr (𝟙 (⨁ F)) = ∑ i, tr (𝟙 (F i)) := by
    unfold tr
    rw [show 𝟙 (⨁ F) = biproduct.map (fun i => 𝟙 (F i)) by ext; simp, qTrRight_biproduct_map, end_of_sum]
  rw [hd, qTrRight_glued_scalars, qTrRight_piece, qTrRight_piece]
  exact two_mul_defect_eq Finset.univ (fun i => tr (𝟙 (F i))) a b

end QOU.MTower.MixedCableTrace
