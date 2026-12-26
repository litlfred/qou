import Mathlib.Tactic.Group
import QOU.BraidsAndKnots.HAdicDrinfeld.QuasiBialgebra
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.CobarHomotopy

/-!
# Twists of an associator by symmetric invariant elements

Bean `qou-0klr`. `D : CasimirData k A` with a counit is a bialgebra with cocommutative coproduct `Δ` and
an invariant symmetric tensor `t`; the case of interest is `A = U(L)`.

* `IsAssociator D ε R Φ`: the conditions of Drinfeld's Theorem A on `Φ ∈ A^{⊗3}` for a fixed `R`:
  `Φ` commutes with `(Δ ⊗ id)Δ(a)` (his (1.1) with the undeformed `Δ`), the pentagon (1.2), the counit
  condition (1.4), and the two hexagons (1.6a), (1.6b).
* `IsTwist D ε F`: `F ∈ A ⊗ A` is symmetric, commutes with every `Δ(a)`, and is normalised by the counit.
* `twist`: `Φ ↦ F₂₃ · (id ⊗ Δ)(F) · Φ · (Δ ⊗ id)(F)⁻¹ · F₁₂⁻¹`, his (1.11).
* `isAssociator_twist`: the twist of an associator is an associator for the same `R`.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §1, (1.1)–(1.12)
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

/-! ## Two identities in a group -/

section Group

variable {G : Type*} [Group G]

/-- The pentagon for a twisted associator, in a group. The names are the legs: `a12_34` stands for
`(Δ ⊗ Δ)(F)`, and so on. -/
theorem group_pentagon {a34 a2_34 a1_234 a12_34 a12 a123_4 a12_3 a23_4 a23 a1_23 p0 p1 p2 p3 p4 : G}
    (hp : p3 * p1 = p0 * p2 * p4)
    (h12_34 : Commute a12 a34) (h12a : Commute a12 a12_34) (h12b : Commute a12 p1)
    (h12c : Commute a12 a123_4) (h12d : Commute a12 a12_3)
    (h34a : Commute a34 a12_34) (h34b : Commute a34 p3) (h34c : Commute a34 a1_234)
    (h34d : Commute a34 a2_34)
    (h23a : Commute a23 a23_4) (h23b : Commute a23 a1_234) (h23c : Commute a23 p2)
    (h23d : Commute a23 a123_4) (h23e : Commute a23 a1_23)
    (h0 : Commute p0 a1_234) (h4 : Commute p4 a123_4) :
    (a2_34 * a1_234 * p3 * a12_34⁻¹ * a12⁻¹) * (a34 * a12_34 * p1 * a123_4⁻¹ * a12_3⁻¹) =
      (a34 * a2_34 * p0 * a23_4⁻¹ * a23⁻¹) * (a23_4 * a1_234 * p2 * a123_4⁻¹ * a1_23⁻¹) *
        (a23 * a1_23 * p4 * a12_3⁻¹ * a12⁻¹) := by
  have e1 : (a2_34 * a1_234 * p3 * a12_34⁻¹ * a12⁻¹) * (a34 * a12_34 * p1 * a123_4⁻¹ * a12_3⁻¹) =
      a34 * a2_34 * a1_234 * (p3 * p1) * a123_4⁻¹ * a12_3⁻¹ * a12⁻¹ := by
    have k1 : a12⁻¹ * (a34 * a12_34 * p1 * a123_4⁻¹ * a12_3⁻¹) =
        (a34 * a12_34 * p1 * a123_4⁻¹ * a12_3⁻¹) * a12⁻¹ :=
      ((((h12_34.mul_right h12a).mul_right h12b).mul_right h12c.inv_right).mul_right
        h12d.inv_right).inv_left.eq
    have k2 : (a2_34 * a1_234 * p3) * a34 = a34 * (a2_34 * a1_234 * p3) :=
      ((h34d.mul_right h34c).mul_right h34b).eq.symm
    have k3 : a12_34⁻¹ * (a34 * a12_34) = a34 := by rw [h34a.eq, inv_mul_cancel_left]
    calc _ = a2_34 * a1_234 * p3 * a12_34⁻¹ *
          (a12⁻¹ * (a34 * a12_34 * p1 * a123_4⁻¹ * a12_3⁻¹)) := by simp only [mul_assoc]
      _ = (a2_34 * a1_234 * p3) * (a12_34⁻¹ * (a34 * a12_34)) * p1 * a123_4⁻¹ * a12_3⁻¹ * a12⁻¹ := by
        rw [k1]; simp only [mul_assoc]
      _ = _ := by rw [k3, k2]; simp only [mul_assoc]
  have e2 : (a34 * a2_34 * p0 * a23_4⁻¹ * a23⁻¹) * (a23_4 * a1_234 * p2 * a123_4⁻¹ * a1_23⁻¹) *
        (a23 * a1_23 * p4 * a12_3⁻¹ * a12⁻¹) =
      a34 * a2_34 * a1_234 * (p0 * p2 * p4) * a123_4⁻¹ * a12_3⁻¹ * a12⁻¹ := by
    have k1 : a23⁻¹ * (a23_4 * a1_234 * p2 * a123_4⁻¹ * a1_23⁻¹) * a23 =
        a23_4 * a1_234 * p2 * a123_4⁻¹ * a1_23⁻¹ := by
      rw [((((h23a.mul_right h23b).mul_right h23c).mul_right h23d.inv_right).mul_right
        h23e.inv_right).inv_left.eq, inv_mul_cancel_right]
    calc _ = a34 * a2_34 * p0 * a23_4⁻¹ *
          (a23⁻¹ * (a23_4 * a1_234 * p2 * a123_4⁻¹ * a1_23⁻¹) * a23) *
          (a1_23 * p4 * a12_3⁻¹ * a12⁻¹) := by simp only [mul_assoc]
      _ = a34 * a2_34 * (p0 * a1_234) * p2 * (a123_4⁻¹ * p4) * a12_3⁻¹ * a12⁻¹ := by
        rw [k1]; group
      _ = _ := by rw [h0.eq, h4.inv_right.eq.symm]; simp only [mul_assoc]
  rw [e1, e2, hp]

