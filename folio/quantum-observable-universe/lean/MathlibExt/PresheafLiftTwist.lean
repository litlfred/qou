import MathlibExt.PresheafCentralExtensionObstruction

/-!
# Correcting local lifts through a central extension of presheaves of groups

Let `1 → 𝒜 → 𝓔 → 𝒢 → 1` be a central extension of presheaves of groups, `γ` a 1-cocycle of `𝒢`
on a family `U`, and `ξ` a 1-cochain of `𝓔` that lifts `γ`. This file adds to
`MathlibExt.PresheafCentralExtensionObstruction` what happens when `ξ` is multiplied by a band-valued
1-cochain `α`: the 2-cocycle of `ξ` is multiplied by the coboundary of `α`
(`obstruction_twist`), and some `α` makes `α · ξ` a cocycle exactly when that 2-cocycle is a
coboundary (`descent_condition`). All cochains are sections over the overlaps, compatible with
restriction.

## References
- [yekutieli2010] Central Extensions of Gerbes, Theorem 4.17
-/

set_option autoImplicit false

open CategoryTheory Opposite

universe w' w v u

namespace CentralExtension.PresheafCentralExtension

variable {C : Type u} [Category.{v} C] {I : Type w'} {U : I → C}
variable {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}} (X : PresheafCentralExtension 𝒜 𝓔 𝒢)

/-- The local lifts `ξ` multiplied by band-valued corrections `α`. -/
def twist (α : PresheafOfGroups.OneCochain 𝒜 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U) :
    PresheafOfGroups.OneCochain 𝓔 U where
  ev i j T a b := X.ι.app (op T) (α.ev i j a b) * ξ.ev i j a b
  ev_precomp i j T T' φ a b := by
    rw [map_mul, ← NatTrans.naturality_apply, PresheafOfGroups.OneCochain.ev_precomp,
      PresheafOfGroups.OneCochain.ev_precomp]

variable (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U)
  (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
    X.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b)

include hξ in
/-- A twist of a lift of `γ` is again a lift of `γ`. -/
theorem twist_lifts (α : PresheafOfGroups.OneCochain 𝒜 U) (i j : I) ⦃T : C⦄
    (a : T ⟶ U i) (b : T ⟶ U j) :
    X.π.app (op T) ((X.twist α ξ).ev i j a b) = γ.ev i j a b := by
  have h : X.π.app (op T) (X.ι.app (op T) (α.ev i j a b)) = 1 := (X.exact _ _).2 ⟨_, rfl⟩
  change X.π.app (op T) (X.ι.app (op T) (α.ev i j a b) * ξ.ev i j a b) = _
  rw [map_mul, h, one_mul, hξ]

/-- Twisting by `α` multiplies the deviation by the coboundary of `α`. -/
theorem obstruction_twist (α : PresheafOfGroups.OneCochain 𝒜 U) (i j k : I) ⦃T : C⦄
    (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) :
    (X.obstruction γ (X.twist α ξ) (X.twist_lifts γ ξ hξ α)).ev i j k a b c =
      α.ev i j a b * α.ev j k b c * (α.ev i k a c)⁻¹ * (X.obstruction γ ξ hξ).ev i j k a b c := by
  have e := X.injective _ (mul_right_cancel (core_lift_change' (X.ι.app (op T)).hom
    (X.central _) _ _ _ _ _ _ _ _ (X.obstruction_spec γ ξ hξ i j k a b c)
    (X.obstruction_spec γ (X.twist α ξ) (X.twist_lifts γ ξ hξ α) i j k a b c)))
  rw [eq_mul_inv_of_mul_eq e]
  simp only [mul_assoc]
  rw [X.comm _ (α.ev i j a b), X.comm _ ((X.obstruction γ ξ hξ).ev i j k a b c)]
  simp only [mul_assoc]
  rw [X.comm _ (α.ev i j a b)]; simp only [mul_assoc]

/-- **Descent condition for sections over the overlaps.** The deviation of local lifts is a
2-cocycle; a twist multiplies it by a coboundary; and a twist of the lifts satisfies the cocycle
condition exactly when the deviation is a coboundary. -/
-- Ref: [yekutieli2010] Theorem 4.17
theorem descent_condition :
    (∀ (i j k l : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) (d : T ⟶ U l),
      (X.obstruction γ ξ hξ).ev i j k a b c * (X.obstruction γ ξ hξ).ev i k l a c d =
        (X.obstruction γ ξ hξ).ev j k l b c d * (X.obstruction γ ξ hξ).ev i j l a b d) ∧
    (∀ (α : PresheafOfGroups.OneCochain 𝒜 U) (i j k : I) ⦃T : C⦄
      (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
      (X.obstruction γ (X.twist α ξ) (X.twist_lifts γ ξ hξ α)).ev i j k a b c =
        α.ev i j a b * α.ev j k b c * (α.ev i k a c)⁻¹ *
          (X.obstruction γ ξ hξ).ev i j k a b c) ∧
    ((∃ β : PresheafOfGroups.OneCochain 𝒜 U, ∀ (i j k : I) ⦃T : C⦄
        (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (X.twist β ξ).ev i j a b * (X.twist β ξ).ev j k b c = (X.twist β ξ).ev i k a c) ↔
      IsCoboundary (X.obstruction γ ξ hξ)) := by
  refine ⟨X.obstruction_cocycle γ ξ hξ, X.obstruction_twist γ ξ hξ, ?_, ?_⟩
  · rintro ⟨β, h⟩
    exact (X.exists_lift_iff γ ξ hξ).1
      ⟨{ X.twist β ξ with ev_trans := h }, X.twist_lifts γ ξ hξ β⟩
  · rintro ⟨α, hα⟩
    refine ⟨{ ev := fun i j _ a b => (α.ev i j a b)⁻¹
              ev_precomp := fun i j T T' φ a b => by
                rw [map_inv, PresheafOfGroups.OneCochain.ev_precomp] }, ?_⟩
    intro i j k T a b c
    exact core_lift_back (X.ι.app (op T)).hom (X.central _) (X.comm _) _ _ _ _ _ _ _
      (X.obstruction_spec γ ξ hξ i j k a b c) (hα i j k a b c)

end CentralExtension.PresheafCentralExtension
