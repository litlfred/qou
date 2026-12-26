import MathlibExt.DualQuasiBialgebra.GroupAlgebra

/-!
# Dual quasitriangular structures

A dual quasitriangular structure on a dual quasi-bialgebra `H` is an invertible functional `𝓡` on
`H ⊗ H` with the two hexagon identities and `b₁ a₁ 𝓡(a₂, b₂) = 𝓡(a₁, b₁) a₂ b₂`. A
quasi-bicharacter on a commutative monoid with a 3-cocycle gives one on the monoid algebra, and the
hexagon identities pull back along multiplicative coalgebra maps.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2, equations
(5), (6), (7) and (10) (arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section Perm

variable (R : Type*) [CommRing R]

/-- `a ⊗ b ↦ b ⊗ a`, as a coalgebra map. -/
noncomputable def swap (C D : Type*) [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup D] [Module R D] [Coalgebra R D] : C ⊗[R] D →ₗc[R] D ⊗[R] C :=
  { (TensorProduct.comm R C D).toLinearMap with
    counit_comp := TensorProduct.ext' fun c d => by
      change counit (R := R) (d ⊗ₜ[R] c) = counit (R := R) (c ⊗ₜ[R] d)
      rw [TensorProduct.counit_tmul, TensorProduct.counit_tmul, smul_eq_mul, smul_eq_mul, mul_comm]
    map_comp_comul := TensorProduct.ext' fun c d => by
      change TensorProduct.map (TensorProduct.comm R C D).toLinearMap
        (TensorProduct.comm R C D).toLinearMap (comul (c ⊗ₜ[R] d)) = comul (d ⊗ₜ[R] c)
      rw [TensorProduct.comul_tmul, TensorProduct.comul_tmul]
      generalize (comul (R := R) c) = s
      generalize (comul (R := R) d) = t
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, TensorProduct.add_tmul, ha, hb]
      | tmul d₁ d₂ =>
        induction s with
        | zero => simp
        | add a b ha hb =>
          simp only [map_add, TensorProduct.tmul_add, TensorProduct.add_tmul, ha, hb]
        | tmul c₁ c₂ => rfl }

variable (H : Type*) [AddCommGroup H] [Module R H] [Coalgebra R H]

/-- `a ⊗ b ⊗ c ↦ a ⊗ c ⊗ b`. -/
noncomputable def permACB : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  tmap (CoalgHom.id R H) (swap R H H)

/-- `a ⊗ b ⊗ c ↦ c ⊗ a ⊗ b`. -/
noncomputable def permCAB : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  (swap R (H ⊗[R] H) H).comp (assocInv R H H H)

/-- `a ⊗ b ⊗ c ↦ b ⊗ c ⊗ a`. -/
noncomputable def permBCA : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  (permCAB R H).comp (permCAB R H)

/-- `a ⊗ b ⊗ c ↦ b ⊗ a ⊗ c`. -/
noncomputable def permBAC : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  (permACB R H).comp (permBCA R H)

/-- `a ⊗ b ⊗ c ↦ ε(b) a ⊗ c`. -/
noncomputable def pairAC : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] H :=
  tmap (CoalgHom.id R H) (dropL R H H)

variable {R H}

theorem swap_tmul (a b : H) : swap R H H (a ⊗ₜ b) = b ⊗ₜ a := rfl
theorem permACB_tmul (a b c : H) : permACB R H (a ⊗ₜ (b ⊗ₜ c)) = a ⊗ₜ (c ⊗ₜ b) := rfl
theorem permCAB_tmul (a b c : H) : permCAB R H (a ⊗ₜ (b ⊗ₜ c)) = c ⊗ₜ (a ⊗ₜ b) := rfl
theorem permBCA_tmul (a b c : H) : permBCA R H (a ⊗ₜ (b ⊗ₜ c)) = b ⊗ₜ (c ⊗ₜ a) := rfl
theorem permBAC_tmul (a b c : H) : permBAC R H (a ⊗ₜ (b ⊗ₜ c)) = b ⊗ₜ (a ⊗ₜ c) := rfl
theorem pairAC_tmul (a b c : H) :
    pairAC R H (a ⊗ₜ (b ⊗ₜ c)) = counit (R := R) b • (a ⊗ₜ c) := TensorProduct.tmul_smul _ _ _