/-- The first hexagon for a twisted associator, in a group. -/
theorem group_hexagon1 {a12 a12_3 a13 a13_2 a23 a1_23 r13 r23 rr p p312 p132 : G}
    (h : rr = p312 * r13 * p132⁻¹ * r23 * p)
    (h1 : Commute r13 a13) (h2 : Commute r13 a13_2) (h3 : Commute r23 a23) (h4 : Commute r23 a1_23)
    (h5 : Commute rr a12_3) (h6 : Commute rr a12) :
    rr = (a12 * a12_3 * p312 * a13_2⁻¹ * a13⁻¹) * r13 *
      (a23 * a1_23 * p132 * a13_2⁻¹ * a13⁻¹)⁻¹ * r23 * (a23 * a1_23 * p * a12_3⁻¹ * a12⁻¹) := by
  have k1 : a13_2⁻¹ * a13⁻¹ * r13 * a13 * a13_2 = r13 := by
    rw [mul_assoc (a13_2⁻¹), ← h1.inv_right.eq, mul_assoc, mul_assoc, mul_assoc, inv_mul_cancel_left,
      h2.eq, inv_mul_cancel_left]
  have k2 : a1_23⁻¹ * a23⁻¹ * r23 * a23 * a1_23 = r23 := by
    rw [mul_assoc (a1_23⁻¹), ← h3.inv_right.eq, mul_assoc, mul_assoc, mul_assoc, inv_mul_cancel_left,
      h4.eq, inv_mul_cancel_left]
  calc rr = a12 * a12_3 * rr * a12_3⁻¹ * a12⁻¹ := by
        rw [mul_assoc a12, ← h5.eq, ← mul_assoc, mul_inv_cancel_right, ← h6.eq, mul_inv_cancel_right]
    _ = a12 * a12_3 * p312 * (a13_2⁻¹ * a13⁻¹ * r13 * a13 * a13_2) * p132⁻¹ *
          (a1_23⁻¹ * a23⁻¹ * r23 * a23 * a1_23) * p * a12_3⁻¹ * a12⁻¹ := by
        rw [k1, k2, h]; simp only [mul_assoc]
    _ = _ := by group

/-- The second hexagon for a twisted associator, in a group. -/
theorem group_hexagon2 {a12 a12_3 a13 a13_2 a23 a1_23 r13 r12 rr p p231 p213 : G}
    (h : rr = p231⁻¹ * r13 * p213 * r12 * p⁻¹)
    (h1 : Commute r13 a13) (h2 : Commute r13 a13_2) (h3 : Commute r12 a12) (h4 : Commute r12 a12_3)
    (h5 : Commute rr a1_23) (h6 : Commute rr a23) :
    rr = (a13 * a13_2 * p231 * a1_23⁻¹ * a23⁻¹)⁻¹ * r13 *
      (a13 * a13_2 * p213 * a12_3⁻¹ * a12⁻¹) * r12 * (a23 * a1_23 * p * a12_3⁻¹ * a12⁻¹)⁻¹ := by
  have k1 : a13_2⁻¹ * a13⁻¹ * r13 * a13 * a13_2 = r13 := by
    rw [mul_assoc (a13_2⁻¹), ← h1.inv_right.eq, mul_assoc, mul_assoc, mul_assoc, inv_mul_cancel_left,
      h2.eq, inv_mul_cancel_left]
  have k2 : a12_3⁻¹ * a12⁻¹ * r12 * a12 * a12_3 = r12 := by
    rw [mul_assoc (a12_3⁻¹), ← h3.inv_right.eq, mul_assoc, mul_assoc, mul_assoc, inv_mul_cancel_left,
      h4.eq, inv_mul_cancel_left]
  calc rr = a23 * a1_23 * rr * a1_23⁻¹ * a23⁻¹ := by
        rw [mul_assoc a23, ← h5.eq, ← mul_assoc, mul_inv_cancel_right, ← h6.eq, mul_inv_cancel_right]
    _ = a23 * a1_23 * p231⁻¹ * (a13_2⁻¹ * a13⁻¹ * r13 * a13 * a13_2) * p213 *
          (a12_3⁻¹ * a12⁻¹ * r12 * a12 * a12_3) * p⁻¹ * a1_23⁻¹ * a23⁻¹ := by
        rw [k1, k2, h]; simp only [mul_assoc]
    _ = _ := by group

end Group

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-! ## The ring structure of `A^{⊗4}`

Instance search does not find the distributive laws of `T4 k A` in the default budget, so they are named here. -/

section T4Ring

theorem T4.mul_add (x y z : T4 k A) : x * (y + z) = x * y + x * z :=
  @_root_.mul_add (T4 k A) _ _ (Algebra.TensorProduct.instRing).toDistrib.leftDistribClass x y z

theorem T4.mul_zero (x : T4 k A) : x * 0 = 0 :=
  @MulZeroClass.mul_zero (T4 k A) (Algebra.TensorProduct.instRing).toNonUnitalNonAssocSemiring.toMulZeroClass x

theorem T4.commute_add_right {x y z : T4 k A} (h : Commute x y) (h' : Commute x z) :
    Commute x (y + z) :=
  @Commute.add_right (T4 k A) (Algebra.TensorProduct.instRing).toDistrib x y z h h'

theorem T4.commute_add_left {x y z : T4 k A} (h : Commute x z) (h' : Commute y z) :
    Commute (x + y) z :=
  @Commute.add_left (T4 k A) (Algebra.TensorProduct.instRing).toDistrib x y z h h'

theorem T4.commute_zero_right (x : T4 k A) : Commute x 0 :=
  @Commute.zero_right (T4 k A) (Algebra.TensorProduct.instRing).toNonUnitalNonAssocSemiring.toMulZeroClass x

theorem T4.commute_zero_left (x : T4 k A) : Commute 0 x :=
  @Commute.zero_left (T4 k A) (Algebra.TensorProduct.instRing).toNonUnitalNonAssocSemiring.toMulZeroClass x

end T4Ring

theorem face2_cof2_tmul (D : CasimirData k A) (a b : A) : D.face2 (cof2 D.Δ (a ⊗ₜ[k] b)) =
    (((a ⊗ₜ[k] 1) ⊗ₜ[k] 1) ⊗ₜ[k] 1) * D.face0 (D.coprod3 b) := by
  simp only [cof2, CasimirData.face2, CasimirData.face0, CasimirData.coprod3, omit1,
    Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe,
    AlgHom.coe_coe]
  induction D.Δ b using TensorProduct.induction_on with
  | zero => simp [T4.mul_zero]
  | tmul u v =>
    simp only [AlgHom.coe_ofClass, AlgEquiv.coe_algHom, Algebra.TensorProduct.assoc_symm_tmul,
      Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply, AlgHom.coe_coe,
      CasimirData.leg23_eq_assoc, Algebra.TensorProduct.assoc_symm_tmul,
      Algebra.TensorProduct.tmul_mul_tmul, one_mul]
    congr 1
    induction D.Δ u using TensorProduct.induction_on with
    | zero => simp
    | tmul p q => simp
    | add p q hp hq => simp only [TensorProduct.tmul_add, map_add, mul_add, hp, hq]
  | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, T4.mul_add, hu, hv]

/-! ## Commutation of legs -/

section Commutation

variable (Δ : A →ₐ[k] A ⊗[k] A)

/-- `(Δ ⊗ id)(x)` with the two halves of the coproduct in the legs 1 and 3. -/
noncomputable def cof13 : A ⊗[k] A →ₐ[k] T3 k A := tau23.comp (cof1 Δ)

variable {Δ} {X : A ⊗[k] A} (hX : ∀ a, Commute X (Δ a))

include hX in
theorem commute_cof3_cof1 (Y : A ⊗[k] A) : Commute (cof3 X) (cof1 Δ Y) := by
  induction Y using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact Commute.zero_right _
  | tmul a b => exact (hX a).tmul (Commute.one_left b)
  | add x y hx hy => rw [map_add]; exact hx.add_right hy

include hX in
theorem commute_leg23_cof2 (Y : A ⊗[k] A) : Commute (leg23 X) (cof2 Δ Y) := by
  rw [CasimirData.leg23_eq_assoc]
  refine Commute.map (f := (Algebra.TensorProduct.assoc k k k A A A).symm) ?_
  induction Y using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact Commute.zero_right _
  | tmul a b => exact (Commute.one_left a).tmul (hX b)
  | add x y hx hy => rw [map_add]; exact hx.add_right hy

theorem tau23_cof3 (X : A ⊗[k] A) : tau23 (cof3 X) = leg13 X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [cof3, Algebra.TensorProduct.includeLeft_apply, leg13]
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]

