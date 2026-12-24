import CompactQuantumMetrics.OqSU2Coassoc
import MathlibExt.QuantumKoszul.Enveloping
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.HopfAlgebra.Basic

/-!
# `O_q(SU(2))` is a Hopf algebra with bijective antipode

Over any commutative ring `R` and any unit `q`:

* `generators_induction`: a property that holds for the scalars and the four generators and is closed under sums
  and products holds for every element.
* `instHopf`: the matrix coproduct, the counit `ε = χ₁` and the antipode
  `S (α, β, γ, δ) = (δ, -q⁻¹ β, -q γ, α)`.
* `coAntipode`: the inverse `T (α, β, γ, δ) = (δ, -q β, -q⁻¹ γ, α)` of `S`, which satisfies
  `∑ T (a₂) a₁ = ε (a) = ∑ a₂ T (a₁)` (`isCoAntipode`).
* `antipode_nu`: `∑ S (a₂) ν (a₁) = χ (a)` for the Nakayama automorphism `ν (α, β, γ, δ) = (q² α, β, γ, q⁻² δ)` and
  the character `χ (α) = q²`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

noncomputable section

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "A" => OqSU2 R q

/-- Induction on the four generators. -/
theorem generators_induction {P : A → Prop} (hs : ∀ r : R, P (algebraMap R A r)) (hα : P (α q)) (hβ : P (β q))
    (hγ : P (γ q)) (hδ : P (δ q)) (ha : ∀ x y, P x → P y → P (x + y)) (hm : ∀ x y, P x → P y → P (x * y)) (x : A) :
    P x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (OqSU2Rel q) x
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact hs r
  | grade1 i =>
    fin_cases i
    · exact hα
    · exact hβ
    · exact hγ
    · exact hδ
  | mul x y hx hy => rw [map_mul]; exact hm _ _ hx hy
  | add x y hx hy => rw [map_add]; exact ha _ _ hx hy

section Convolution

variable {q}
variable {B : Type*} [Ring B] [Algebra R B]