end Perm

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

/-- The first hexagon, equation (5):
`𝓡(a b, c) = φ(c₁, a₁, b₁) 𝓡(a₂, c₂) φ⁻¹(a₃, c₃, b₂) 𝓡(b₃, c₄) φ(a₄, b₄, c₅)`. -/
def HexagonLeft (m : H ⊗[R] H →ₗc[R] H) (φ : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ)
    (r : (Functional R (H ⊗[R] H))ˣ) : Prop :=
  pullUnits (left₃ m) r = pullUnits (permCAB R H) φ * pullUnits (pairAC R H) r *
    (pullUnits (permACB R H) φ)⁻¹ * pullUnits (dropL R H (H ⊗[R] H)) r * φ

/-- The second hexagon, equation (6):
`𝓡(a, b c) = φ⁻¹(b₁, c₁, a₁) 𝓡(a₂, c₂) φ(b₂, a₃, c₃) 𝓡(a₄, b₃) φ⁻¹(a₅, b₄, c₄)`. -/
def HexagonRight (m : H ⊗[R] H →ₗc[R] H) (φ : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ)
    (r : (Functional R (H ⊗[R] H))ˣ) : Prop :=
  pullUnits (right₃ m) r = (pullUnits (permBCA R H) φ)⁻¹ * pullUnits (pairAC R H) r *
    pullUnits (permBAC R H) φ * pullUnits (init₃ R H H) r * φ⁻¹

/-- A dual quasitriangular structure. -/
structure Quasitriangular (Q : DualQuasiBialgebra R H) where
  /-- The functional. -/
  r : (Functional R (H ⊗[R] H))ˣ
  hexagon_left : HexagonLeft Q.mul Q.φ r
  hexagon_right : HexagonRight Q.mul Q.φ r
  /-- Equation (7): `b₁ a₁ 𝓡(a₂, b₂) = 𝓡(a₁, b₁) a₂ b₂`. -/
  quasi_comm : ∀ t, Q.mul (swap R H H (actR r.1 t)) = Q.mul (actL r.1 t)

section Pullback

