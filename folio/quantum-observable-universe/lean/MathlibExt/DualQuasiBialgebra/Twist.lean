import MathlibExt.DualQuasiBialgebra.Basic
import Mathlib.Tactic.Group

/-!
# Twisting a dual quasi-bialgebra by a 2-cochain

For an invertible functional `F` on `H ⊗ H` with `F(a, 1) = F(1, a) = ε(a)`, the coalgebra `H` with
the product `F⁻¹(a₁, b₁) a₂ b₂ F(a₃, b₃)` and the cocycle
`φ_F(a, b, c) = F⁻¹(b₁, c₁) F⁻¹(a₁, b₂ c₂) φ(a₂, b₃, c₃) F(a₃ b₄, c₄) F(a₄, b₅)` is again a dual
quasi-bialgebra.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2,
equation (8) (arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

section Faces

variable {K : Type*} [AddCommGroup K] [Module R K] [Coalgebra R K] (m : H ⊗[R] H →ₗc[R] H)

theorem right₃_tmul (a b c : H) : right₃ m (a ⊗ₜ (b ⊗ₜ c)) = a ⊗ₜ m (b ⊗ₜ c) := rfl
theorem left₃_tmul (a b : H) (c : K) : left₃ m (a ⊗ₜ (b ⊗ₜ c)) = m (a ⊗ₜ b) ⊗ₜ c := rfl
theorem init₃_tmul (a b : H) (c : K) :
    init₃ R H K (a ⊗ₜ (b ⊗ₜ c)) = counit (R := R) c • (a ⊗ₜ b) :=
  TensorProduct.tmul_smul _ _ _

theorem hom_ext₄ {f g : H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] K}
    (h : ∀ a b c d, f (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) = g (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d)))) : f = g := by
  refine CoalgHom.coe_linearMap_injective ?_
  ext a b c d
  exact h a b c d

theorem face₀_tmul (a b c d : H) : face₀ R H (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) =
    counit (R := R) a • (b ⊗ₜ (c ⊗ₜ d)) := rfl
theorem face₁_tmul (a b c d : H) :
    face₁ m (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) = m (a ⊗ₜ b) ⊗ₜ (c ⊗ₜ d) := rfl
theorem face₂_tmul (a b c d : H) :
    face₂ m (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) = a ⊗ₜ (m (b ⊗ₜ c) ⊗ₜ d) := rfl
theorem face₃_tmul (a b c d : H) :
    face₃ m (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) = a ⊗ₜ (b ⊗ₜ m (c ⊗ₜ d)) := rfl
theorem face₄_tmul (a b c d : H) : face₄ R H (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) =
    counit (R := R) d • (a ⊗ₜ (b ⊗ₜ c)) := by
  change a ⊗ₜ init₃ R H H (b ⊗ₜ (c ⊗ₜ d)) = _
  rw [init₃_tmul, TensorProduct.tmul_smul]

/-- `a ⊗ b ⊗ c ⊗ d ↦ (a ⊗ b ⊗ c) ⊗ d`. -/
noncomputable def split₄ (R H : Type*) [CommRing R] [AddCommGroup H] [Module R H]
    [Coalgebra R H] : H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] (H ⊗[R] (H ⊗[R] H)) ⊗[R] H :=
  (assocInv R H (H ⊗[R] H) H).comp (tmap (CoalgHom.id R H) (assocInv R H H H))

theorem split₄_tmul (a b c d : H) :
    split₄ R H (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) = (a ⊗ₜ (b ⊗ₜ c)) ⊗ₜ d := rfl

/-! The simplicial identities between the faces. -/

theorem dropL_face₂ : (dropL R H (H ⊗[R] H)).comp (face₂ m) = (left₃ m).comp (face₀ R H) :=
  dropL_tmap _ _

theorem dropL_face₃ : (dropL R H (H ⊗[R] H)).comp (face₃ m) = (right₃ m).comp (face₀ R H) :=
  dropL_tmap _ _

theorem dropL_face₄ : (dropL R H (H ⊗[R] H)).comp (face₄ R H) = (init₃ R H H).comp (face₀ R H) :=
  dropL_tmap _ _

