import QOU.Core.ExteriorAntisymmetryDerivation
import QOU.Core.QFaithfulObservableUniverseWitness

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The sign on `Λ²V` is independent of the other axioms

Bean `qou-x09d`, items 1 and 4. The axioms put the braiding on `Λ²V ≅ 𝟙` equal to `-s⁻¹`, where
`θ_V = s`. Balancing gives only `s²c² = 1`. This file shows that the sign cannot be derived from
the remaining axioms, and says what each kind of re-choice does to the scalars `(c, θ)`.

A **tensor character** is a natural endomorphism `χ` of the identity functor with `χ_𝟙 = 𝟙` and
`χ_{X ⊗ Y} = χ_X ⊗ χ_Y`. Multiplying a balancing twist by an invertible tensor character gives a
balancing twist for the *same* braiding (`TensorCharacter.retwist`).

* `sign_flip`: if `χ_V = -1`, the braiding scalar `-s⁻¹` on a quotient of `V ⊗ V` is `+s'⁻¹` for
  the new twist scalar `s' = -s`.
* `parity`: the weight category `CartanCat R u` of the `q`-faithful witness has the character
  `(-1)^(a₁)` on weight `(a₁, a₂)`, and it is `-1` on the fundamental object.
* `exists_symmetric_sign_model`: so there is a `QuantumUniverse` with an object `V`, a scalar
  twist `s` on it, an epimorphism `V ⊗ V ↠ 𝟙` and a coform with both snake identities, where the
  braiding acts by `+s⁻¹` in place of `-s⁻¹`. The sign is an axiom, not a consequence.
* `character_dual`, `character_sq_of_ribbon`: a character is inverse on the dual, so a ribbon
  twist stays ribbon on `X` only if `χ_X² = 1`. The value `-1` passes this condition; a primitive
  cube root of unity does not (`cube_root_eq_one_of_ribbon`), in agreement with
  `ExteriorAntisymmetryDerivation.flavour_root_eq_one`.
* `scalar_of_fibre_iso`: an isomorphism between two functors carries a scalar to the same scalar.
  So a morphism in the groupoid of fibre functors moves neither `c` nor `θ`, and that groupoid is
  not a source of a cube root.

What remains equivalent to the sign is the positivity of the loop
(`ExteriorSignFromLoopPositivity.antisymmetric_sign_of_loop_pos`).

Ring-first: any commutative ring, any unit `q`; no order, no field.

-- Ref: [joyal1993] A. Joyal, R. Street, Braided tensor categories, Adv. Math. 102 (1993)
-- Ref: [leitner2026] docs/audits/2026-12-22-exterior-sign-independence.md
-/

set_option autoImplicit false

namespace QOU.Core.TwistCharacterSign

open CategoryTheory MonoidalCategory _root_.MathlibExt

universe v u w

section Generic

variable (C : Type u) [Category.{v} C] [MonoidalCategory C]

/-- **An invertible tensor character**: a monoidal natural automorphism of the identity. -/
structure TensorCharacter where
  /-- The component at `X`. -/
  app : ∀ X : C, X ⟶ X
  /-- Each component is invertible. -/
  app_isIso : ∀ X : C, IsIso (app X)
  /-- Naturality. -/
  naturality : ∀ {X Y : C} (f : X ⟶ Y), app X ≫ f = f ≫ app Y
  /-- Normalised on the unit. -/
  app_unit : app (𝟙_ C) = 𝟙 (𝟙_ C)
  /-- Multiplicative on tensor products. -/
  app_tensor : ∀ X Y : C, app (X ⊗ Y) = app X ⊗ₘ app Y

variable {C}

/-- **Retwisting**: the twist `θ_X ≫ χ_X` is balancing for the same braiding. -/
@[reducible] def TensorCharacter.retwist [BraidedCategory C] [BalancedCategory C]
    (χ : TensorCharacter C) : BalancedCategory C where
  twist X := BalancedCategory.twist X ≫ χ.app X
  twist_isIso X := by haveI := χ.app_isIso X; infer_instance
  twist_unit := by rw [BalancedCategory.twist_unit, χ.app_unit, Category.comp_id]
  twist_naturality f := by
    rw [Category.assoc, χ.naturality, ← Category.assoc, BalancedCategory.twist_naturality,
      Category.assoc]
  twist_tensor X Y := by
    rw [BalancedCategory.twist_tensor, χ.app_tensor]
    simp only [Category.assoc, tensorHom_comp_tensorHom]