include hX in
theorem commute_leg13_cof13 (Y : A ⊗[k] A) : Commute (leg13 X) (cof13 Δ Y) := by
  rw [← tau23_cof3]
  exact (commute_cof3_cof1 hX Y).map tau23

/-- `1 ⊗ Φ` commutes with `(id ⊗ Δ³)(Y)`. -/
theorem commute_face0_face2 {D : CasimirData k A} (Φ : T3 k A) (hΦ : ∀ a, Commute Φ (D.coprod3 a))
    (Y : A ⊗[k] A) : Commute (D.face0 Φ) (D.face2 (cof2 D.Δ Y)) := by
  have h1 : ∀ a : A, Commute (D.face0 Φ) (((a ⊗ₜ[k] 1) ⊗ₜ[k] 1) ⊗ₜ[k] 1) := by
    intro a
    clear hΦ
    induction Φ using TensorProduct.induction_on with
    | zero => rw [map_zero]; exact T4.commute_zero_left _
    | tmul x z =>
      simp only [CasimirData.face0, omit1, Algebra.TensorProduct.map_tmul, AlgHom.id_apply,
        CasimirData.leg23_eq_assoc]
      refine Commute.tmul ?_ (Commute.one_right z)
      induction x using TensorProduct.induction_on with
      | zero => simp
      | tmul p q =>
        simp only [Algebra.TensorProduct.assoc_symm_tmul]
        exact ((Commute.one_left a).tmul (Commute.one_right p)).tmul (Commute.one_right q)
      | add p q hp hq => simp only [TensorProduct.tmul_add, map_add]; exact hp.add_left hq
    | add x y hx hy => rw [map_add]; exact T4.commute_add_left hx hy
  induction Y using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]; exact T4.commute_zero_right _
  | tmul a b => rw [face2_cof2_tmul]; exact Commute.mul_right (S := T4 k A) (h1 a) ((hΦ b).map D.face0)
  | add x y hx hy => rw [map_add, map_add]; exact T4.commute_add_right hx hy

/-- `X ⊗ 1 ⊗ 1` commutes with `(Δ ⊗ id ⊗ id)(T)`. -/
theorem commute_face3_face1 {D : CasimirData k A} {X : A ⊗[k] A} (hX : ∀ a, Commute X (D.Δ a))
    (T : T3 k A) : Commute (D.face3 (cof3 X)) (D.face1 T) := by
  have h : D.face3 (cof3 X) = (X ⊗ₜ[k] 1) ⊗ₜ[k] 1 := by
    simp [CasimirData.face3, cof3, Algebra.TensorProduct.includeLeft_apply,
      Algebra.TensorProduct.one_def]
  rw [h]
  induction T using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact T4.commute_zero_right _
  | tmul x z =>
    simp only [CasimirData.face1, Algebra.TensorProduct.map_tmul, AlgHom.id_apply]
    refine Commute.tmul ?_ (Commute.one_left z)
    exact commute_cof3_cof1 hX x
  | add x y hx hy => rw [map_add]; exact T4.commute_add_right hx hy

/-- `1 ⊗ 1 ⊗ X` commutes with `(id ⊗ id ⊗ Δ)(T)`. -/
theorem commute_face0_face3 {D : CasimirData k A} {X : A ⊗[k] A} (hX : ∀ a, Commute X (D.Δ a))
    (T : T3 k A) : Commute (D.face0 (leg23 X)) (D.face3 T) := by
  have h : D.face0 (leg23 X) =
      (Algebra.TensorProduct.assoc k k k (A ⊗[k] A) A A).symm ((1 : A ⊗[k] A) ⊗ₜ[k] X) := by
    clear hX
    induction X using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => simp [CasimirData.face0, omit1, leg23, Algebra.TensorProduct.one_def]
    | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]
  rw [h]
  refine Commute.map (f := (Algebra.TensorProduct.assoc k k k (A ⊗[k] A) A A).symm) ?_
  induction T using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact Commute.zero_right _
  | tmul x z => exact (Commute.one_left x).tmul (hX z)
  | add x y hx hy => rw [map_add]; exact hx.add_right hy

/-- `1 ⊗ X ⊗ 1` commutes with `(id ⊗ Δ ⊗ id)(T)`. -/
theorem commute_face0_cof3_face2 {D : CasimirData k A} {X : A ⊗[k] A}
    (hX : ∀ a, Commute X (D.Δ a)) (T : T3 k A) : Commute (D.face0 (cof3 X)) (D.face2 T) := by
  have h : D.face0 (cof3 X) = leg23 X ⊗ₜ[k] 1 := by
    simp [CasimirData.face0, omit1, cof3, Algebra.TensorProduct.includeLeft_apply]
  rw [h]
  induction T using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact T4.commute_zero_right _
  | tmul x z =>
    simp only [CasimirData.face2, Algebra.TensorProduct.map_tmul, AlgHom.id_apply]
    refine Commute.tmul ?_ (Commute.one_left z)
    exact commute_leg23_cof2 hX x
  | add x y hx hy => rw [map_add]; exact T4.commute_add_right hx hy

