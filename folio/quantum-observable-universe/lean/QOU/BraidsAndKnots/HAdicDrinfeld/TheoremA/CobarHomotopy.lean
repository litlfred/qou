import QOU.BraidsAndKnots.HAdicDrinfeld.Pentagon

/-!
# A homotopy for three-cochains of a cocommutative coalgebra

Bean `qou-0klr`. Let `A` be an algebra with a cocommutative coproduct `Δ`. Suppose given a linear map `e` with
primitive values, and the coderivation `w(a) = Σ e(a') a''` (`EulerData`; for `U(L)` see
`EnvelopePowers.lean`, where `w` multiplies `x^n` by `n`).

For `f ∈ A^{⊗3}` put `s(f) = g + g₂₁` with `g = Σ e(x) y ⊗ z` when `f = Σ x ⊗ y ⊗ z`. The main result
is `total_weight_eq`:

  `(w₁ + w₂ + w₃) f + d(s f)` is a sum of linear maps applied to the pentagon defect `d f` and to the two
  hexagon defects of `f`.

So a cochain that satisfies the linearised pentagon and hexagons is, up to its weight, the coboundary of the
symmetric element `-s(f)`. The formula is linear and natural, so it holds modulo any power of a parameter.
No basis is used, and no division.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, Propositions 3.2 and 3.4 (the statement;
--   the homotopy is ours)
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-! ## Leg permutations -/

/-- `x ⊗ y ⊗ z ↦ x ⊗ z ⊗ y`. -/
noncomputable def tau23 : T3 k A →ₐ[k] T3 k A :=
  (Algebra.TensorProduct.assoc k k k A A A).symm.toAlgHom.comp
    ((Algebra.TensorProduct.map (AlgHom.id k A) (Algebra.TensorProduct.comm k A A).toAlgHom).comp
      (Algebra.TensorProduct.assoc k k k A A A).toAlgHom)

@[simp] theorem tau12_tmul (x y z : A) :
    tau12 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (y ⊗ₜ[k] x) ⊗ₜ[k] z := by simp [tau12]

@[simp] theorem tau23_tmul (x y z : A) :
    tau23 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (x ⊗ₜ[k] z) ⊗ₜ[k] y := by simp [tau23]

/-- `f ↦ f³¹²`: the first leg goes to the third place, `x ⊗ y ⊗ z ↦ y ⊗ z ⊗ x`. -/
noncomputable def rot312 : T3 k A →ₐ[k] T3 k A := tau23.comp tau12

/-- `f ↦ f²³¹`: the first leg goes to the second place, `x ⊗ y ⊗ z ↦ z ⊗ x ⊗ y`. -/
noncomputable def rot231 : T3 k A →ₐ[k] T3 k A := tau12.comp tau23

@[simp] theorem rot312_tmul (x y z : A) :
    rot312 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (y ⊗ₜ[k] z) ⊗ₜ[k] x := by simp [rot312]

@[simp] theorem rot231_tmul (x y z : A) :
    rot231 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (z ⊗ₜ[k] x) ⊗ₜ[k] y := by simp [rot231]

/-! ## The data -/

/-- A linear map `e` with primitive values and the coderivation `w = Σ e(a') a''`. -/
structure EulerData (Δ : A →ₐ[k] A ⊗[k] A) where
  e : A →ₗ[k] A
  w : A →ₗ[k] A
  e_one : e 1 = 0
  comul_e : ∀ a, Δ (e a) = e a ⊗ₜ[k] 1 + 1 ⊗ₜ[k] e a
  conv : ∀ a, LinearMap.mul' k A (TensorProduct.map e LinearMap.id (Δ a)) = w a
  comul_w : ∀ a, Δ (w a) = TensorProduct.map w LinearMap.id (Δ a) + TensorProduct.map LinearMap.id w (Δ a)

section Cobar

variable (Δ : A →ₐ[k] A ⊗[k] A)