variable {R : Type w} [CommRing R] [Preadditive C] [Linear R C]

/-- **The sign flips.** If `θ_V = s`, the braiding acts on `π` by `-s⁻¹` and `χ_V = -1`, then for
the retwisted structure `θ'_V = s'` with `s' = -s`, and the braiding acts on `π` by `+s'⁻¹`. -/
theorem sign_flip [BraidedCategory C] [BalancedCategory C] (χ : TensorCharacter C)
    {V L : C} (π : V ⊗ V ⟶ L) (s si : R) (hs : s * si = 1)
    (hθ : BalancedCategory.twist V = s • 𝟙 V) (hβ : (β_ V V).hom ≫ π = (-si) • π)
    (hχ : χ.app V = (-1 : R) • 𝟙 V) :
    ∃ s' si' : R, s' * si' = 1 ∧ χ.retwist.twist V = s' • 𝟙 V ∧
      (β_ V V).hom ≫ π = si' • π :=
  ⟨-s, -si, by rw [neg_mul_neg, hs], by
    change BalancedCategory.twist V ≫ χ.app V = _
    rw [hθ, hχ, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, mul_neg_one],
    hβ⟩

/-- **A character is inverse on the dual**: `χ_X = ω`, `χ_{Xᘁ} = η` give `ωη • 𝟙 = 𝟙` on `X`. -/
theorem character_dual [MonoidalPreadditive C] [MonoidalLinear R C] (χ : TensorCharacter C)
    (X : C) [HasRightDual X] (ω η : R) (hX : χ.app X = ω • 𝟙 X) (hD : χ.app Xᘁ = η • 𝟙 Xᘁ) :
    (ω * η) • 𝟙 X = 𝟙 X := by
  have h : (ω * η) • η_ X Xᘁ = η_ X Xᘁ := by
    have := χ.naturality (η_ X Xᘁ)
    rw [χ.app_unit, Category.id_comp, χ.app_tensor, hX, hD, tensorHom_def,
      MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, id_whiskerRight,
      whiskerLeft_id, Linear.smul_comp, Category.id_comp, smul_smul, Linear.comp_smul,
      Category.comp_id] at this
    exact this.symm
  have hs := ExactPairing.evaluation_coevaluation X Xᘁ
  have h2 : (ω * η) • ((λ_ X).hom ≫ (ρ_ X).inv) = (λ_ X).hom ≫ (ρ_ X).inv := by
    rw [← hs, ← Linear.smul_comp, ← MonoidalLinear.smul_whiskerRight, h]
  calc (ω * η) • 𝟙 X = (λ_ X).inv ≫ ((ω * η) • ((λ_ X).hom ≫ (ρ_ X).inv)) ≫ (ρ_ X).hom := by simp
    _ = 𝟙 X := by rw [h2]; simp

/-- **Ribbon characters are signs.** If a scalar twist `t` (a unit) on `X` and its retwist
both satisfy `θ_{Xᘁ} = θ_X` as scalars, then `ω² = 1` on `X`. -/
theorem character_sq_of_ribbon [MonoidalPreadditive C] [MonoidalLinear R C]
    (χ : TensorCharacter C) (X : C) [HasRightDual X] (t ti ω η : R) (ht : t * ti = 1)
    (hX : χ.app X = ω • 𝟙 X) (hD : χ.app Xᘁ = η • 𝟙 Xᘁ) (hrib : t * ω = t * η) :
    (ω ^ 2) • 𝟙 X = 𝟙 X := by
  have h : ω = η := by linear_combination ti * hrib - (ω - η) * ht
  have := character_dual χ X ω η hX hD
  rwa [← h, ← pow_two] at this