variable {K : Type*} [AddCommGroup K] [Module R K] [Coalgebra R K] (π : H →ₗc[R] K)
  {m : H ⊗[R] H →ₗc[R] H} {m' : K ⊗[R] K →ₗc[R] K}
  {φ : (Functional R (K ⊗[R] (K ⊗[R] K)))ˣ} {r : (Functional R (K ⊗[R] K))ˣ}

theorem tmap_left₃ (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    (tmap π π).comp (left₃ m) = (left₃ m').comp (cube π) :=
  hom_ext₃ fun a b c => congrArg (· ⊗ₜ[R] π c) (h a b)

theorem tmap_right₃ (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    (tmap π π).comp (right₃ m) = (right₃ m').comp (cube π) :=
  hom_ext₃ fun a b c => congrArg (π a ⊗ₜ[R] ·) (h b c)

theorem tmap_pairAC : (tmap π π).comp (pairAC R H) = (pairAC R K).comp (cube π) :=
  hom_ext₃ fun a b c => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply, cube_tmul,
      pairAC_tmul, pairAC_tmul, map_smul, CoalgHomClass.counit_comp_apply]
    rfl

theorem tmap_init₃ : (tmap π π).comp (init₃ R H H) = (init₃ R K K).comp (cube π) :=
  hom_ext₃ fun a b c => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply, cube_tmul,
      init₃_tmul, init₃_tmul, map_smul, CoalgHomClass.counit_comp_apply]
    rfl

theorem tmap_dropL :
    (tmap π π).comp (dropL R H (H ⊗[R] H)) = (dropL R K (K ⊗[R] K)).comp (cube π) :=
  (dropL_tmap π (tmap π π)).symm

theorem cube_perm {p : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] (H ⊗[R] H)}
    {p' : K ⊗[R] (K ⊗[R] K) →ₗc[R] K ⊗[R] (K ⊗[R] K)}
    (h : ∀ a b c, cube π (p (a ⊗ₜ (b ⊗ₜ c))) = p' (π a ⊗ₜ (π b ⊗ₜ π c))) :
    (cube π).comp p = p'.comp (cube π) := hom_ext₃ h

theorem HexagonLeft.pullback (hr : HexagonLeft m' φ r)
    (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    HexagonLeft m (pullUnits (cube π) φ) (pullUnits (tmap π π) r) := by
  rw [HexagonLeft, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp,
    ← pullUnits_comp, tmap_left₃ π h, tmap_pairAC, tmap_dropL,
    cube_perm π (p := permCAB R H) (p' := permCAB R K) fun _ _ _ => rfl,
    cube_perm π (p := permACB R H) (p' := permACB R K) fun _ _ _ => rfl,
    pullUnits_comp, pullUnits_comp, pullUnits_comp, pullUnits_comp, pullUnits_comp, hr]
  simp only [map_mul, map_inv]

theorem HexagonRight.pullback (hr : HexagonRight m' φ r)
    (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    HexagonRight m (pullUnits (cube π) φ) (pullUnits (tmap π π) r) := by
  rw [HexagonRight, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp,
    ← pullUnits_comp, tmap_right₃ π h, tmap_pairAC, tmap_init₃,
    cube_perm π (p := permBCA R H) (p' := permBCA R K) fun _ _ _ => rfl,
    cube_perm π (p := permBAC R H) (p' := permBAC R K) fun _ _ _ => rfl,
    pullUnits_comp, pullUnits_comp, pullUnits_comp, pullUnits_comp, pullUnits_comp, hr]
  simp only [map_mul, map_inv]

end Pullback

/-! ### Quasi-bicharacters -/

/-- A quasi-bicharacter for the 3-cocycle `φ`: equation (10). -/
structure QuasiBicharacter {G R : Type*} [CommMonoid G] [CommRing R] (φ : UnitCocycle₃ G R) where
  /-- The values. -/
  toFun : G → G → Rˣ
  mul_left : ∀ x y z, toFun (x * y) z =
    toFun x z * toFun y z * (φ z x y * φ x y z / φ x z y)
  mul_right : ∀ x y z, toFun x (y * z) =
    toFun x z * toFun x y * (φ y x z / (φ y z x * φ x y z))

variable {G : Type*} [CommMonoid G]

/-- The braiding `F(x, y) / F(y, x)` of a 2-cochain is a quasi-bicharacter for its coboundary. -/
def QuasiBicharacter.ofCochain (F : UnitCochain G R) :
    QuasiBicharacter (UnitCocycle₃.ofCochain F) where
  toFun := F.braid
  mul_left x y z := by
    rw [← mul_div_assoc, eq_div_iff_mul_eq']
    exact F.braid_mul_left x y z
  mul_right x y z := by
    rw [← mul_div_assoc, eq_div_iff_mul_eq']
    exact F.braid_mul_right x y z

theorem hexagonLeft_group {φ : UnitCocycle₃ G R} (χ : QuasiBicharacter φ) :
    HexagonLeft (groupMul R G) (units₃ φ) (units₂ χ.toFun) :=
  Units.ext <| functional_ext₃ fun x y z => by
  have hg := groupLike₃ (R := R) x y z
  have hi : ((pullUnits (permACB R (MonoidAlgebra R G)) (units₃ φ))⁻¹).1
      (δ R x ⊗ₜ (δ R y ⊗ₜ δ R z)) = ((φ x z y)⁻¹ : Rˣ) := functional₃_δ _ x z y
  change (pullUnits (left₃ (groupMul R G)) (units₂ χ.toFun)).1 _ =
    (pullUnits _ (units₃ φ) * pullUnits _ (units₂ χ.toFun) *
      (pullUnits _ (units₃ φ))⁻¹ * pullUnits _ (units₂ χ.toFun) * units₃ φ).1 _
  rw [Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, hg.mul_apply, hg.mul_apply,
    hg.mul_apply, hg.mul_apply, hi, coe_pullUnits, coe_pullUnits, coe_pullUnits, coe_pullUnits,
    pull_apply, pull_apply, pull_apply, pull_apply, left₃_tmul, permCAB_tmul, pairAC_tmul,
    dropL_tmul, (groupLike_δ x).2, (groupLike_δ y).2, one_smul, one_smul, groupMul_δ, units₂_δ,
    units₂_δ, units₂_δ, units₃_δ, units₃_δ, χ.mul_left, div_eq_mul_inv]
  push_cast
  ring

theorem hexagonRight_group {φ : UnitCocycle₃ G R} (χ : QuasiBicharacter φ) :
    HexagonRight (groupMul R G) (units₃ φ) (units₂ χ.toFun) :=
  Units.ext <| functional_ext₃ fun x y z => by
  have hg := groupLike₃ (R := R) x y z
  have hi : ((pullUnits (permBCA R (MonoidAlgebra R G)) (units₃ φ))⁻¹).1
      (δ R x ⊗ₜ (δ R y ⊗ₜ δ R z)) = ((φ y z x)⁻¹ : Rˣ) := functional₃_δ _ y z x
  have hi' : ((units₃ (R := R) φ)⁻¹).1 (δ R x ⊗ₜ (δ R y ⊗ₜ δ R z)) = ((φ x y z)⁻¹ : Rˣ) :=
    functional₃_δ _ x y z
  change (pullUnits (right₃ (groupMul R G)) (units₂ χ.toFun)).1 _ =
    ((pullUnits _ (units₃ φ))⁻¹ * pullUnits _ (units₂ χ.toFun) *
      pullUnits _ (units₃ φ) * pullUnits _ (units₂ χ.toFun) * (units₃ φ)⁻¹).1 _
  rw [Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, hg.mul_apply, hg.mul_apply,
    hg.mul_apply, hg.mul_apply, hi, hi', coe_pullUnits, coe_pullUnits, coe_pullUnits,
    coe_pullUnits, pull_apply, pull_apply, pull_apply, pull_apply, right₃_tmul, permBAC_tmul,
    pairAC_tmul, init₃_tmul, (groupLike_δ y).2, (groupLike_δ z).2, one_smul, one_smul, groupMul_δ,
    units₂_δ, units₂_δ, units₂_δ, units₃_δ, χ.mul_right, div_eq_mul_inv, mul_inv]
  push_cast
  ring

theorem quasi_comm_group (r : G → G → Rˣ) :
    ∀ t, groupMul R G (swap R _ _ (actR (units₂ r).1 t)) = groupMul R G (actL (units₂ r).1 t) := by
  refine LinearMap.congr_fun
    (f := (groupMul R G).toLinearMap ∘ₗ (swap R _ _).toLinearMap ∘ₗ actR (units₂ r).1)
    (g := (groupMul R G).toLinearMap ∘ₗ actL (units₂ r).1)
    (δ_ext_right fun x => δ_ext fun y => ?_)
  change groupMul R G (swap R _ _ (actR (units₂ r).1 (δ R x ⊗ₜ δ R y))) =
    groupMul R G (actL (units₂ r).1 (δ R x ⊗ₜ δ R y))
  rw [(groupLike₂ x y).actR, (groupLike₂ x y).actL, map_smul, map_smul, map_smul, swap_tmul,
    groupMul_δ, groupMul_δ, mul_comm]

/-- The dual quasitriangular structure of `(R[G], φ)` given by a quasi-bicharacter. -/
noncomputable def quasitriangularOfGroup {φ : UnitCocycle₃ G R} (χ : QuasiBicharacter φ) :
    Quasitriangular (ofGroupCocycle φ) where
  r := units₂ χ.toFun
  hexagon_left := hexagonLeft_group χ
  hexagon_right := hexagonRight_group χ
  quasi_comm := quasi_comm_group χ.toFun

end DualQuasiBialgebra