/-- `(Δ ⊗ id)` on two legs. -/
def cof1 : A ⊗[k] A →ₐ[k] T3 k A := Algebra.TensorProduct.map Δ (AlgHom.id k A)

/-- `(id ⊗ Δ)` on two legs, associated to the left. -/
def cof2 : A ⊗[k] A →ₐ[k] T3 k A :=
  (Algebra.TensorProduct.assoc k k k A A A).symm.toAlgHom.comp
    (Algebra.TensorProduct.map (AlgHom.id k A) Δ)

/-- `x ⊗ 1` as an algebra map. -/
def cof3 : A ⊗[k] A →ₐ[k] T3 k A := Algebra.TensorProduct.includeLeft

/-- The coboundary `1 ⊗ g − (Δ ⊗ id) g + (id ⊗ Δ) g − g ⊗ 1` of a two-cochain. -/
noncomputable def d2 : A ⊗[k] A →ₗ[k] T3 k A :=
  (leg23 : A ⊗[k] A →ₐ[k] T3 k A).toLinearMap - (cof1 Δ).toLinearMap + (cof2 Δ).toLinearMap -
    (cof3 : A ⊗[k] A →ₐ[k] T3 k A).toLinearMap

end Cobar

/-- The linearised first hexagon. -/
noncomputable def hexL1 : T3 k A →ₗ[k] T3 k A :=
  LinearMap.id + (rot312 : T3 k A →ₐ[k] T3 k A).toLinearMap - (tau23 : T3 k A →ₐ[k] T3 k A).toLinearMap

/-- The linearised second hexagon. -/
noncomputable def hexL2 : T3 k A →ₗ[k] T3 k A :=
  LinearMap.id + (rot231 : T3 k A →ₐ[k] T3 k A).toLinearMap - (tau12 : T3 k A →ₐ[k] T3 k A).toLinearMap

namespace EulerData

variable {D : CasimirData k A} (H : EulerData D.Δ)

local notation "ρl" => AlgHom.toLinearMap (rot231 (k := k) (A := A))
local notation "τl" => AlgHom.toLinearMap (tau12 (k := k) (A := A))

/-- `x ⊗ y ↦ e(x) y`. -/
noncomputable def θ : A ⊗[k] A →ₗ[k] A := LinearMap.mul' k A ∘ₗ TensorProduct.map H.e LinearMap.id

@[simp] theorem θ_tmul (x y : A) : H.θ (x ⊗ₜ[k] y) = H.e x * y := by simp [θ]

/-- `x ⊗ y ⊗ z ↦ e(x) y ⊗ z`. -/
noncomputable def contr : T3 k A →ₗ[k] A ⊗[k] A := TensorProduct.map H.θ LinearMap.id

@[simp] theorem contr_tmul (x y z : A) :
    H.contr ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (H.e x * y) ⊗ₜ[k] z := by simp [contr]

/-- **The homotopy** `x ⊗ y ⊗ z ↦ e(x) y ⊗ z + z ⊗ e(x) y`. -/
noncomputable def s : T3 k A →ₗ[k] A ⊗[k] A :=
  H.contr + (TensorProduct.comm k A A).toLinearMap ∘ₗ H.contr

@[simp] theorem s_tmul (x y z : A) :
    H.s ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (H.e x * y) ⊗ₜ[k] z + z ⊗ₜ[k] (H.e x * y) := by simp [s]

/-- `x ⊗ y ⊗ z ⊗ u ↦ e(x) y ⊗ z ⊗ u`. -/
noncomputable def contr4 : T4 k A →ₗ[k] T3 k A := TensorProduct.map H.contr LinearMap.id

@[simp] theorem contr4_tmul (x y z u : A) :
    H.contr4 (((x ⊗ₜ[k] y) ⊗ₜ[k] z) ⊗ₜ[k] u) = ((H.e x * y) ⊗ₜ[k] z) ⊗ₜ[k] u := by simp [contr4]

/-- `w` on the first leg. -/
noncomputable def w1 : T3 k A →ₗ[k] T3 k A :=
  TensorProduct.map (TensorProduct.map H.w LinearMap.id) LinearMap.id