/-- If `∑ f (t₂) g (t₁)` is a scalar for the images of two elements, it is for the image of the product. -/
theorem conv_closed (f g : B →ₗ[R] B) (hf : ∀ x y, f (x * y) = f y * f x) (hg : ∀ x y, g (x * y) = g x * g y)
    (s t : B ⊗[R] B) (r : R) (hs : LinearMap.mul' R B (TensorProduct.map f g s) = algebraMap R B r) :
    LinearMap.mul' R B (TensorProduct.map f g (s * t)) = r • LinearMap.mul' R B (TensorProduct.map f g t) := by
  have key : ∀ (s : B ⊗[R] B) (u v : B), LinearMap.mul' R B (TensorProduct.map f g (s * (u ⊗ₜ v))) =
      f u * LinearMap.mul' R B (TensorProduct.map f g s) * g v := by
    intro s u v
    induction s with
    | zero => simp only [zero_mul, map_zero, mul_zero]
    | tmul x y =>
      rw [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
        LinearMap.mul'_apply, hf, hg]
      simp only [mul_assoc]
    | add s t hs ht => rw [add_mul, map_add, map_add, hs, ht, map_add, map_add, mul_add, add_mul]
  induction t with
  | zero => simp only [mul_zero, map_zero, smul_zero]
  | tmul u v =>
    rw [key, hs, TensorProduct.map_tmul, LinearMap.mul'_apply, ← Algebra.commutes, mul_assoc, ← Algebra.smul_def]
  | add t t' h h' => rw [mul_add, map_add, map_add, h, h', map_add, map_add, smul_add]

/-- The same for `∑ g (t₁) f (t₂)`. -/
theorem conv_closed' (f g : B →ₗ[R] B) (hf : ∀ x y, f (x * y) = f y * f x) (hg : ∀ x y, g (x * y) = g x * g y)
    (s t : B ⊗[R] B) (r : R) (ht : LinearMap.mul' R B (TensorProduct.map g f t) = algebraMap R B r) :
    LinearMap.mul' R B (TensorProduct.map g f (s * t)) = r • LinearMap.mul' R B (TensorProduct.map g f s) := by
  have key : ∀ (t : B ⊗[R] B) (u v : B), LinearMap.mul' R B (TensorProduct.map g f ((u ⊗ₜ v) * t)) =
      g u * LinearMap.mul' R B (TensorProduct.map g f t) * f v := by
    intro t u v
    induction t with
    | zero => simp only [zero_mul, map_zero, mul_zero]
    | tmul x y =>
      rw [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
        LinearMap.mul'_apply, hf, hg]
      simp only [mul_assoc]
    | add s t hs ht => rw [mul_add, map_add, map_add, hs, ht, map_add, map_add, mul_add, add_mul]
  induction s with
  | zero => simp only [zero_mul, map_zero, smul_zero]
  | tmul u v =>
    rw [key, ht, TensorProduct.map_tmul, LinearMap.mul'_apply, ← Algebra.commutes, mul_assoc, ← Algebra.smul_def]
  | add t t' h h' => rw [add_mul, map_add, map_add, h, h', map_add, map_add, smul_add]

end Convolution

section Check

variable {q}

/-- `∑ f (a₁) g (a₂) = χ (a)` holds for every `a` if it holds for the four generators. -/
theorem conv_eq_character {D : A →ₐ[R] A ⊗[R] A} {χ : A →ₐ[R] R} {f g : A →ₗ[R] A} (hf1 : f 1 = 1) (hg1 : g 1 = 1)
    (h : (∀ x y, f (x * y) = f y * f x) ∧ (∀ x y, g (x * y) = g x * g y) ∨
      (∀ x y, f (x * y) = f x * f y) ∧ (∀ x y, g (x * y) = g y * g x))
    (hα : LinearMap.mul' R A (TensorProduct.map f g (D (α q))) = algebraMap R A (χ (α q)))
    (hβ : LinearMap.mul' R A (TensorProduct.map f g (D (β q))) = algebraMap R A (χ (β q)))
    (hγ : LinearMap.mul' R A (TensorProduct.map f g (D (γ q))) = algebraMap R A (χ (γ q)))
    (hδ : LinearMap.mul' R A (TensorProduct.map f g (D (δ q))) = algebraMap R A (χ (δ q))) (x : A) :
    LinearMap.mul' R A (TensorProduct.map f g (D x)) = algebraMap R A (χ x) := by
  refine generators_induction q (P := fun x => LinearMap.mul' R A (TensorProduct.map f g (D x)) =
    algebraMap R A (χ x)) (fun r => ?_) hα hβ hγ hδ (fun x y hx hy => ?_) (fun x y hx hy => ?_) x <;> beta_reduce at *
  · rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, map_smul, map_smul,
      Algebra.TensorProduct.one_def, TensorProduct.map_tmul, LinearMap.mul'_apply, hf1, hg1, mul_one,
      Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_self, RingHom.id_apply]
  · rw [map_add, map_add, map_add, hx, hy, map_add, map_add]
  · rcases h with ⟨hf, hg⟩ | ⟨hf, hg⟩
    · rw [map_mul, conv_closed f g hf hg _ _ _ hx, hy, map_mul, map_mul, Algebra.smul_def]
    · rw [map_mul, conv_closed' g f hg hf _ _ _ hy, hx, map_mul, map_mul, Algebra.smul_def, Algebra.commutes]

end Check

section Identities

variable {q} {B : Type*} [Ring B] [Algebra R B] {a b g d : B}

theorem quad_da (h : IsOqSU2Quadruple (R := R) q a b g d) : d * a = 1 + ((q⁻¹ : Rˣ) : R) • (b * g) := by
  rw [← h.det_right]; abel

theorem quad_ad (h : IsOqSU2Quadruple (R := R) q a b g d) : a * d = 1 + (q : R) • (b * g) := by
  rw [← h.det_left]; abel

/-- The quadruple `(d, u⁻¹ b, u g, a)` in the opposite algebra. -/
theorem quad_op (h : IsOqSU2Quadruple (R := R) q a b g d) (u : Rˣ) :
    IsOqSU2Quadruple (R := R) q (op d) (op (((u⁻¹ : Rˣ) : R) • b)) (op ((u : R) • g)) (op a) where
  ab := by rw [← op_mul, ← op_mul, ← op_smul, smul_mul_assoc, mul_smul_comm, h.bd, smul_comm]
  ag := by rw [← op_mul, ← op_mul, ← op_smul, smul_mul_assoc, mul_smul_comm, h.gd, smul_comm]
  bd := by rw [← op_mul, ← op_mul, ← op_smul, smul_mul_assoc, mul_smul_comm, h.ab, smul_comm]
  gd := by rw [← op_mul, ← op_mul, ← op_smul, smul_mul_assoc, mul_smul_comm, h.ag, smul_comm]
  bg := by rw [← op_mul, ← op_mul, smul_mul_smul_comm, smul_mul_smul_comm, h.bg, mul_comm]
  det_left := by
    rw [← op_mul, ← op_mul, ← op_smul, ← op_sub, ← op_one, smul_mul_smul_comm, Units.mul_inv, one_smul, ← h.bg,
      h.det_left]
  det_right := by
    rw [← op_mul, ← op_mul, ← op_smul, ← op_sub, ← op_one, smul_mul_smul_comm, Units.mul_inv, one_smul, ← h.bg,
      h.det_right]

end Identities

/-- The homomorphism `(α, β, γ, δ) ↦ (δ, u⁻¹ β, u γ, α)` to the opposite algebra. -/
def antiHom (u : Rˣ) : A →ₐ[R] Aᵐᵒᵖ :=
  liftQuadruple q _ _ _ _ (quad_op ⟨rel_ab q, rel_ag q, rel_bd q, rel_gd q, rel_bg q, rel_det_left q, rel_det_right q⟩ u)

/-- The underlying linear map `A → A`. -/
def antiLin (u : Rˣ) : A →ₗ[R] A := (opLinearEquiv R (M := A)).symm.toLinearMap ∘ₗ (antiHom q u).toLinearMap

section AntiLin

variable (u : Rˣ)

theorem antiLin_alpha : antiLin q u (α q) = δ q := congrArg unop (liftQuadruple_alpha ..)
theorem antiLin_beta : antiLin q u (β q) = ((u⁻¹ : Rˣ) : R) • β q := congrArg unop (liftQuadruple_beta ..)
theorem antiLin_gamma : antiLin q u (γ q) = (u : R) • γ q := congrArg unop (liftQuadruple_gamma ..)
theorem antiLin_delta : antiLin q u (δ q) = α q := congrArg unop (liftQuadruple_delta ..)
theorem antiLin_one : antiLin q u 1 = 1 := congrArg unop (map_one (antiHom q u))
theorem antiLin_mul (x y : A) : antiLin q u (x * y) = antiLin q u y * antiLin q u x :=
  congrArg unop (map_mul (antiHom q u) x y)

/-- Two such maps with inverse parameters are inverse to each other. -/
theorem antiLin_antiLin (v : Rˣ) (huv : u * v = 1) (x : A) : antiLin q u (antiLin q v x) = x := by
  have hu : (u : R) * v = 1 := by rw [← Units.val_mul, huv, Units.val_one]
  have hv : ((u⁻¹ : Rˣ) : R) * ((v⁻¹ : Rˣ) : R) = 1 := by rw [← Units.val_mul, ← mul_inv, huv, inv_one, Units.val_one]
  refine generators_induction q (P := fun x => antiLin q u (antiLin q v x) = x) (fun r => ?_) ?_ ?_ ?_ ?_
    (fun x y hx hy => ?_) (fun x y hx hy => ?_) x <;> beta_reduce at *
  · rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, antiLin_one, antiLin_one]
  · rw [antiLin_alpha, antiLin_delta]
  · rw [antiLin_beta, map_smul, antiLin_beta, smul_smul, mul_comm, hv, one_smul]
  · rw [antiLin_gamma, map_smul, antiLin_gamma, smul_smul, mul_comm, hu, one_smul]
  · rw [antiLin_delta, antiLin_alpha]
  · rw [map_add, map_add, hx, hy]
  · rw [antiLin_mul, antiLin_mul, hx, hy]

end AntiLin

theorem quadruple : IsOqSU2Quadruple (R := R) q (α q) (β q) (γ q) (δ q) :=
  ⟨rel_ab q, rel_ag q, rel_bd q, rel_gd q, rel_bg q, rel_det_left q, rel_det_right q⟩

/-! ### The Hopf structure -/

theorem counit_alpha : counit (R := R) q (α q) = 1 := (liftQuadruple_alpha ..).trans Units.val_one
theorem counit_beta : counit (R := R) q (β q) = 0 := liftQuadruple_beta ..
theorem counit_gamma : counit (R := R) q (γ q) = 0 := liftQuadruple_gamma ..
theorem counit_delta : counit (R := R) q (δ q) = 1 :=
  (liftQuadruple_delta ..).trans (by rw [inv_one, Units.val_one])

theorem counit_rTensor : (Algebra.TensorProduct.map (counit q) (.id R A)).comp (coprod q) =
    (Algebra.TensorProduct.lid R A).symm := by
  refine algHom_ext (q := q) ?_ ?_ ?_ ?_ <;>
    simp [counit_alpha, counit_beta, counit_gamma, counit_delta]

theorem counit_lTensor : (Algebra.TensorProduct.map (.id R A) (counit q)).comp (coprod q) =
    ((Algebra.TensorProduct.rid R R A).symm : A →ₐ[R] A ⊗[R] R) := by
  refine algHom_ext (B := A ⊗[R] R) (q := q) ?_ ?_ ?_ ?_ <;>
    simp [counit_alpha, counit_beta, counit_gamma, counit_delta]

/-- The bialgebra structure on `O_q(SU(2))`. -/
instance instBialgebra : Bialgebra R A :=
  Bialgebra.ofAlgHom (coprod q) (counit q) (coprod_coassoc q) (counit_rTensor q) (counit_lTensor q)

theorem comul_def (x : A) : Coalgebra.comul (R := R) x = coprod q x := rfl
theorem counit_def (x : A) : Coalgebra.counit (R := R) x = counit q x := rfl

theorem cancel₁ (r : R) (x : A) : r • x + (-r) • x = 0 := by rw [← add_smul, add_neg_cancel, zero_smul]
theorem cancel₂ (r : R) (x : A) : (-r) • x + r • x = 0 := by rw [← add_smul, neg_add_cancel, zero_smul]
theorem cancel₃ (r : R) (x y : A) : y + r • x + (-r) • x = y := by rw [add_assoc, cancel₁, add_zero]
theorem cancel₄ (r : R) (x y : A) : (-r) • x + (y + r • x) = y := by rw [add_left_comm, cancel₂, add_zero]

theorem val_neg_inv : (((-q : Rˣ)⁻¹ : Rˣ) : R) = -((q⁻¹ : Rˣ) : R) := by rw [inv_neg, Units.val_neg]

/-- The antipode `(α, β, γ, δ) ↦ (δ, -q⁻¹ β, -q γ, α)`. -/
def antipodeLin : A →ₗ[R] A := antiLin q (-q)

/-- The inverse `(α, β, γ, δ) ↦ (δ, -q β, -q⁻¹ γ, α)` of the antipode. -/
def coAntipode : A →ₗ[R] A := antiLin q (-q)⁻¹

theorem antipodeLin_beta : antipodeLin q (β q) = (-((q⁻¹ : Rˣ) : R)) • β q := by
  rw [antipodeLin, antiLin_beta, val_neg_inv]

theorem antipodeLin_gamma : antipodeLin q (γ q) = (-(q : R)) • γ q := by
  rw [antipodeLin, antiLin_gamma, Units.val_neg]

theorem antipodeLin_alpha : antipodeLin (R := R) q (α q) = δ q := antiLin_alpha ..
theorem antipodeLin_delta : antipodeLin (R := R) q (δ q) = α q := antiLin_delta ..
theorem coAntipode_alpha : coAntipode (R := R) q (α q) = δ q := antiLin_alpha ..
theorem coAntipode_delta : coAntipode (R := R) q (δ q) = α q := antiLin_delta ..

theorem coAntipode_beta : coAntipode q (β q) = (-(q : R)) • β q := by
  rw [coAntipode, antiLin_beta, inv_inv, Units.val_neg]

theorem coAntipode_gamma : coAntipode q (γ q) = (-((q⁻¹ : Rˣ) : R)) • γ q := by
  rw [coAntipode, antiLin_gamma, val_neg_inv]

section Laws

theorem id_mul (x y : A) : (LinearMap.id : A →ₗ[R] A) (x * y) = LinearMap.id (R := R) x * LinearMap.id (R := R) y := rfl

theorem antipode_law_left (x : A) : LinearMap.mul' R A (TensorProduct.map (antipodeLin q) LinearMap.id (coprod q x)) =
    algebraMap R A (counit q x) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  refine conv_eq_character (f := antipodeLin q) (antiLin_one q _) rfl (Or.inl ⟨antiLin_mul q _, id_mul q⟩) ?_ ?_ ?_ ?_ x
  · rw [coprod_alpha, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_beta, antipodeLin_alpha, counit_alpha, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_da (quadruple q), smul_mul_assoc, cancel₃]
  · rw [coprod_beta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_beta, antipodeLin_alpha, counit_beta, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, smul_mul_assoc, rel_bd, smul_smul, neg_mul, hq, neg_smul, one_smul, add_neg_cancel]
  · rw [coprod_gamma, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_gamma, antipodeLin_delta, counit_gamma, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, smul_mul_assoc, rel_ag, cancel₂]
  · rw [coprod_delta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_gamma, antipodeLin_delta, counit_delta, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_ad (quadruple q), smul_mul_assoc, ← rel_bg, cancel₄]

theorem antipode_law_right (x : A) : LinearMap.mul' R A (TensorProduct.map LinearMap.id (antipodeLin q) (coprod q x)) =
    algebraMap R A (counit q x) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  refine conv_eq_character (g := antipodeLin q) rfl (antiLin_one q _) (Or.inr ⟨id_mul q, antiLin_mul q _⟩) ?_ ?_ ?_ ?_ x
  · rw [coprod_alpha, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_gamma, antipodeLin_alpha, counit_alpha, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_ad (quadruple q), mul_smul_comm, cancel₃]
  · rw [coprod_beta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_beta, antipodeLin_delta, counit_beta, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, mul_smul_comm, rel_ab, smul_smul, neg_mul, hq, neg_smul, one_smul, neg_add_cancel]
  · rw [coprod_gamma, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_gamma, antipodeLin_alpha, counit_gamma, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, mul_smul_comm, rel_gd, cancel₁]
  · rw [coprod_delta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_beta, antipodeLin_delta, counit_delta, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_da (quadruple q), mul_smul_comm, ← rel_bg, cancel₄]

end Laws

/-- **`O_q(SU(2))` is a Hopf algebra**, over any commutative ring and for any unit `q`. -/
instance instHopf : HopfAlgebra R A :=
  { instBialgebra q with
    antipode := antipodeLin q
    mul_antipode_rTensor_comul := LinearMap.ext (antipode_law_left q)
    mul_antipode_lTensor_comul := LinearMap.ext (antipode_law_right q) }

theorem antipode_def (x : A) : HopfAlgebra.antipode R x = antipodeLin q x := rfl

/-- The opposite coproduct. -/
def coprodOp : A →ₐ[R] A ⊗[R] A := (Algebra.TensorProduct.comm R A A).toAlgHom.comp (coprod q)

theorem coprodOp_alpha : coprodOp q (α q) = α (R := R) q ⊗ₜ[R] α q + γ q ⊗ₜ β q := by
  change Algebra.TensorProduct.comm R A A (coprod q (α q)) = _
  rw [coprod_alpha, map_add]; rfl
theorem coprodOp_beta : coprodOp q (β q) = β (R := R) q ⊗ₜ[R] α q + δ q ⊗ₜ β q := by
  change Algebra.TensorProduct.comm R A A (coprod q (β q)) = _
  rw [coprod_beta, map_add]; rfl
theorem coprodOp_gamma : coprodOp q (γ q) = α (R := R) q ⊗ₜ[R] γ q + γ q ⊗ₜ δ q := by
  change Algebra.TensorProduct.comm R A A (coprod q (γ q)) = _
  rw [coprod_gamma, map_add]; rfl
theorem coprodOp_delta : coprodOp q (δ q) = β (R := R) q ⊗ₜ[R] γ q + δ q ⊗ₜ δ q := by
  change Algebra.TensorProduct.comm R A A (coprod q (δ q)) = _
  rw [coprod_delta, map_add]; rfl

theorem coAntipode_law_left (x : A) : LinearMap.mul' R A (TensorProduct.map (coAntipode q) LinearMap.id
    (coprodOp q x)) = algebraMap R A (counit q x) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  refine conv_eq_character (f := coAntipode q) (antiLin_one q _) rfl (Or.inl ⟨antiLin_mul q _, id_mul q⟩) ?_ ?_ ?_ ?_ x
  · rw [coprodOp_alpha, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_gamma, coAntipode_alpha, counit_alpha, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_da (quadruple q), smul_mul_assoc, ← rel_bg, cancel₃]
  · rw [coprodOp_beta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_beta, coAntipode_delta, counit_beta, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, smul_mul_assoc, rel_ab, cancel₂]
  · rw [coprodOp_gamma, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_gamma, coAntipode_alpha, counit_gamma, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, smul_mul_assoc, rel_gd, smul_smul, neg_mul, hq, neg_smul, one_smul, add_neg_cancel]
  · rw [coprodOp_delta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_beta, coAntipode_delta, counit_delta, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_ad (quadruple q), smul_mul_assoc, cancel₄]

theorem coAntipode_law_right (x : A) : LinearMap.mul' R A (TensorProduct.map LinearMap.id (coAntipode q)
    (coprodOp q x)) = algebraMap R A (counit q x) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  refine conv_eq_character (g := coAntipode q) rfl (antiLin_one q _) (Or.inr ⟨id_mul q, antiLin_mul q _⟩) ?_ ?_ ?_ ?_ x
  · rw [coprodOp_alpha, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_beta, coAntipode_alpha, counit_alpha, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_ad (quadruple q), mul_smul_comm, ← rel_bg, cancel₃]
  · rw [coprodOp_beta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_beta, coAntipode_alpha, counit_beta, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, mul_smul_comm, rel_bd, cancel₁]
  · rw [coprodOp_gamma, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_gamma, coAntipode_delta, counit_gamma, map_zero, LinearMap.id_apply,
      LinearMap.id_apply, mul_smul_comm, rel_ag, smul_smul, neg_mul, hq, neg_smul, one_smul, neg_add_cancel]
  · rw [coprodOp_delta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, coAntipode_gamma, coAntipode_delta, counit_delta, map_one, LinearMap.id_apply,
      LinearMap.id_apply, quad_da (quadruple q), mul_smul_comm, cancel₄]

/-- **The antipode is bijective**, and its inverse is the antipode of the opposite coproduct. -/
theorem isCoAntipode : MathlibExt.QuantumKoszul.IsCoAntipode (R := R) (coAntipode q) where
  left_inv := antiLin_antiLin q _ _ (inv_mul_cancel _)
  right_inv := antiLin_antiLin q _ _ (mul_inv_cancel _)
  mul₁ x := coAntipode_law_right q x
  mul₂ x := coAntipode_law_left q x

/-- **The Nakayama automorphism twists the antipode law by the character `χ (α) = q²`**:
`∑ S (a₂) ν (a₁) = χ (a)`. -/
theorem antipode_nu (x : A) : LinearMap.mul' R A (TensorProduct.map (antipodeLin q) (nuAlgEquiv q).toLinearMap
    (coprodOp q x)) = algebraMap R A (diagCharAlgHom q (q * q) x) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  have hα : diagCharAlgHom (R := R) q (q * q) (α q) = (q : R) * q := (liftQuadruple_alpha ..).trans (Units.val_mul _ _)
  have hβ : diagCharAlgHom (R := R) q (q * q) (β q) = 0 := liftQuadruple_beta ..
  have hγ : diagCharAlgHom (R := R) q (q * q) (γ q) = 0 := liftQuadruple_gamma ..
  have hδ : diagCharAlgHom (R := R) q (q * q) (δ q) = ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) :=
    (liftQuadruple_delta ..).trans (by rw [mul_inv, Units.val_mul])
  refine conv_eq_character (f := antipodeLin q) (antiLin_one q _) (map_one (nuAlgEquiv q)) (Or.inl ⟨antiLin_mul q _, map_mul (nuAlgEquiv q)⟩)
    ?_ ?_ ?_ ?_ x
  · rw [coprodOp_alpha, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_gamma, antipodeLin_alpha, hα, AlgEquiv.toLinearMap_apply,
      AlgEquiv.toLinearMap_apply, nuAlgEquiv_alpha, nuAlgEquiv_beta, mul_smul_comm, quad_da (quadruple q),
      smul_mul_assoc, ← rel_bg, smul_add, smul_smul, pow_two, mul_assoc, Units.mul_inv, mul_one, cancel₃, Algebra.algebraMap_eq_smul_one]
  · rw [coprodOp_beta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_beta, antipodeLin_delta, hβ, AlgEquiv.toLinearMap_apply,
      AlgEquiv.toLinearMap_apply, nuAlgEquiv_alpha, nuAlgEquiv_beta, mul_smul_comm, smul_mul_assoc, rel_ab,
      smul_smul, pow_two, mul_neg, mul_assoc, Units.mul_inv, mul_one, cancel₂, map_zero]
  · rw [coprodOp_gamma, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_gamma, antipodeLin_alpha, hγ, AlgEquiv.toLinearMap_apply,
      AlgEquiv.toLinearMap_apply, nuAlgEquiv_gamma, nuAlgEquiv_delta, mul_smul_comm, smul_mul_assoc, rel_gd,
      smul_smul, smul_smul, pow_two]
    have : ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * -(q : R) * q = -1 := by
      linear_combination (-((q⁻¹ : Rˣ) : R) * q - 1) * hq
    rw [this, neg_smul, one_smul, add_neg_cancel, map_zero]
  · rw [coprodOp_delta, map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply,
      LinearMap.mul'_apply, antipodeLin_beta, antipodeLin_delta, hδ, AlgEquiv.toLinearMap_apply,
      AlgEquiv.toLinearMap_apply, nuAlgEquiv_gamma, nuAlgEquiv_delta, mul_smul_comm, quad_ad (quadruple q),
      smul_mul_assoc, smul_add, smul_smul, pow_two, mul_assoc, hq, mul_one, cancel₄,
      Algebra.algebraMap_eq_smul_one]

end QOU.AlgebraicSubstrate.OqSU2