/-- `Φ ⊗ 1` commutes with `(Δ³ ⊗ id)(Y)`. -/
theorem commute_face4_face1 {D : CasimirData k A} (Φ : T3 k A) (hΦ : ∀ a, Commute Φ (D.coprod3 a))
    (Y : A ⊗[k] A) : Commute (D.face4 Φ) (D.face1 (cof1 D.Δ Y)) := by
  induction Y using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]; exact T4.commute_zero_right _
  | tmul a b => exact (hΦ a).tmul (Commute.one_left b)
  | add x y hx hy => rw [map_add, map_add]; exact T4.commute_add_right hx hy

end Commutation

/-! ## Leg permutations of the cofaces -/

section Perm

variable (D : CasimirData k A)

local notation "cm" => Algebra.TensorProduct.comm k A A

theorem tau12_tau12 (T : T3 k A) : tau12 (tau12 T) = T :=
  EulerData.ext3 (f := (tau12 (k := k) (A := A)).toLinearMap ∘ₗ (tau12 (k := k) (A := A)).toLinearMap)
    (g := LinearMap.id) (fun x y z => by simp) T

theorem tau23_tau23 (T : T3 k A) : tau23 (tau23 T) = T :=
  EulerData.ext3 (f := (tau23 (k := k) (A := A)).toLinearMap ∘ₗ (tau23 (k := k) (A := A)).toLinearMap)
    (g := LinearMap.id) (fun x y z => by simp) T

theorem tau12_leg23 (X : A ⊗[k] A) : tau12 (leg23 X) = leg13 X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [leg23, leg13]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau12_cof3 (X : A ⊗[k] A) : tau12 (cof3 X) = cof3 (cm X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [cof3]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau12_cof1 (X : A ⊗[k] A) : tau12 (cof1 D.Δ X) = cof1 D.Δ X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [cof1, tau12, D.cocomm]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau12_cof2 (X : A ⊗[k] A) : tau12 (cof2 D.Δ X) = cof13 D.Δ (cm X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    simp only [cof2, cof13, cof1, Algebra.TensorProduct.map_tmul, AlgHom.id_apply,
      AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, Algebra.TensorProduct.comm_tmul]
    induction D.Δ b using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.tmul_add, TensorProduct.add_tmul, map_add, hu, hv]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau23_leg23 (X : A ⊗[k] A) : tau23 (leg23 X) = leg23 (cm X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [leg23]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau23_cof2 (X : A ⊗[k] A) : tau23 (cof2 D.Δ X) = cof2 D.Δ X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [cof2, tau23, D.cocomm]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau23_cof1 (X : A ⊗[k] A) : tau23 (cof1 D.Δ X) = cof13 D.Δ X := rfl

theorem comm_comm (X : A ⊗[k] A) : cm (cm X) = X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp
  | add x y hx hy => simp only [map_add, hx, hy]

theorem tau12_cof13 (X : A ⊗[k] A) : tau12 (cof13 D.Δ X) = cof2 D.Δ (cm X) := by
  rw [← tau12_tau12 (cof2 D.Δ (cm X)), tau12_cof2, comm_comm]

theorem tau23_cof13 (X : A ⊗[k] A) : tau23 (cof13 D.Δ X) = cof1 D.Δ X := tau23_tau23 _

theorem tau23_leg13 (X : A ⊗[k] A) : tau23 (leg13 X) = cof3 X := by
  rw [← tau23_cof3, tau23_tau23]

theorem tau12_leg13 (X : A ⊗[k] A) : tau12 (leg13 X) = leg23 X := by
  rw [← tau12_leg23, tau12_tau12]

end Perm

/-! ## Cosimplicial identities -/

section Cosimplicial

variable (D : CasimirData k A)

theorem leg23_tmul (a b : A) : (leg23 (a ⊗ₜ[k] b) : T3 k A) = (1 ⊗ₜ[k] a) ⊗ₜ[k] b := by simp [leg23]

theorem face1_leg23' (X : A ⊗[k] A) : D.face1 (leg23 X) = D.face0 (leg23 X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [CasimirData.face1, CasimirData.face0, omit1, leg23,
      Algebra.TensorProduct.one_def]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem face2_leg23' (X : A ⊗[k] A) : D.face2 (leg23 X) = D.face0 (cof1 D.Δ X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [CasimirData.face2, CasimirData.face0, omit1, cof1,
      CasimirData.leg23_eq_assoc]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem face3_leg23' (X : A ⊗[k] A) : D.face3 (leg23 X) = D.face0 (cof2 D.Δ X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    simp only [CasimirData.face3, CasimirData.face0, cof2, omit1, leg23,
      Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.includeRight_apply, AlgHom.id_apply,
      AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    induction D.Δ b using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem face4_leg23' (X : A ⊗[k] A) : D.face4 (leg23 X) = D.face0 (cof3 X) := by
  simp [CasimirData.face4, CasimirData.face0, omit1, omit4, cof3]

theorem face4_cof1 (X : A ⊗[k] A) : D.face4 (cof1 D.Δ X) = D.face1 (cof3 X) := by
  simp [CasimirData.face4, CasimirData.face1, omit4, cof3, cof1]

theorem face4_cof2 (X : A ⊗[k] A) : D.face4 (cof2 D.Δ X) = D.face2 (cof3 X) := by
  simp [CasimirData.face4, CasimirData.face2, omit4, cof3, cof2]

theorem face4_cof3 (X : A ⊗[k] A) : D.face4 (cof3 X) = D.face3 (cof3 X) := by
  simp [CasimirData.face4, CasimirData.face3, omit4, cof3, Algebra.TensorProduct.one_def]