/-- `w` on the second leg. -/
noncomputable def w2 : T3 k A →ₗ[k] T3 k A :=
  TensorProduct.map (TensorProduct.map LinearMap.id H.w) LinearMap.id

/-- `w` on the third leg. -/
noncomputable def w3 : T3 k A →ₗ[k] T3 k A := TensorProduct.map LinearMap.id H.w

@[simp] theorem w1_tmul (x y z : A) :
    H.w1 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (H.w x ⊗ₜ[k] y) ⊗ₜ[k] z := by simp [w1]
@[simp] theorem w2_tmul (x y z : A) :
    H.w2 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (x ⊗ₜ[k] H.w y) ⊗ₜ[k] z := by simp [w2]
@[simp] theorem w3_tmul (x y z : A) :
    H.w3 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = (x ⊗ₜ[k] y) ⊗ₜ[k] H.w z := by simp [w3]

/-- The total weight. -/
noncomputable def wtot : T3 k A →ₗ[k] T3 k A := H.w1 + H.w2 + H.w3

/-- The linearised pentagon `(id ⊗ id ⊗ Δ) f + (Δ ⊗ id ⊗ id) f − 1 ⊗ f − (id ⊗ Δ ⊗ id) f − f ⊗ 1`,
contracted by `contr4`. -/
noncomputable def pent : T3 k A →ₗ[k] T3 k A :=
  H.contr4 ∘ₗ AlgHom.toLinearMap D.face3 + H.contr4 ∘ₗ AlgHom.toLinearMap D.face1 -
    H.contr4 ∘ₗ AlgHom.toLinearMap D.face0 - H.contr4 ∘ₗ AlgHom.toLinearMap D.face2 -
    H.contr4 ∘ₗ AlgHom.toLinearMap D.face4

/-- The part of the contracted pentagon that is not `w₁`. -/
noncomputable def rest : T3 k A →ₗ[k] T3 k A := H.w1 - H.pent

theorem ext3 {M : Type*} [AddCommMonoid M] [Module k M] {f g : T3 k A →ₗ[k] M}
    (h : ∀ x y z : A, f ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = g ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) (t : T3 k A) : f t = g t :=
  LinearMap.congr_fun (TensorProduct.ext_threefold h) t