theorem dropL_face₁ : (dropL R H (H ⊗[R] H)).comp (face₁ m) =
    (dropL R H (H ⊗[R] H)).comp (face₀ R H) :=
  hom_ext₄ fun a b c d => by
    change dropL R H (H ⊗[R] H) (face₁ m _) = dropL R H (H ⊗[R] H) (face₀ R H _)
    rw [face₁_tmul, face₀_tmul, map_smul, dropL_tmul, dropL_tmul, smul_smul,
      CoalgHomClass.counit_comp_apply, TensorProduct.counit_tmul, smul_eq_mul, mul_comm]

theorem init₃_face₄ : (init₃ R H H).comp (face₄ R H) = init₃ R H (H ⊗[R] H) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply]
    rw [face₄_tmul, map_smul, init₃_tmul, init₃_tmul, smul_smul, TensorProduct.counit_tmul,
      smul_eq_mul]

theorem init₃_face₃ : (init₃ R H H).comp (face₃ m) = init₃ R H (H ⊗[R] H) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply]
    rw [face₃_tmul, init₃_tmul, init₃_tmul, CoalgHomClass.counit_comp_apply]

theorem init₃_face₂ : (init₃ R H H).comp (face₂ m) = (right₃ m).comp (face₄ R H) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply]
    rw [face₂_tmul, init₃_tmul, face₄_tmul, map_smul, right₃_tmul]

theorem init₃_face₁ : (init₃ R H H).comp (face₁ m) = (left₃ m).comp (face₄ R H) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply]
    rw [face₁_tmul, init₃_tmul, face₄_tmul, map_smul, left₃_tmul]

theorem right₃_face₁ : (right₃ m).comp (face₁ m) = (left₃ m).comp (face₃ m) :=
  hom_ext₄ fun _ _ _ _ => rfl

theorem right₃_face₂ :
    (right₃ m).comp (face₂ m) = tmap (CoalgHom.id R H) (m.comp (left₃ m)) :=
  hom_ext₄ fun _ _ _ _ => rfl

theorem right₃_face₃ :
    (right₃ m).comp (face₃ m) = tmap (CoalgHom.id R H) (m.comp (right₃ m)) :=
  hom_ext₄ fun _ _ _ _ => rfl

theorem left₃_face₁ :
    (left₃ m).comp (face₁ m) = (tmap (m.comp (left₃ m)) (CoalgHom.id R H)).comp (split₄ R H) :=
  hom_ext₄ fun _ _ _ _ => rfl

theorem left₃_face₂ :
    (left₃ m).comp (face₂ m) = (tmap (m.comp (right₃ m)) (CoalgHom.id R H)).comp (split₄ R H) :=
  hom_ext₄ fun _ _ _ _ => rfl

theorem dropR_split₄ : (dropR R (H ⊗[R] (H ⊗[R] H)) H).comp (split₄ R H) = face₄ R H :=
  hom_ext₄ fun a b c d => by
    change dropR R (H ⊗[R] (H ⊗[R] H)) H (split₄ R H _) = _
    rw [split₄_tmul, dropR_tmul, face₄_tmul]

theorem dropR_assocInv : (dropR R (H ⊗[R] H) K).comp (assocInv R H H K) = init₃ R H K :=
  hom_ext₃ fun a b c => by
    change dropR R (H ⊗[R] H) K (assocInv R H H K _) = _
    rw [assocInv_tmul, dropR_tmul, init₃_tmul]

theorem dropL_assocInv : (dropL R (H ⊗[R] H) K).comp (assocInv R H H K) =
    (dropL R H K).comp (dropL R H (H ⊗[R] K)) :=
  hom_ext₃ fun a b c => by
    change dropL R (H ⊗[R] H) K (assocInv R H H K _) = dropL R H K (dropL R H (H ⊗[R] K) _)
    rw [assocInv_tmul, dropL_tmul, dropL_tmul, map_smul, dropL_tmul, smul_smul,
      TensorProduct.counit_tmul, smul_eq_mul, mul_comm]

/-! The faces for a product changed by a coinner automorphism. -/

