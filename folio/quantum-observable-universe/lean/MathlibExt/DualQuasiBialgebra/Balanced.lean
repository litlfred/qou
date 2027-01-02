import MathlibExt.DualQuasiBialgebra.OfBialgebra
import MathlibExt.Ribbon

/-!
# Balanced categories of comodules

Let `𝓡` be a dual quasitriangular structure on `H`. A convolution-invertible functional `θ` on `H` with
`θ(a₁) a₂ = a₁ θ(a₂)`, `θ(1) = 1` and `θ(a b) = θ(a₁) θ(b₁) 𝓡(b₂, a₂) 𝓡(a₃, b₃)` gives the twist
`v ↦ v₀ θ(v₁)`, which makes the braided category of comodules balanced (`Comod.balanced`).

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

universe u w
variable {R : Type u} {H : Type w} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

theorem act_dropR {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (A : Coaction R H V) (B : Coaction R H W) (θ : Functional R H) :
    (A.tensor B).act (pull (dropR R H H) θ) = TensorProduct.map (A.act θ) .id :=
  TensorProduct.ext' fun v w => by
    rw [Coaction.act_tmul A B θ 1 _ (dropR_apply_tmul θ)]
    exact congrArg (A.act θ v ⊗ₜ[R] ·) (Coaction.act_one B w)

theorem act_dropL {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (A : Coaction R H V) (B : Coaction R H W) (θ : Functional R H) :
    (A.tensor B).act (pull (dropL R H H) θ) = TensorProduct.map .id (B.act θ) :=
  TensorProduct.ext' fun v w => by
    rw [Coaction.act_tmul A B 1 θ _ (dropL_apply_tmul θ)]
    exact congrArg (· ⊗ₜ[R] B.act θ w) (Coaction.act_one A v)

/-- A functional whose action on comodules is a balancing twist. -/
structure Balancing {Q : DualQuasiBialgebra R H} (T : Quasitriangular Q) where
  /-- The functional. -/
  θ : (Functional R H)ˣ
  central : ∀ a, actL θ.1 a = actR θ.1 a
  one : θ.1 Q.one = 1
  mul : pull Q.mul θ.1 = pull (dropR R H H) θ.1 * pull (dropL R H H) θ.1 * (pull (swap R H H) T.r.1 * T.r.1)

/-- A balancing functional from its inverse `t`, where `t(a b)` contains the inverse of the double braiding. -/
noncomputable def Balancing.ofInv {Q : DualQuasiBialgebra R H} (T : Quasitriangular Q) (t : (Functional R H)ˣ)
    (central : ∀ a, actL t.1 a = actR t.1 a) (one : t.1 Q.one = 1)
    (mul : pullUnits Q.mul t = pullUnits (dropR R H H) t * pullUnits (dropL R H H) t *
      (pullUnits (swap R H H) T.r * T.r)⁻¹) : Balancing T :=
  have hc : actL t.1 = actR t.1 := LinearMap.ext central
  have comm (v : (Functional R H)ˣ) : t * v = v * t := Units.ext <| Convolution.ext fun x => by
    change (t.1 * v.1) x = (v.1 * t.1) x
    rw [mul_eq_actL, mul_eq_actR, hc]
  have commR (v : (Functional R (H ⊗[R] H))ˣ) : pullUnits (dropR R H H) t * v = v * pullUnits (dropR R H H) t :=
    Units.ext <| Convolution.ext fun x => by
      change (pull (dropR R H H) t.1 * v.1) x = (v.1 * pull (dropR R H H) t.1) x
      rw [mul_eq_actL, mul_eq_actR, actL_dropR, actR_dropR, hc]
  have commL (v : (Functional R (H ⊗[R] H))ˣ) : pullUnits (dropL R H H) t * v = v * pullUnits (dropL R H H) t :=
    Units.ext <| Convolution.ext fun x => by
      change (pull (dropL R H H) t.1 * v.1) x = (v.1 * pull (dropL R H H) t.1) x
      rw [mul_eq_actL, mul_eq_actR, actL_dropL, actR_dropL, hc]
  { θ := t⁻¹
    central := fun a => by
      have hL : ∀ x, actL (t⁻¹).1 (actL t.1 x) = x := fun x => by
        rw [← actL_mul, ← Units.val_mul, mul_inv_cancel]; exact LinearMap.congr_fun actL_one x
      have hR : ∀ x, actR (t⁻¹).1 (actR t.1 x) = x := fun x => by
        rw [← actR_mul, ← Units.val_mul, inv_mul_cancel]; exact LinearMap.congr_fun actR_one x
      have hR' : ∀ x, actR t.1 (actR (t⁻¹).1 x) = x := fun x => by
        rw [← actR_mul, ← Units.val_mul, mul_inv_cancel]; exact LinearMap.congr_fun actR_one x
      conv_lhs => rw [← hR' a, ← hc]
      exact hL _
    one := by
      have h : (t⁻¹ * t).1 Q.one = (t⁻¹).1 Q.one * t.1 Q.one := by
        change ((t⁻¹).1 * t.1) Q.one = _
        rw [functional_mul_apply, Q.comul_one]; rfl
      rw [one, _root_.mul_one, inv_mul_cancel] at h
      rw [← h]; exact Q.counit_one
    mul := by
      have h : pullUnits Q.mul t⁻¹ = pullUnits (dropR R H H) t⁻¹ * pullUnits (dropL R H H) t⁻¹ *
          (pullUnits (swap R H H) T.r * T.r) := by
        have h1 := commR (pullUnits (swap R H H) T.r * T.r)
        have h2 := commL (pullUnits (swap R H H) T.r * T.r)
        have h3 := commR (pullUnits (dropL R H H) t)
        rw [map_inv, map_inv, map_inv, mul]
        generalize pullUnits (swap R H H) T.r * T.r = g at *
        generalize pullUnits (dropR R H H) t = a at *
        generalize pullUnits (dropL R H H) t = b at *
        have h4 : (a * b) * g = g * (a * b) := by rw [mul_assoc, h2, ← mul_assoc, h1, mul_assoc]
        rw [mul_inv_rev, inv_inv, ← mul_inv_rev, ← h3, mul_inv_eq_iff_eq_mul, mul_assoc, ← h4, ← mul_assoc,
          inv_mul_cancel, _root_.one_mul]
      exact congrArg Units.val h }

namespace Comod

variable {Q : DualQuasiBialgebra R H} {T : Quasitriangular Q} (Θ : Balancing T)

/-- The twist `v ↦ v₀ θ(v₁)`. -/
noncomputable def twistHom (X : Comod Q) : X ⟶ X :=
  ⟨X.coaction.act Θ.θ.1, fun v => by
    have h : actR Θ.θ.1 = actL Θ.θ.1 := LinearMap.ext fun a => (Θ.central a).symm
    rw [Coaction.ρ_act, h, ← Coaction.map_act_ρ]; rfl⟩

/-- The braided category of comodules with a balancing functional is balanced. -/
@[reducible] noncomputable def balanced :
    letI := braided T
    MathlibExt.BalancedCategory (Comod Q) :=
  letI := braided T
  { twist := twistHom Θ
    twist_isIso := fun X => (isoMk (X.coaction.actEquiv Θ.θ) (twistHom Θ X).covariant).isIso_hom
    twist_unit := hom_ext fun x => by
      change Θ.θ.1 Q.one • x = x
      rw [Θ.one, one_smul]
    twist_naturality := fun f => hom_ext fun x => (f.covariant.map_act Θ.θ.1 x)
    twist_tensor := fun X Y => hom_ext fun x => by
      have h := (covariant_comm X.coaction Y.coaction).map_act T.r.1 ((X.coaction.tensor Y.coaction).act T.r.1 x)
      rw [LinearEquiv.coe_coe] at h
      change ((X.coaction.tensor Y.coaction).push Q.mul).act Θ.θ.1 x = TensorProduct.map (X.coaction.act Θ.θ.1)
        (Y.coaction.act Θ.θ.1) (braidEquiv Y.coaction X.coaction T (braidEquiv X.coaction Y.coaction T x))
      rw [braidEquiv_apply, braidEquiv_apply, ← h, Coaction.act_push, Θ.mul, Coaction.act_mul, Coaction.act_mul,
        Coaction.act_mul, act_dropR, act_dropL, map_map_apply, LinearMap.id_comp, LinearMap.comp_id]
      exact congrArg _ ((TensorProduct.comm R X.carrier Y.carrier).symm_apply_apply _).symm }

end Comod

end DualQuasiBialgebra