/-- `H f = Σ e(x) y' ⊗ y'' ⊗ z − Σ e(x) y ⊗ z' ⊗ z'' + Σ e(x) y ⊗ z ⊗ 1`. -/
theorem rest_tmul (x y z : A) : H.rest ((x ⊗ₜ[k] y) ⊗ₜ[k] z) =
    ((H.e x ⊗ₜ[k] 1) * D.Δ y) ⊗ₜ[k] z - cof2 D.Δ ((H.e x * y) ⊗ₜ[k] z) +
      ((H.e x * y) ⊗ₜ[k] z) ⊗ₜ[k] 1 := by
  have h0 : H.contr4 (D.face0 ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) = 0 := by
    simp [CasimirData.face0, omit1, leg23, Algebra.TensorProduct.includeRight_apply, H.e_one]
  have h1 : H.contr4 (D.face1 ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) = H.w1 ((x ⊗ₜ[k] y) ⊗ₜ[k] z) := by
    rw [w1_tmul, ← H.conv]
    simp only [CasimirData.face1, Algebra.TensorProduct.map_tmul, AlgHom.id_apply]
    induction D.Δ x using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.add_tmul, map_add, hu, hv]
  have h2 : H.contr4 (D.face2 ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) = ((H.e x ⊗ₜ[k] 1) * D.Δ y) ⊗ₜ[k] z := by
    simp only [CasimirData.face2, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply,
      AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    induction D.Δ y using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, mul_add, hu, hv]
  have h3 : H.contr4 (D.face3 ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) = cof2 D.Δ ((H.e x * y) ⊗ₜ[k] z) := by
    simp only [CasimirData.face3, cof2, Algebra.TensorProduct.map_tmul, AlgHom.id_apply,
      AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    induction D.Δ z using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
  have h4 : H.contr4 (D.face4 ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) = ((H.e x * y) ⊗ₜ[k] z) ⊗ₜ[k] 1 := by
    simp [CasimirData.face4, omit4]
  simp only [rest, pent, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.add_apply,
    AlgHom.toLinearMap_apply, h0, h1, h2, h3, h4]
  abel

/-- The part of the key identity with `Δ y`. -/
theorem perm_middle (a z : A) (T : A ⊗[k] A) :
    ((a ⊗ₜ[k] 1) * T) ⊗ₜ[k] z - rot231 (tau12 (((a ⊗ₜ[k] 1) * T) ⊗ₜ[k] z)) +
        tau12 (((a ⊗ₜ[k] 1) * T) ⊗ₜ[k] z) - rot231 (((a ⊗ₜ[k] 1) * T) ⊗ₜ[k] z) =
      ((a ⊗ₜ[k] 1) * T) ⊗ₜ[k] z + ((1 ⊗ₜ[k] a) * Algebra.TensorProduct.comm k A A T) ⊗ₜ[k] z -
        (Algebra.TensorProduct.assoc k k k A A A).symm (z ⊗ₜ[k] ((a ⊗ₜ[k] 1) * T)) -
        (Algebra.TensorProduct.assoc k k k A A A).symm
          (z ⊗ₜ[k] ((1 ⊗ₜ[k] a) * Algebra.TensorProduct.comm k A A T)) := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | tmul u v =>
    simp only [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.comm_tmul, one_mul,
      tau12_tmul, rot231_tmul, Algebra.TensorProduct.assoc_symm_tmul]
    abel
  | add u v hu hv =>
    have h := congrArg₂ (· + ·) hu hv
    simp only [mul_add, TensorProduct.add_tmul, TensorProduct.tmul_add, map_add] at h ⊢
    rw [← sub_eq_zero] at h ⊢
    rw [← h]
    abel

/-- The part of the key identity with `Δ z`. -/
theorem perm_right (p : A) (V : A ⊗[k] A) :
    -(Algebra.TensorProduct.assoc k k k A A A).symm (p ⊗ₜ[k] V) +
        rot231 (tau12 ((Algebra.TensorProduct.assoc k k k A A A).symm (p ⊗ₜ[k] V))) -
        tau12 ((Algebra.TensorProduct.assoc k k k A A A).symm (p ⊗ₜ[k] V)) +
        rot231 ((Algebra.TensorProduct.assoc k k k A A A).symm
          (p ⊗ₜ[k] Algebra.TensorProduct.comm k A A V)) =
      -(Algebra.TensorProduct.assoc k k k A A A).symm (p ⊗ₜ[k] V) +
        Algebra.TensorProduct.comm k A A V ⊗ₜ[k] p := by
  induction V using TensorProduct.induction_on with
  | zero => simp
  | tmul u v =>
    simp only [Algebra.TensorProduct.comm_tmul, tau12_tmul, rot231_tmul,
      Algebra.TensorProduct.assoc_symm_tmul]
    abel
  | add u v hu hv =>
    have h := congrArg₂ (· + ·) hu hv
    simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add] at h ⊢
    rw [← sub_eq_zero] at h ⊢
    rw [← h]
    abel