/-- **No cube root.** A ribbon character with `ω³ = 1` is trivial on `X`. -/
theorem cube_root_eq_one_of_ribbon [MonoidalPreadditive C] [MonoidalLinear R C]
    (χ : TensorCharacter C) (X : C) [HasRightDual X] (t ti ω η : R) (ht : t * ti = 1)
    (hX : χ.app X = ω • 𝟙 X) (hD : χ.app Xᘁ = η • 𝟙 Xᘁ) (hrib : t * ω = t * η)
    (hω : ω ^ 3 = 1) : ω • 𝟙 X = 𝟙 X := by
  have h := character_sq_of_ribbon χ X t ti ω η ht hX hD hrib
  calc ω • 𝟙 X = ω • ((ω ^ 2) • 𝟙 X) := by rw [h]
    _ = 𝟙 X := by rw [smul_smul, ← pow_succ', hω, one_smul]

omit [MonoidalCategory C] [Preadditive C] [Linear R C] in
/-- **Scalars do not move between fibres.** If `F ≅ G` and `F` sends `f` to the scalar `c`, so
does `G`. -/
theorem scalar_of_fibre_iso {D : Type*} [Category D] [Preadditive D] [Linear R D]
    {F G : C ⥤ D} (e : F ≅ G) {X : C} (f : X ⟶ X) (c : R)
    (hF : F.map f = c • 𝟙 (F.obj X)) : G.map f = c • 𝟙 (G.obj X) := by
  have := e.inv.naturality f
  calc G.map f = G.map f ≫ e.inv.app X ≫ e.hom.app X := by simp
    _ = c • 𝟙 (G.obj X) := by
      rw [← Category.assoc, this, hF, Linear.comp_smul, Category.comp_id, Linear.smul_comp]
      simp

end Generic

section Witness

open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat

variable {R : Type w} [CommRing R] {u : Rˣ}

/-- The parity endomorphism: `(-1)^(a₁)` on the weight space of weight `((a₁, a₂), c)`. -/
noncomputable def parityRaw (X : CartanCat R u) : X.V ⟶ X.V :=
  ∑ a ∈ X.supp, (((-1 : Rˣ) ^ a.1.1 : Rˣ) : R) • X.wtProj a

theorem parityRaw_on_proj (X : CartanCat R u) (a : Wt) :
    X.wtProj a ≫ parityRaw X = (((-1 : Rˣ) ^ a.1.1 : Rˣ) : R) • X.wtProj a := by
  by_cases ha : a ∈ X.supp
  · unfold parityRaw
    rw [Preadditive.comp_sum, Finset.sum_eq_single a
      (fun a' _ hne => by rw [Linear.comp_smul, X.wtProj_mul, if_neg hne.symm, smul_zero])
      (fun hnot => absurd ha hnot), Linear.comp_smul, X.wtProj_mul, if_pos rfl]
  · rw [X.wtProj_outside a ha, Limits.zero_comp, smul_zero]

theorem parityRaw_comm (X : CartanCat R u) (a : Wt) :
    X.wtProj a ≫ parityRaw X = parityRaw X ≫ X.wtProj a := by
  rw [parityRaw_on_proj]
  by_cases ha : a ∈ X.supp
  · unfold parityRaw
    rw [Preadditive.sum_comp, Finset.sum_eq_single a
      (fun a' _ hne => by rw [Linear.smul_comp, X.wtProj_mul, if_neg hne, smul_zero])
      (fun hnot => absurd ha hnot), Linear.smul_comp, X.wtProj_mul, if_pos rfl]
  · rw [X.wtProj_outside a ha, Limits.comp_zero, smul_zero]

theorem parityRaw_sq (X : CartanCat R u) : parityRaw X ≫ parityRaw X = 𝟙 X.V := by
  apply eq_of_single_proj; intro a _
  rw [← Category.assoc, parityRaw_on_proj, Linear.smul_comp, parityRaw_on_proj, smul_smul,
    ← Units.val_mul, ← mul_zpow, neg_one_mul, neg_neg, one_zpow, Units.val_one, one_smul,
    Category.comp_id]

/-- **The parity character** of the weight category of the `q`-faithful witness. -/
noncomputable def parity (R : Type w) [CommRing R] (u : Rˣ) : TensorCharacter (CartanCat R u) where
  app X := ⟨parityRaw X, parityRaw_comm X⟩
  app_isIso X := ⟨⟨⟨parityRaw X, parityRaw_comm X⟩, by apply Hom.ext; exact parityRaw_sq X,
    by apply Hom.ext; exact parityRaw_sq X⟩⟩
  naturality {X Y} f := by
    apply Hom.ext; simp only [comp_hom]
    apply eq_of_single_proj; intro a _
    rw [← Category.assoc, parityRaw_on_proj, Linear.smul_comp, f.comm a, ← Category.assoc,
      f.comm a, Category.assoc, parityRaw_on_proj, Linear.comp_smul]
  app_unit := by
    apply Hom.ext
    change ∑ a ∈ ({(0 : Wt)} : Finset Wt),
      (((-1 : Rˣ) ^ a.1.1 : Rˣ) : R) • (if a = 0 then 𝟙 _ else 0) = 𝟙 _
    rw [Finset.sum_singleton, if_pos rfl, Prod.fst_zero, Prod.fst_zero, zpow_zero, Units.val_one, one_smul]
  app_tensor X Y := by
    apply Hom.ext; simp only [tensorHom_hom]
    apply eq_of_pair_proj; intro a _ b _
    have hab : X.wtProj a ⊗ₘ Y.wtProj b =
        (X.wtProj a ⊗ₘ Y.wtProj b) ≫ (X ⊗ Y).wtProj (a + b) := by
      rw [proj_pair_comp_tensorProj, if_pos rfl]
    have hl : (X.wtProj a ⊗ₘ Y.wtProj b) ≫ parityRaw (X ⊗ Y) =
        (((-1 : Rˣ) ^ (a + b).1.1 : Rˣ) : R) • (X.wtProj a ⊗ₘ Y.wtProj b) := by
      rw [hab, Category.assoc, parityRaw_on_proj, Linear.comp_smul, ← hab]
    rw [hl, tensorHom_comp_tensorHom, parityRaw_on_proj, parityRaw_on_proj, tensorHom_smul_left,
      tensorHom_smul_right, smul_smul, ← Units.val_mul, ← zpow_add, Prod.fst_add, Prod.fst_add]

/-- **Parity is `-1` on the fundamental object**, whose weights are `((1, 0), 0)` and `((-1, 0), 0)`. -/
theorem parity_objVf (u : Rˣ) :
    (parity R u).app (objVf u) = (-1 : R) • 𝟙 (objVf (R := R) u) := by
  apply Hom.ext
  change ∑ a ∈ (objVf (R := R) u).supp, _ • (objVf (R := R) u).wtProj a = (-1 : R) • 𝟙 _
  rw [← (objVf (R := R) u).wtProj_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun a ha => ?_
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
  congr 1
  fin_cases i <;> simp [wtV]

/-- **The symmetric sign occurs.** The category, braiding, fibre functor, volume form and coform
of the `q`-faithful witness carry a second balancing twist, for which the braiding acts on the
volume form by `+s⁻¹`, where `s` is the twist scalar of the fundamental object. -/
theorem exists_symmetric_sign (u : Rˣ) :
    ∃ (B : BalancedCategory (CartanCat R u)) (s si : R), s * si = 1 ∧
      B.twist (objVf u) = s • 𝟙 (objVf u) ∧
      (β_ (objVf (R := R) u) (objVf u)).hom ≫ detVC u = si • detVC u :=
  ⟨(parity R u).retwist,
    sign_flip (parity R u) (detVC u) (u : R) (↑u⁻¹ : R) (by simp) (twist_objVf u)
      (detVC_antisym u) (parity_objVf u)⟩

/-- The data attached to the fundamental object, for the retwisted structure. -/
theorem symmetric_sign_data (u : Rˣ) :
    letI := (parity R u).retwist
    ∃ (V : CartanCat R u) (ε : V ⊗ V ⟶ 𝟙_ (CartanCat R u)) (η : 𝟙_ (CartanCat R u) ⟶ V ⊗ V)
      (s si : R),
      Epi ε ∧ s * si = 1 ∧ BalancedCategory.twist V = s • 𝟙 V ∧ (β_ V V).hom ≫ ε = si • ε ∧
      (λ_ V).inv ≫ η ▷ V ≫ (α_ _ _ _).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V ∧
      (ρ_ V).inv ≫ V ◁ η ≫ (α_ _ _ _).inv ≫ ε ▷ V ≫ (λ_ V).hom = 𝟙 V := by
  obtain ⟨s, si, hs, hθ, hβ⟩ := sign_flip (parity R u) (detVC u) (u : R) (↑u⁻¹ : R) (by simp)
    (twist_objVf u) (detVC_antisym u) (parity_objVf u)
  have hl := coformVC_snake_left (R := R) u
  have hr := coformVC_snake_right (R := R) u
  rw [Iso.refl_hom, Category.comp_id] at hl hr
  exact ⟨objVf u, detVC u, coformVC u, s, si, detVC_epi u, hs, hθ, hβ, hl, hr⟩

/-- **The universe with the symmetric sign.** Every field of the `q`-faithful quantum universe is
kept except the balancing twist, which is multiplied by parity. -/
noncomputable def symmetricSignUniverse (R : Type w) [CommRing R] [IsNoetherianRing R]
    (q qinv : R) (hq : q * qinv = 1) (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) : QuantumUniverse.{w + 1, w, w} R :=
  let Q := (qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).toQuantumUniverse
  { Q with
    balancedInst := (parity R ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩).retwist }

/-- **The sign is not a consequence of the other axioms.** `symmetricSignUniverse` is a quantum
universe whose fundamental object has a scalar twist `s`, an epimorphism `V ⊗ V ↠ 𝟙` and a coform
satisfying both snake identities, and whose braiding acts on that epimorphism by `+s⁻¹`. Over a domain with
`2 ≠ 0` this excludes `-s⁻¹` (`symmetric_ne_antisymmetric`). The
remaining fields of `QuantumObservableUniverse` (the adjoint object, the Noetherian vacuum
algebra) do not mention the twist, and are those of `qFaithfulQOU`. -/
theorem exists_symmetric_sign_model (R : Type w) [CommRing R] [IsNoetherianRing R]
    (q qinv : R) (hq : q * qinv = 1) (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    let U := symmetricSignUniverse R q qinv hq hcasimir hsix hgeneric
    letI := U.catInst; letI := U.monInst; letI := U.preInst; letI := U.linInst
    letI := U.braidedInst; letI := U.balancedInst
    ∃ (V : U.C) (ε : V ⊗ V ⟶ 𝟙_ U.C) (η : 𝟙_ U.C ⟶ V ⊗ V) (s si : R),
      Epi ε ∧ s * si = 1 ∧ BalancedCategory.twist V = s • 𝟙 V ∧ (β_ V V).hom ≫ ε = si • ε ∧
      (λ_ V).inv ≫ η ▷ V ≫ (α_ _ _ _).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V ∧
      (ρ_ V).inv ≫ V ◁ η ≫ (α_ _ _ _).inv ≫ ε ▷ V ≫ (λ_ V).hom = 𝟙 V := by
  let u : Rˣ := ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩
  haveI : Nontrivial R := ⟨⟨q ^ 2, 1, hgeneric 2 le_rfl⟩⟩
  exact symmetric_sign_data u

/-- **The two signs differ**: over a domain with `2 ≠ 0`, `+s⁻¹` and `-s⁻¹` are different. -/
theorem symmetric_ne_antisymmetric {S : Type*} [CommRing S] [IsDomain S] (h2 : (2 : S) ≠ 0)
    {s si : S} (hs : s * si = 1) : si ≠ -si := fun h => by
  have h0 : 2 * si = 0 := by linear_combination h
  rcases mul_eq_zero.mp h0 with h' | h'
  · exact h2 h'
  · rw [h', mul_zero] at hs; exact zero_ne_one hs

end Witness

end QOU.Core.TwistCharacterSign