theorem tmap_id_comp_coinner {C D D' : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup D'] [Module R D'] [Coalgebra R D']
    (g : D →ₗc[R] D') (w : (Functional R D)ˣ) :
    tmap (CoalgHom.id R C) (g.comp (coinner w)) =
      (tmap (CoalgHom.id R C) g).comp (coinner (pullUnits (dropL R C D) w)) := by
  rw [← tmap_id_coinner]
  exact hom_ext₂ fun _ _ => rfl

theorem tmap_comp_coinner_id {C D D' : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup D'] [Module R D'] [Coalgebra R D']
    (g : D →ₗc[R] D') (w : (Functional R D)ˣ) :
    tmap (g.comp (coinner w)) (CoalgHom.id R C) =
      (tmap g (CoalgHom.id R C)).comp (coinner (pullUnits (dropR R D C) w)) := by
  rw [← tmap_coinner_id]
  exact hom_ext₂ fun _ _ => rfl

theorem right₃_coinner (F : (Functional R (H ⊗[R] H))ˣ) :
    right₃ (m.comp (coinner F)) =
      (right₃ m).comp (coinner (pullUnits (dropL R H (H ⊗[R] H)) F)) :=
  tmap_id_comp_coinner m F

theorem left₃_coinner (F : (Functional R (H ⊗[R] H))ˣ) :
    left₃ (K := K) (m.comp (coinner F)) =
      (left₃ m).comp (coinner (pullUnits (init₃ R H K) F)) := by
  rw [left₃, tmap_comp_coinner_id, CoalgHom.comp_assoc, ← dropR_assocInv, pullUnits_comp,
    ← comp_coinner, ← CoalgHom.comp_assoc, left₃]

theorem face₁_coinner (F : (Functional R (H ⊗[R] H))ˣ) :
    face₁ (m.comp (coinner F)) =
      (face₁ m).comp (coinner (pullUnits (init₃ R H (H ⊗[R] H)) F)) :=
  left₃_coinner m F

theorem face₂_coinner (F : (Functional R (H ⊗[R] H))ˣ) :
    face₂ (m.comp (coinner F)) =
      (face₂ m).comp (coinner (pullUnits (face₀ R H) (pullUnits (init₃ R H H) F))) := by
  rw [face₂, left₃_coinner, tmap_id_comp_coinner]
  rfl

theorem face₃_coinner (F : (Functional R (H ⊗[R] H))ˣ) :
    face₃ (m.comp (coinner F)) =
      (face₃ m).comp (coinner (pullUnits (face₀ R H) (pullUnits (dropL R H (H ⊗[R] H)) F))) := by
  rw [face₃, right₃_coinner, tmap_id_comp_coinner]
  rfl

end Faces

/-- The two bracketings differ by the coinner automorphism of `φ`. -/
theorem quasi_assoc_iff {C K : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup K] [Module R K] [Coalgebra R K] (f g : C →ₗc[R] K) (φ : (Functional R C)ˣ) :
    (∀ t, f (actR φ.1 t) = g (actL φ.1 t)) ↔ f = g.comp (coinner φ⁻¹) := by
  constructor
  · intro h
    ext t
    change f t = g (coinner φ⁻¹ t)
    have h1 : actR φ.1 (actR (φ⁻¹).1 t) = t := by
      rw [← actR_mul, Units.mul_inv, actR_one, LinearMap.id_apply]
    rw [coinner_apply, inv_inv, ← h, h1]
  · rintro rfl t
    change g (coinner φ⁻¹ _) = _
    have h1 : actR (φ⁻¹).1 (actR φ.1 t) = t := by
      rw [← actR_mul, Units.inv_mul, actR_one, LinearMap.id_apply]
    rw [coinner_apply, inv_inv, h1]

/-- The twist of a functional on `H ⊗ H ⊗ H` by a functional `F` on `H ⊗ H`:
`F⁻¹(b₁, c₁) F⁻¹(a₁, b₂ c₂) φ(a₂, b₃, c₃) F(a₃ b₄, c₄) F(a₄, b₅)`. -/
noncomputable def twistCocycle (m : H ⊗[R] H →ₗc[R] H) (φ : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ)
    (F : (Functional R (H ⊗[R] H))ˣ) : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ :=
  (pullUnits (dropL R H (H ⊗[R] H)) F)⁻¹ * (pullUnits (right₃ m) F)⁻¹ * φ *
    pullUnits (left₃ m) F * pullUnits (init₃ R H H) F

theorem pullUnits_twistCocycle {C : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C]
    (j : C →ₗc[R] H ⊗[R] (H ⊗[R] H)) (m : H ⊗[R] H →ₗc[R] H)
    (φ : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ) (F : (Functional R (H ⊗[R] H))ˣ) :
    pullUnits j (twistCocycle m φ F) =
      (pullUnits ((dropL R H (H ⊗[R] H)).comp j) F)⁻¹ * (pullUnits ((right₃ m).comp j) F)⁻¹ *
        pullUnits j φ * pullUnits ((left₃ m).comp j) F * pullUnits ((init₃ R H H).comp j) F := by
  rw [twistCocycle, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, pullUnits_comp,
    pullUnits_comp, pullUnits_comp, pullUnits_comp]

private theorem group_identity {M : Type*} [Group M] {A12 A23 A34 x1 x4 y1 y4 z u v p0 p1 p2 p3 p4 : M}
    (hp : p0 * p2 * p4 = p3 * p1) (hc : A12 * A34 = A34 * A12) (hy : y1 = p0 * x1 * p0⁻¹)
    (hx : x4 = p4 * y4 * p4⁻¹) {s t : M} :
    (A34⁻¹ * s⁻¹ * p0 * t * A23) * (A23⁻¹ * (t⁻¹ * x1⁻¹ * p2 * x4 * z) * A23) *
        (A23⁻¹ * z⁻¹ * p4 * u * A12) =
      (A34⁻¹ * (s⁻¹ * y1⁻¹ * p3 * v * A12) * A34) *
        (A12⁻¹ * (A34⁻¹ * v⁻¹ * p1 * y4 * u) * A12) := by
  subst hy hx
  have h3 : p3 = p0 * p2 * p4 * p1⁻¹ := by rw [hp, mul_inv_cancel_right]
  subst h3
  have h : A12 * A34 * A12⁻¹ * A34⁻¹ = 1 := by rw [hc]; group
  calc _ = A34⁻¹ * s⁻¹ * p0 * x1⁻¹ * p2 * p4 * y4 * u * A12 := by group
    _ = A34⁻¹ * s⁻¹ * p0 * x1⁻¹ * p2 * p4 * p1⁻¹ * v * 1 * v⁻¹ * p1 * y4 * u * A12 := by group
    _ = _ := by rw [← h]; group

variable (Q : DualQuasiBialgebra R H)

theorem mul_right₃ : Q.mul.comp (right₃ Q.mul) = (Q.mul.comp (left₃ Q.mul)).comp (coinner Q.φ⁻¹) :=
  (quasi_assoc_iff _ _ _).1 Q.quasi_assoc

/-- The unit, as a coalgebra map from the ground ring. -/
noncomputable def unitHom : R →ₗc[R] H where
  toLinearMap := LinearMap.toSpanSingleton R H Q.one
  counit_comp := by ext; simp [Q.counit_one]
  map_comp_comul := by ext; simp [Q.comul_one]

/-- `a ↦ 1 ⊗ a`. -/
noncomputable def oneTensor (K : Type*) [AddCommGroup K] [Module R K] [Coalgebra R K] :
    K →ₗc[R] H ⊗[R] K :=
  (tmap Q.unitHom (CoalgHom.id R K)).comp
    ((Coalgebra.TensorProduct.lid R K).symm : K →ₗc[R] R ⊗[R] K)

/-- `a ↦ a ⊗ 1`. -/
noncomputable def tensorOne : H →ₗc[R] H ⊗[R] H :=
  (tmap (CoalgHom.id R H) Q.unitHom).comp
    ((Coalgebra.TensorProduct.rid R R H).symm : H →ₗc[R] H ⊗[R] R)

theorem oneTensor_apply {K : Type*} [AddCommGroup K] [Module R K] [Coalgebra R K] (a : K) :
    Q.oneTensor K a = Q.one ⊗ₜ a := by
  change ((1 : R) • Q.one) ⊗ₜ a = _
  rw [one_smul]

theorem tensorOne_apply (a : H) : Q.tensorOne a = a ⊗ₜ Q.one := by
  change a ⊗ₜ ((1 : R) • Q.one) = _
  rw [one_smul]

theorem pullUnits_oneTensor {F : (Functional R (H ⊗[R] H))ˣ}
    (hF : ∀ a, F.1 (Q.one ⊗ₜ a) = counit (R := R) a) : pullUnits (Q.oneTensor H) F = 1 := by
  ext a
  change F.1 (Q.oneTensor H a) = counit a
  rw [oneTensor_apply, hF]

theorem pullUnits_tensorOne {F : (Functional R (H ⊗[R] H))ˣ}
    (hF : ∀ a, F.1 (a ⊗ₜ Q.one) = counit (R := R) a) : pullUnits Q.tensorOne F = 1 := by
  ext a
  change F.1 (Q.tensorOne a) = counit a
  rw [tensorOne_apply, hF]

variable (F : (Functional R (H ⊗[R] H))ˣ)

/-- Changing a product by a coinner automorphism changes the comparison of its bracketings. -/
theorem comp_coinner_twist {C D K : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup K] [Module R K] [Coalgebra R K]
    (m : D →ₗc[R] K) (r l : C →ₗc[R] D) (F : (Functional R D)ˣ) (φ a b : (Functional R C)ˣ)
    (h : m.comp r = (m.comp l).comp (coinner φ⁻¹)) :
    (m.comp (coinner F)).comp (r.comp (coinner a)) =
      ((m.comp (coinner F)).comp (l.comp (coinner b))).comp
        (coinner (a⁻¹ * (pullUnits r F)⁻¹ * φ * pullUnits l F * b)⁻¹) := by
  have h1 := comp_coinner r F
  have h2 := comp_coinner l F
  have e1 : (m.comp (coinner F)).comp (r.comp (coinner a)) =
      (m.comp l).comp (coinner (φ⁻¹ * pullUnits r F * a)) := by
    rw [CoalgHom.comp_assoc, ← CoalgHom.comp_assoc (coinner F), ← h1, ← CoalgHom.comp_assoc,
      ← CoalgHom.comp_assoc, h, coinner_mul, coinner_mul]
    simp only [CoalgHom.comp_assoc]
  have e2 : (m.comp (coinner F)).comp (l.comp (coinner b)) =
      (m.comp l).comp (coinner (pullUnits l F * b)) := by
    rw [CoalgHom.comp_assoc, ← CoalgHom.comp_assoc (coinner F), ← h2, coinner_mul]
    simp only [CoalgHom.comp_assoc]
  rw [e1, e2, CoalgHom.comp_assoc (m.comp l), ← coinner_mul]
  congr 2
  group

theorem twist_quasi_assoc (t : H ⊗[R] (H ⊗[R] H)) :
    (Q.mul.comp (coinner F)) (right₃ (Q.mul.comp (coinner F))
      (actR (twistCocycle Q.mul Q.φ F).1 t)) =
    (Q.mul.comp (coinner F)) (left₃ (Q.mul.comp (coinner F))
      (actL (twistCocycle Q.mul Q.φ F).1 t)) := by
  refine (quasi_assoc_iff ((Q.mul.comp (coinner F)).comp (right₃ (Q.mul.comp (coinner F))))
    ((Q.mul.comp (coinner F)).comp (left₃ (Q.mul.comp (coinner F)))) _).2 ?_ t
  rw [right₃_coinner, left₃_coinner]
  exact comp_coinner_twist Q.mul (right₃ Q.mul) (left₃ Q.mul) F Q.φ _ _ Q.mul_right₃

theorem init₃_mul_face₃ : pullUnits (init₃ R H (H ⊗[R] H)) F *
      pullUnits (face₀ R H) (pullUnits (dropL R H (H ⊗[R] H)) F) =
    pullUnits (face₀ R H) (pullUnits (dropL R H (H ⊗[R] H)) F) *
      pullUnits (init₃ R H (H ⊗[R] H)) F := by
  have h := congrArg (pullUnits (assocInv R H H (H ⊗[R] H))) (pullUnits_drop_commute F F)
  rw [map_mul, map_mul, ← pullUnits_comp, ← pullUnits_comp, dropR_assocInv, dropL_assocInv] at h
  exact h

theorem pullUnits_right₃_face₃ : pullUnits ((right₃ Q.mul).comp (face₃ Q.mul)) F =
    pullUnits (face₀ R H) Q.φ * pullUnits ((right₃ Q.mul).comp (face₂ Q.mul)) F *
      (pullUnits (face₀ R H) Q.φ)⁻¹ := by
  rw [right₃_face₃, mul_right₃, tmap_id_comp_coinner, pullUnits_comp_coinner, ← right₃_face₂,
    map_inv, inv_inv]
  rfl

theorem pullUnits_left₃_face₂ : pullUnits ((left₃ Q.mul).comp (face₂ Q.mul)) F =
    pullUnits (face₄ R H) Q.φ * pullUnits ((left₃ Q.mul).comp (face₁ Q.mul)) F *
      (pullUnits (face₄ R H) Q.φ)⁻¹ := by
  rw [left₃_face₂, mul_right₃, tmap_comp_coinner_id, pullUnits_comp, pullUnits_comp_coinner,
    map_mul, map_mul, ← map_inv, inv_inv, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp,
    dropR_split₄, left₃_face₁, map_inv]

theorem twist_cocycle :
    pullUnits (face₀ R H) (twistCocycle Q.mul Q.φ F) *
        pullUnits (face₂ (Q.mul.comp (coinner F))) (twistCocycle Q.mul Q.φ F) *
          pullUnits (face₄ R H) (twistCocycle Q.mul Q.φ F) =
      pullUnits (face₃ (Q.mul.comp (coinner F))) (twistCocycle Q.mul Q.φ F) *
        pullUnits (face₁ (Q.mul.comp (coinner F))) (twistCocycle Q.mul Q.φ F) := by
  rw [face₁_coinner, face₂_coinner, face₃_coinner, pullUnits_comp_coinner, pullUnits_comp_coinner,
    pullUnits_comp_coinner]
  simp only [pullUnits_twistCocycle]
  rw [dropL_face₁, dropL_face₂, dropL_face₃, dropL_face₄, init₃_face₁, init₃_face₂, init₃_face₃,
    init₃_face₄, right₃_face₁]
  exact group_identity Q.cocycle (init₃_mul_face₃ F) (Q.pullUnits_right₃_face₃ F)
    (Q.pullUnits_left₃_face₂ F)

/-- `a ⊗ b ↦ a ⊗ 1 ⊗ b`. -/
noncomputable def oneMiddle : H ⊗[R] H →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  tmap (CoalgHom.id R H) (Q.oneTensor H)

theorem oneMiddle_tmul (a b : H) : Q.oneMiddle (a ⊗ₜ b) = a ⊗ₜ (Q.one ⊗ₜ b) := by
  change a ⊗ₜ Q.oneTensor H b = _
  rw [oneTensor_apply]

theorem dropL_oneMiddle :
    (dropL R H (H ⊗[R] H)).comp Q.oneMiddle = (Q.oneTensor H).comp (dropL R H H) :=
  dropL_tmap _ _

theorem right₃_oneMiddle : (right₃ Q.mul).comp Q.oneMiddle = CoalgHom.id R (H ⊗[R] H) :=
  hom_ext₂ fun a b => by
    rw [CoalgHom.coe_comp, Function.comp_apply, oneMiddle_tmul, right₃_tmul, Q.one_mul]; rfl

theorem left₃_oneMiddle : (left₃ Q.mul).comp Q.oneMiddle = CoalgHom.id R (H ⊗[R] H) :=
  hom_ext₂ fun a b => by
    rw [CoalgHom.coe_comp, Function.comp_apply, oneMiddle_tmul, left₃_tmul, Q.mul_one]; rfl

theorem init₃_oneMiddle :
    (init₃ R H H).comp Q.oneMiddle = Q.tensorOne.comp (dropR R H H) :=
  hom_ext₂ fun a b => by
    rw [CoalgHom.coe_comp, Function.comp_apply, oneMiddle_tmul, init₃_tmul, CoalgHom.coe_comp,
      Function.comp_apply, dropR_tmul, map_smul, tensorOne_apply]

theorem units_ext₂ {u v : (Functional R (H ⊗[R] H))ˣ}
    (h : ∀ a b, u.1 (a ⊗ₜ b) = v.1 (a ⊗ₜ b)) : u = v :=
  Units.ext (Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' h)))

theorem one_tmul (a b : H) : (1 : (Functional R (H ⊗[R] H))ˣ).1 (a ⊗ₜ b) =
    counit (R := R) a * counit (R := R) b := by
  change counit (R := R) (a ⊗ₜ[R] b) = _
  rw [TensorProduct.counit_tmul, smul_eq_mul, mul_comm]

theorem pullUnits_oneMiddle : pullUnits Q.oneMiddle Q.φ = 1 :=
  units_ext₂ fun a b => by
    change Q.φ.1 (Q.oneMiddle (a ⊗ₜ b)) = _
    rw [oneMiddle_tmul, Q.φ_one, one_tmul]

variable {F}

theorem twist_φ_one (hF₁ : ∀ a, F.1 (Q.one ⊗ₜ a) = counit (R := R) a)
    (hF₂ : ∀ a, F.1 (a ⊗ₜ Q.one) = counit (R := R) a) (a b : H) :
    (twistCocycle Q.mul Q.φ F).1 (a ⊗ₜ (Q.one ⊗ₜ b)) = counit (R := R) a * counit (R := R) b := by
  have h : pullUnits Q.oneMiddle (twistCocycle Q.mul Q.φ F) = 1 := by
    rw [pullUnits_twistCocycle, dropL_oneMiddle, right₃_oneMiddle, left₃_oneMiddle, init₃_oneMiddle,
      pullUnits_oneMiddle, pullUnits_comp, pullUnits_comp, Q.pullUnits_oneTensor hF₁,
      Q.pullUnits_tensorOne hF₂, map_one, map_one, pullUnits_id, inv_one, _root_.one_mul,
      _root_.mul_one, _root_.mul_one, inv_mul_cancel]
  rw [← oneMiddle_tmul, ← one_tmul, ← h]
  rfl

variable (F)

/-- The twist of a dual quasi-bialgebra by a 2-cochain: equation (8), for the product and `φ`. -/
noncomputable def twist (hF₁ : ∀ a, F.1 (Q.one ⊗ₜ a) = counit (R := R) a)
    (hF₂ : ∀ a, F.1 (a ⊗ₜ Q.one) = counit (R := R) a) : DualQuasiBialgebra R H where
  mul := Q.mul.comp (coinner F)
  one := Q.one
  counit_one := Q.counit_one
  comul_one := Q.comul_one
  one_mul a := by
    have h := comp_coinner (Q.oneTensor H) F
    rw [Q.pullUnits_oneTensor hF₁, coinner_one, CoalgHom.comp_id] at h
    have h' := CoalgHom.congr_fun h a
    rw [CoalgHom.coe_comp, Function.comp_apply, oneTensor_apply] at h'
    rw [CoalgHom.coe_comp, Function.comp_apply, ← h', Q.one_mul]
  mul_one a := by
    have h := comp_coinner Q.tensorOne F
    rw [Q.pullUnits_tensorOne hF₂, coinner_one, CoalgHom.comp_id] at h
    have h' := CoalgHom.congr_fun h a
    rw [CoalgHom.coe_comp, Function.comp_apply, tensorOne_apply] at h'
    rw [CoalgHom.coe_comp, Function.comp_apply, ← h', Q.mul_one]
  φ := twistCocycle Q.mul Q.φ F
  quasi_assoc := Q.twist_quasi_assoc F
  cocycle := Q.twist_cocycle F
  φ_one := Q.twist_φ_one hF₁ hF₂

end DualQuasiBialgebra