set_option maxHeartbeats 2000000 in
/-- **The key identity**: four permuted copies of `rest` add up to the coboundary of `−s(f)`. -/
theorem rest_perm (f : T3 k A) : H.rest f - rot231 (tau12 (H.rest f)) + tau12 (H.rest f) -
    rot231 (H.rest f) = -d2 D.Δ (H.s f) := by
  refine ext3 (f := H.rest - (ρl ∘ₗ τl) ∘ₗ H.rest +
    τl ∘ₗ H.rest - ρl ∘ₗ H.rest)
    (g := -(d2 D.Δ ∘ₗ H.s)) (fun x y z => ?_) f
  have hy := perm_middle (H.e x) z (D.Δ y)
  have hz := perm_right (H.e x * y) (D.Δ z)
  rw [D.cocomm] at hy hz
  simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.neg_apply, LinearMap.comp_apply,
    AlgHom.toLinearMap_apply, rest_tmul, s_tmul, d2, cof1, cof2, cof3, map_add, map_sub,
    Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe,
    AlgHom.coe_coe, map_mul, H.comul_e, add_mul, TensorProduct.add_tmul, TensorProduct.tmul_add,
    tau12_tmul, rot231_tmul, Algebra.TensorProduct.includeLeft_apply, leg23,
    Algebra.TensorProduct.includeRight_apply] at hy hz ⊢
  rw [← sub_eq_zero] at hy hz ⊢
  rw [← add_zero (0 : T3 k A)]
  nth_rw 1 [← hy]
  rw [← hz]
  simp only [Algebra.TensorProduct.tmul_mul_tmul, one_mul, AlgEquiv.coe_algHom]
  abel

/-- Symmetric form of `tau12 ∘ rot231`: reversing the three legs. -/
theorem w3_eq (f : T3 k A) : H.w3 f = rot231 (tau12 (H.w1 (rot231 (tau12 f)))) :=
  ext3 (f := H.w3) (g := (ρl ∘ₗ τl) ∘ₗ H.w1 ∘ₗ
    (ρl ∘ₗ τl)) (fun x y z => by simp) f

theorem w2_tau12 (f : T3 k A) : H.w2 (tau12 f) = tau12 (H.w1 f) :=
  ext3 (f := H.w2 ∘ₗ τl) (g := τl ∘ₗ H.w1) (fun x y z => by simp) f

theorem w2_rot231 (f : T3 k A) : H.w2 (rot231 f) = rot231 (H.w1 f) :=
  ext3 (f := H.w2 ∘ₗ ρl) (g := ρl ∘ₗ H.w1) (fun x y z => by simp) f

theorem reverse_eq (f : T3 k A) : f + rot231 (tau12 f) = tau12 (hexL1 f) + hexL2 f :=
  ext3 (f := LinearMap.id + ρl ∘ₗ τl)
    (g := τl ∘ₗ hexL1 + hexL2) (fun x y z => by simp [hexL1, hexL2]; abel) f

/-- The error term of `total_weight_eq`, applied to the pentagon defect. -/
noncomputable def errP : T3 k A →ₗ[k] T3 k A :=
  LinearMap.id - ρl ∘ₗ τl + τl -
    ρl

/-- **The homotopy formula.** `(w₁ + w₂ + w₃) f + d(s f)` is a linear expression in the pentagon defect and the
two hexagon defects of `f`. -/
theorem total_weight_eq (f : T3 k A) : H.wtot f + d2 D.Δ (H.s f) =
    errP (H.pent f) + H.w2 (hexL2 f) + rot231 (tau12 (H.w1 (tau12 (hexL1 f) + hexL2 f))) := by
  have h1 : H.w1 f = H.rest f + H.pent f := by simp [rest]
  have h3 : H.w3 f = rot231 (tau12 (H.w1 (tau12 (hexL1 f) + hexL2 f))) - rot231 (tau12 (H.w1 f)) := by
    rw [← reverse_eq, map_add, map_add, map_add, w3_eq]; abel
  have h2 : H.w2 f = H.w2 (hexL2 f) + tau12 (H.w1 f) - rot231 (H.w1 f) := by
    rw [← w2_tau12, ← w2_rot231, ← map_add, ← map_sub]
    congr 1
    simp only [hexL2, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
      AlgHom.toLinearMap_apply]
    abel
  have hp := H.rest_perm f
  rw [wtot, LinearMap.add_apply, LinearMap.add_apply, h2, h3, ← sub_eq_zero]
  rw [← sub_eq_zero] at hp
  rw [← hp, h1]
  simp only [errP, LinearMap.comp_apply, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
    AlgHom.toLinearMap_apply, map_add]
  abel

end EulerData

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