theorem face3_cof1 (X : A ⊗[k] A) : D.face3 (cof1 D.Δ X) = D.face1 (cof2 D.Δ X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    simp only [CasimirData.face3, CasimirData.face1, cof2, cof1, Algebra.TensorProduct.map_tmul,
      AlgHom.id_apply, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    induction D.Δ b using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
  | add x y hx hy => simp only [map_add, hx, hy]

variable (hco : ∀ a, D.coprod3' a = D.coprod3 a)

include hco

theorem face2_cof1 (X : A ⊗[k] A) : D.face2 (cof1 D.Δ X) = D.face1 (cof1 D.Δ X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => exact congrArg (· ⊗ₜ[k] b) (hco a)
  | add x y hx hy => simp only [map_add, hx, hy]

theorem face3_cof2 (X : A ⊗[k] A) : D.face3 (cof2 D.Δ X) = D.face2 (cof2 D.Δ X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    have l : ∀ T : A ⊗[k] A, D.face3 ((Algebra.TensorProduct.assoc k k k A A A).symm (a ⊗ₜ[k] T)) =
        ((a ⊗ₜ[k] 1) ⊗ₜ[k] 1) ⊗ₜ[k] 1 * D.face0 ((Algebra.TensorProduct.assoc k k k A A A).symm
          (Algebra.TensorProduct.map (AlgHom.id k A) D.Δ T)) := by
      intro T
      induction T using TensorProduct.induction_on with
      | zero => simp [T4.mul_zero]
      | tmul u v =>
        simp only [CasimirData.face3, CasimirData.face0, omit1, Algebra.TensorProduct.assoc_symm_tmul,
          Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply,
          AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
        induction D.Δ v using TensorProduct.induction_on with
        | zero => simp [T4.mul_zero]
        | tmul p q => simp [leg23]
        | add p q hp hq => simp only [TensorProduct.tmul_add, map_add, T4.mul_add, hp, hq]
      | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, T4.mul_add, hu, hv]
    have r := face2_cof2_tmul D a b
    rw [r, ← hco b]
    exact l (D.Δ b)
  | add x y hx hy => simp only [map_add, hx, hy]

end Cosimplicial

/-! ## Associators and twists -/

/-- An algebra map on units. -/
abbrev um {B C : Type*} [Ring B] [Algebra k B] [Ring C] [Algebra k C] (f : B →ₐ[k] C) : Bˣ →* Cˣ :=
  Units.map (f : B →* C)

theorem um_comm {B C : Type*} [Ring B] [Algebra k B] [Ring C] [Algebra k C] (f : B →ₐ[k] C)
    {x y : Bˣ} (h : Commute (x : B) (y : B)) : Commute (um f x) (um f y) :=
  Commute.units_of_val (h.map f)

/-- An algebra map `A^{⊗3} → A^{⊗4}` on units. -/
abbrev um4 (f : T3 k A →ₐ[k] T4 k A) : (T3 k A)ˣ →* (T4 k A)ˣ := Units.map (f : T3 k A →* T4 k A)

/-- `F ↦ F₂₃` on units. -/
local notation "u₂₃" => um (leg23 : A ⊗[k] A →ₐ[k] T3 k A)

/-- `F ↦ F₁₃` on units. -/
local notation "u₁₃" => um (leg13 : A ⊗[k] A →ₐ[k] T3 k A)

/-- `F ↦ F₁₂` on units. -/
local notation "u₁₂" => um (cof3 : A ⊗[k] A →ₐ[k] T3 k A)

/-- `id ⊗ ε ⊗ id : A^{⊗3} → A^{⊗2}`. -/
def midCounit (ε : A →ₐ[k] k) : T3 k A →ₐ[k] A ⊗[k] A :=
  Algebra.TensorProduct.map
    ((Algebra.TensorProduct.rid k k A).toAlgHom.comp
      (Algebra.TensorProduct.map (AlgHom.id k A) ε)) (AlgHom.id k A)

/-- **The conditions of Drinfeld's Theorem A** on a unit `Φ` of `A^{⊗3}`, for a fixed unit `R` of `A ⊗ A`. -/
structure IsAssociator (D : CasimirData k A) (ε : A →ₐ[k] k) (R : (A ⊗[k] A)ˣ) (Φ : (T3 k A)ˣ) :
    Prop where
  /-- (1.1), with the undeformed coproduct: `Φ` commutes with `(Δ ⊗ id)Δ(a)`. -/
  invariant : ∀ a, Commute (Φ : T3 k A) (D.coprod3 a)
  /-- (1.2), the pentagon. -/
  pentagon : um4 D.face3 Φ * um4 D.face1 Φ = um4 D.face0 Φ * um4 D.face2 Φ * um4 D.face4 Φ
  /-- (1.4), `(id ⊗ ε ⊗ id)(Φ) = 1`. -/
  counit : midCounit ε (Φ : T3 k A) = 1
  /-- (1.6a), `(Δ ⊗ id)(R) = Φ³¹² R₁₃ (Φ¹³²)⁻¹ R₂₃ Φ`. -/
  hexagon1 : um (cof1 D.Δ) R = um rot312 Φ * u₁₃ R * (um tau23 Φ)⁻¹ * u₂₃ R * Φ
  /-- (1.6b), `(id ⊗ Δ)(R) = (Φ²³¹)⁻¹ R₁₃ Φ²¹³ R₁₂ Φ⁻¹`. -/
  hexagon2 : um (cof2 D.Δ) R = (um rot231 Φ)⁻¹ * u₁₃ R * um tau12 Φ * u₁₂ R * Φ⁻¹

/-- **The twisting elements**: symmetric, invariant and normalised units of `A ⊗ A`. -/
structure IsTwist (D : CasimirData k A) (ε : A →ₐ[k] k) (F : (A ⊗[k] A)ˣ) : Prop where
  invariant : ∀ a, Commute (F : A ⊗[k] A) (D.Δ a)
  symm : Algebra.TensorProduct.comm k A A (F : A ⊗[k] A) = F
  counit : Algebra.TensorProduct.lid k A (Algebra.TensorProduct.map ε (AlgHom.id k A) (F : A ⊗[k] A)) = 1

/-- **The twist** `Φ ↦ F₂₃ · (id ⊗ Δ)(F) · Φ · (Δ ⊗ id)(F)⁻¹ · F₁₂⁻¹`, Drinfeld's (1.11). -/
noncomputable def twist (Δ : A →ₐ[k] A ⊗[k] A) (F : (A ⊗[k] A)ˣ) (Φ : (T3 k A)ˣ) : (T3 k A)ˣ :=
  u₂₃ F * um (cof2 Δ) F * Φ * (um (cof1 Δ) F)⁻¹ * (u₁₂ F)⁻¹

section TwistLemmas

variable (D : CasimirData k A) {F : (A ⊗[k] A)ˣ}
  (hs : Algebra.TensorProduct.comm k A A (F : A ⊗[k] A) = F)

include hs

theorem rot312_twist (Φ : (T3 k A)ˣ) : um rot312 (twist D.Δ F Φ) =
    u₁₂ F * um (cof1 D.Δ) F * um rot312 Φ * (um (cof13 D.Δ) F)⁻¹ * (u₁₃ F)⁻¹ := by
  have h1 : um rot312 (u₂₃ F) = u₁₂ F := Units.ext (by
    simp [rot312, tau12_leg23, tau23_leg13])
  have h2 : um rot312 (um (cof2 D.Δ) F) = um (cof1 D.Δ) F := Units.ext (by
    simp [rot312, tau12_cof2, tau23_cof13, hs])
  have h3 : um rot312 (um (cof1 D.Δ) F) = um (cof13 D.Δ) F := Units.ext (by
    simp [rot312, tau12_cof1, tau23_cof1])
  have h4 : um rot312 (u₁₂ F) = u₁₃ F := Units.ext (by
    simp [rot312, tau12_cof3, tau23_cof3, hs])
  rw [twist, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, h1, h2, h3, h4]

theorem tau23_twist (Φ : (T3 k A)ˣ) : um tau23 (twist D.Δ F Φ) =
    u₂₃ F * um (cof2 D.Δ) F * um tau23 Φ * (um (cof13 D.Δ) F)⁻¹ * (u₁₃ F)⁻¹ := by
  have h1 : um tau23 (u₂₃ F) = u₂₃ F := Units.ext (by simp [tau23_leg23, hs])
  have h2 : um tau23 (um (cof2 D.Δ) F) = um (cof2 D.Δ) F := Units.ext (by simp [tau23_cof2])
  have h3 : um tau23 (um (cof1 D.Δ) F) = um (cof13 D.Δ) F := Units.ext (by simp [tau23_cof1])
  have h4 : um tau23 (u₁₂ F) = u₁₃ F := Units.ext (by simp [tau23_cof3])
  rw [twist, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, h1, h2, h3, h4]

theorem tau12_twist (Φ : (T3 k A)ˣ) : um tau12 (twist D.Δ F Φ) =
    u₁₃ F * um (cof13 D.Δ) F * um tau12 Φ * (um (cof1 D.Δ) F)⁻¹ * (u₁₂ F)⁻¹ := by
  have h1 : um tau12 (u₂₃ F) = u₁₃ F := Units.ext (by simp [tau12_leg23])
  have h2 : um tau12 (um (cof2 D.Δ) F) = um (cof13 D.Δ) F := Units.ext (by simp [tau12_cof2, hs])
  have h3 : um tau12 (um (cof1 D.Δ) F) = um (cof1 D.Δ) F := Units.ext (by simp [tau12_cof1])
  have h4 : um tau12 (u₁₂ F) = u₁₂ F := Units.ext (by simp [tau12_cof3, hs])
  rw [twist, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, h1, h2, h3, h4]

theorem rot231_twist (Φ : (T3 k A)ˣ) : um rot231 (twist D.Δ F Φ) =
    u₁₃ F * um (cof13 D.Δ) F * um rot231 Φ * (um (cof2 D.Δ) F)⁻¹ * (u₂₃ F)⁻¹ := by
  have h1 : um rot231 (u₂₃ F) = u₁₃ F := Units.ext (by
    simp [rot231, tau23_leg23, tau12_leg23, hs])
  have h2 : um rot231 (um (cof2 D.Δ) F) = um (cof13 D.Δ) F := Units.ext (by
    simp [rot231, tau23_cof2, tau12_cof2, hs])
  have h3 : um rot231 (um (cof1 D.Δ) F) = um (cof2 D.Δ) F := Units.ext (by
    simp [rot231, tau23_cof1, tau12_cof13, hs])
  have h4 : um rot231 (u₁₂ F) = u₂₃ F := Units.ext (by
    simp [rot231, tau23_cof3, tau12_leg13])
  rw [twist, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, h1, h2, h3, h4]

end TwistLemmas

section TwistAssociator

variable {D : CasimirData k A} {ε : A →ₐ[k] k} {F : (A ⊗[k] A)ˣ}

theorem commute_units3 {x y : (T3 k A)ˣ} (h : Commute (x : T3 k A) (y : T3 k A)) : Commute x y :=
  Units.ext h.eq

theorem commute_units4 {x y : (T4 k A)ˣ} (h : Commute (x : T4 k A) (y : T4 k A)) : Commute x y :=
  Units.ext h.eq

/-- **The twist satisfies the pentagon.** -/
theorem twist_pentagon (hco : ∀ a, D.coprod3' a = D.coprod3 a) (hF : ∀ a, Commute (F : A ⊗[k] A) (D.Δ a))
    {Φ : (T3 k A)ˣ} (hinv : ∀ a, Commute (Φ : T3 k A) (D.coprod3 a))
    (hp : um4 D.face3 Φ * um4 D.face1 Φ = um4 D.face0 Φ * um4 D.face2 Φ * um4 D.face4 Φ) :
    um4 D.face3 (twist D.Δ F Φ) * um4 D.face1 (twist D.Δ F Φ) =
      um4 D.face0 (twist D.Δ F Φ) * um4 D.face2 (twist D.Δ F Φ) * um4 D.face4 (twist D.Δ F Φ) := by
  have i1 : um4 D.face1 (u₂₃ F) = um4 D.face0 (u₂₃ F) := Units.ext (face1_leg23' D (F : A ⊗[k] A))
  have i2 : um4 D.face2 (u₂₃ F) = um4 D.face0 (um (cof1 D.Δ) F) := Units.ext (face2_leg23' D _)
  have i3 : um4 D.face2 (um (cof1 D.Δ) F) = um4 D.face1 (um (cof1 D.Δ) F) :=
    Units.ext (face2_cof1 D hco _)
  have i4 : um4 D.face3 (u₂₃ F) = um4 D.face0 (um (cof2 D.Δ) F) := Units.ext (face3_leg23' D _)
  have i5 : um4 D.face3 (um (cof2 D.Δ) F) = um4 D.face2 (um (cof2 D.Δ) F) :=
    Units.ext (face3_cof2 D hco _)
  have i6 : um4 D.face3 (um (cof1 D.Δ) F) = um4 D.face1 (um (cof2 D.Δ) F) := Units.ext (face3_cof1 D _)
  have i7 : um4 D.face4 (u₂₃ F) = um4 D.face0 (u₁₂ F) := Units.ext (face4_leg23' D _)
  have i8 : um4 D.face4 (um (cof2 D.Δ) F) = um4 D.face2 (u₁₂ F) := Units.ext (face4_cof2 D _)
  have i9 : um4 D.face4 (um (cof1 D.Δ) F) = um4 D.face1 (u₁₂ F) := Units.ext (face4_cof1 D _)
  have i10 : um4 D.face4 (u₁₂ F) = um4 D.face3 (u₁₂ F) := Units.ext (face4_cof3 D _)
  have c12 : ∀ T : (T3 k A)ˣ, Commute (um4 D.face3 (u₁₂ F)) (um4 D.face1 T) := fun T =>
    commute_units4 (commute_face3_face1 hF (T : T3 k A))
  have c34 : ∀ T : (T3 k A)ˣ, Commute (um4 D.face0 (u₂₃ F)) (um4 D.face3 T) := fun T =>
    commute_units4 (commute_face0_face3 hF (T : T3 k A))
  have c23 : ∀ T : (T3 k A)ˣ, Commute (um4 D.face0 (u₁₂ F)) (um4 D.face2 T) := fun T =>
    commute_units4 (commute_face0_cof3_face2 hF (T : T3 k A))
  have c0 : Commute (um4 D.face0 Φ) (um4 D.face2 (um (cof2 D.Δ) F)) :=
    commute_units4 (commute_face0_face2 (Φ : T3 k A) hinv (F : A ⊗[k] A))
  have c4 : Commute (um4 D.face4 Φ) (um4 D.face1 (um (cof1 D.Δ) F)) :=
    commute_units4 (commute_face4_face1 (Φ : T3 k A) hinv (F : A ⊗[k] A))
  have q12 := c12 (u₂₃ F); rw [i1] at q12
  have q34a := c34 (um (cof1 D.Δ) F); rw [i6] at q34a
  have q34c := c34 (um (cof2 D.Δ) F); rw [i5] at q34c
  have q34d := c34 (u₂₃ F); rw [i4] at q34d
  have q23a := c23 (u₂₃ F); rw [i2] at q23a
  have q23d := c23 (um (cof1 D.Δ) F); rw [i3] at q23d
  have key := group_pentagon hp q12 (c12 (um (cof2 D.Δ) F)) (c12 Φ) (c12 (um (cof1 D.Δ) F))
    (c12 (u₁₂ F)) q34a (c34 Φ) q34c q34d q23a (c23 (um (cof2 D.Δ) F)) (c23 Φ) q23d
    (c23 (u₁₂ F)) c0 c4
  simp only [twist, map_mul, map_inv, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10]
  exact key

/-- `(id ⊗ ε ⊗ id)` of the legs of `F`. -/
theorem midCounit_leg23 (X : A ⊗[k] A) : midCounit ε (leg23 X) =
    1 ⊗ₜ[k] Algebra.TensorProduct.lid k A (Algebra.TensorProduct.map ε (AlgHom.id k A) X) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [midCounit, leg23_tmul, TensorProduct.smul_tmul']
  | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]

theorem midCounit_cof3 (X : A ⊗[k] A) : midCounit ε (cof3 X) =
    (Algebra.TensorProduct.rid k k A (Algebra.TensorProduct.map (AlgHom.id k A) ε X)) ⊗ₜ[k] 1 := by
  simp [midCounit, cof3]

theorem midCounit_cof1 (hr : ∀ a, Algebra.TensorProduct.rid k k A
    (Algebra.TensorProduct.map (AlgHom.id k A) ε (D.Δ a)) = a) (X : A ⊗[k] A) :
    midCounit ε (cof1 D.Δ X) = X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [midCounit, cof1, hr]
  | add x y hx hy => simp only [map_add, hx, hy]

theorem midCounit_cof2 (hl : ∀ a, Algebra.TensorProduct.lid k A
    (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a) (X : A ⊗[k] A) :
    midCounit ε (cof2 D.Δ X) = X := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    have h : ∀ T : A ⊗[k] A, midCounit ε ((Algebra.TensorProduct.assoc k k k A A A).symm (a ⊗ₜ[k] T)) =
        a ⊗ₜ[k] Algebra.TensorProduct.lid k A (Algebra.TensorProduct.map ε (AlgHom.id k A) T) := by
      intro T
      induction T using TensorProduct.induction_on with
      | zero => simp
      | tmul u v => simp [midCounit, TensorProduct.smul_tmul']
      | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
    have := h (D.Δ b)
    rw [hl] at this
    exact this
  | add x y hx hy => simp only [map_add, hx, hy]

/-- The left counit of a symmetric tensor is its right counit. -/
theorem counit_right_of_symm (X : A ⊗[k] A) :
    Algebra.TensorProduct.rid k k A (Algebra.TensorProduct.map (AlgHom.id k A) ε X) =
      Algebra.TensorProduct.lid k A (Algebra.TensorProduct.map ε (AlgHom.id k A)
        (Algebra.TensorProduct.comm k A A X)) := by
  induction X using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp
  | add x y hx hy => simp only [map_add, hx, hy]

theorem commute_leg_map (f : A ⊗[k] A →ₐ[k] T3 k A) {x y : (A ⊗[k] A)ˣ}
    (h : Commute (x : A ⊗[k] A) (y : A ⊗[k] A)) : Commute (um f x) (um f y) :=
  commute_units3 (h.map f)

/-- The twist satisfies the first hexagon. -/
theorem twist_hexagon1 {R : (A ⊗[k] A)ˣ} {Φ : (T3 k A)ˣ}
    (h : um (cof1 D.Δ) R = um rot312 Φ * u₁₃ R * (um tau23 Φ)⁻¹ * u₂₃ R * Φ)
    (hF : ∀ a, Commute (F : A ⊗[k] A) (D.Δ a))
    (hs : Algebra.TensorProduct.comm k A A (F : A ⊗[k] A) = F)
    (hinv : ∀ a, Commute (R : A ⊗[k] A) (D.Δ a))
    (hR : Commute (R : A ⊗[k] A) (F : A ⊗[k] A)) :
    um (cof1 D.Δ) R = um rot312 (twist D.Δ F Φ) * u₁₃ R * (um tau23 (twist D.Δ F Φ))⁻¹ * u₂₃ R *
      twist D.Δ F Φ := by
  rw [rot312_twist D hs, tau23_twist D hs]
  exact group_hexagon1 h (commute_leg_map leg13 hR)
    (commute_units3 (commute_leg13_cof13 hinv (F : A ⊗[k] A))) (commute_leg_map leg23 hR)
    (commute_units3 (commute_leg23_cof2 hinv (F : A ⊗[k] A))) (commute_leg_map (cof1 D.Δ) hR)
    (commute_units3 (commute_cof3_cof1 hF (R : A ⊗[k] A))).symm

/-- The twist satisfies the second hexagon. -/
theorem twist_hexagon2 {R : (A ⊗[k] A)ˣ} {Φ : (T3 k A)ˣ}
    (h : um (cof2 D.Δ) R = (um rot231 Φ)⁻¹ * u₁₃ R * um tau12 Φ * u₁₂ R * Φ⁻¹)
    (hF : ∀ a, Commute (F : A ⊗[k] A) (D.Δ a))
    (hs : Algebra.TensorProduct.comm k A A (F : A ⊗[k] A) = F)
    (hinv : ∀ a, Commute (R : A ⊗[k] A) (D.Δ a))
    (hR : Commute (R : A ⊗[k] A) (F : A ⊗[k] A)) :
    um (cof2 D.Δ) R = (um rot231 (twist D.Δ F Φ))⁻¹ * u₁₃ R * um tau12 (twist D.Δ F Φ) * u₁₂ R *
      (twist D.Δ F Φ)⁻¹ := by
  rw [rot231_twist D hs, tau12_twist D hs]
  exact group_hexagon2 h (commute_leg_map leg13 hR)
    (commute_units3 (commute_leg13_cof13 hinv (F : A ⊗[k] A))) (commute_leg_map cof3 hR)
    (commute_units3 (commute_cof3_cof1 hinv (F : A ⊗[k] A))) (commute_leg_map (cof2 D.Δ) hR)
    (commute_units3 (commute_leg23_cof2 hF (R : A ⊗[k] A))).symm

/-- The twist commutes with the iterated coproduct. -/
theorem twist_invariant {Φ : (T3 k A)ˣ} (h : ∀ a, Commute (Φ : T3 k A) (D.coprod3 a))
    (hF : ∀ a, Commute (F : A ⊗[k] A) (D.Δ a)) (hco : ∀ a, D.coprod3' a = D.coprod3 a) (a : A) :
    Commute ((twist D.Δ F Φ : (T3 k A)ˣ) : T3 k A) (D.coprod3 a) := by
  have hc' : D.coprod3 a = cof2 D.Δ (D.Δ a) := (hco a).symm
  have e1 : Commute (leg23 (F : A ⊗[k] A)) (D.coprod3 a) := by
    rw [hc']; exact commute_leg23_cof2 hF _
  have e2 : Commute (cof2 D.Δ (F : A ⊗[k] A)) (D.coprod3 a) := by
    rw [hc']; exact (hF a).map (cof2 D.Δ)
  have e3 : Commute (cof1 D.Δ (F : A ⊗[k] A)) (D.coprod3 a) := (hF a).map (cof1 D.Δ)
  have e4 : Commute (cof3 (F : A ⊗[k] A)) (D.coprod3 a) := commute_cof3_cof1 hF (D.Δ a)
  exact (((e1.mul_left e2).mul_left (h a)).mul_left
    (Commute.units_inv_left (u := um (cof1 D.Δ) F) e3)).mul_left
      (Commute.units_inv_left (u := u₁₂ F) e4)

/-- The twist satisfies the counit condition. -/
theorem twist_counit {Φ : (T3 k A)ˣ} (h : midCounit ε (Φ : T3 k A) = 1) (hF : IsTwist D ε F)
    (hl : ∀ a, Algebra.TensorProduct.lid k A
      (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a) :
    midCounit ε ((twist D.Δ F Φ : (T3 k A)ˣ) : T3 k A) = 1 := by
  have hr : ∀ a, Algebra.TensorProduct.rid k k A
      (Algebra.TensorProduct.map (AlgHom.id k A) ε (D.Δ a)) = a := fun a => by
    rw [counit_right_of_symm, D.cocomm, hl]
  have m1 : um (midCounit ε) (u₂₃ F) = 1 := Units.ext (by
    have := midCounit_leg23 (ε := ε) (F : A ⊗[k] A)
    rw [hF.counit] at this
    exact this)
  have m2 : um (midCounit ε) (um (cof2 D.Δ) F) = F := Units.ext (midCounit_cof2 hl _)
  have m3 : um (midCounit ε) (um (cof1 D.Δ) F) = F := Units.ext (midCounit_cof1 hr _)
  have m4 : um (midCounit ε) (u₁₂ F) = 1 := Units.ext (by
    have := midCounit_cof3 (ε := ε) (F : A ⊗[k] A)
    rw [counit_right_of_symm, hF.symm, hF.counit] at this
    exact this)
  have m5 : um (midCounit ε) Φ = 1 := Units.ext h
  have : um (midCounit ε) (twist D.Δ F Φ) = 1 := by
    rw [twist, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, m1, m2, m3, m4, m5]
    group
  exact congrArg Units.val this

/-- **The twist of an associator is an associator**, for the same `R`. The hypothesis `hR` says that `R` commutes with
`F`; for `R = E(c t)` on `U(L)` it holds because `t` is half of `Δ(C) − C ⊗ 1 − 1 ⊗ C` with `C` central. -/
theorem isAssociator_twist {R : (A ⊗[k] A)ˣ} {Φ : (T3 k A)ˣ} (h : IsAssociator D ε R Φ)
    (hF : IsTwist D ε F) (hco : ∀ a, D.coprod3' a = D.coprod3 a)
    (hl : ∀ a, Algebra.TensorProduct.lid k A
      (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a)
    (hinv : ∀ a, Commute (R : A ⊗[k] A) (D.Δ a))
    (hR : Commute (R : A ⊗[k] A) (F : A ⊗[k] A)) :
    IsAssociator D ε R (twist D.Δ F Φ) :=
  ⟨twist_invariant h.invariant hF.invariant hco,
    twist_pentagon hco hF.invariant h.invariant h.pentagon, twist_counit h.counit hF hl,
    twist_hexagon1 h.hexagon1 hF.invariant hF.symm hinv hR,
    twist_hexagon2 h.hexagon2 hF.invariant hF.symm hinv hR⟩

/-- Twists compose. -/
theorem twist_twist {G : (A ⊗[k] A)ˣ} (hG : ∀ a, Commute (G : A ⊗[k] A) (D.Δ a))
    (Φ : (T3 k A)ˣ) :
    twist D.Δ F (twist D.Δ G Φ) = twist D.Δ (F * G) Φ := by
  have c1 : Commute (u₂₃ G) (um (cof2 D.Δ) F) := commute_units3 (commute_leg23_cof2 hG _)
  have c2 : Commute (u₁₂ G) (um (cof1 D.Δ) F) := commute_units3 (commute_cof3_cof1 hG _)
  simp only [twist, map_mul, mul_inv_rev]
  calc _ = u₂₃ F * (um (cof2 D.Δ) F * u₂₃ G) * um (cof2 D.Δ) G * Φ * (um (cof1 D.Δ) G)⁻¹ *
        ((u₁₂ G)⁻¹ * (um (cof1 D.Δ) F)⁻¹) * (u₁₂ F)⁻¹ := by simp only [mul_assoc]
    _ = _ := by rw [← c1.eq, c2.inv_inv.eq]; simp only [mul_assoc]

end TwistAssociator

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
