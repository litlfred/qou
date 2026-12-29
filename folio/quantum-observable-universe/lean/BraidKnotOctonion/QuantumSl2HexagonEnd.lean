import BraidKnotOctonion.QuantumSl2RMatrixEnd
import BraidKnotOctonion.QuantumSl2YangBaxterRing
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Hexagon, Yang–Baxter and the braid relation for `Ř`, as endomorphisms, over a commutative ring

Basis-free form of `QuantumSl2Hexagon` (matrix-to-end strangler, Layer C).  On
`V³ = (V ⊗ V) ⊗ V`, `V = V_{m+1}`, an endomorphism `f` of `V ⊗ V` acts on two of the three
factors through the algebra maps

    leg₁₂ f = f ⊗ 1,   leg₂₃ f = α⁻¹ (1 ⊗ f) α,   leg₁₃ f = τ₂₃ (f ⊗ 1) τ₂₃

(`α` the associator, `τ₂₃` the exchange of the last two factors), and the three-fold tensor
`(a ⊗ b) ⊗ c` of endomorphisms of `V` acts through `emb3`.  Over a commutative ring `R`, with `s`
a unit with inverse `si`, `s² − si²` a unit and `[2m]!` a unit:

* `hexagon_13_23`: `R₁₃ R₂₃ = Θ₁₃ Θ₂₃ Σ_{n ≤ 2m} c_n (Δ(E) ⊗ F)ⁿ`, i.e. `(Δ ⊗ 1) R = R₁₃ R₂₃`;
* `hexagon_23_13`: `R₂₃ R₁₃ = Θ₁₃ Θ₂₃ Σ_{n ≤ 2m} c_n (Δ^{op}(E) ⊗ F)ⁿ`;
* `yangBaxter`: `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`;
* `rCheck_braid`: `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` with `Ř₁ = leg₁₂ Ř`, `Ř₂ = leg₂₃ Ř`.

The polynomial parts multiply by the q-exponential product formula (`Alg.qexp_mul`) in the
algebra `(End V ⊗ End V) ⊗ End V`; the Cartan factors are moved with the two-factor relations of
`QuantumSl2RMatrixEnd`.  Only the diagonal action of `Θ` is read on the weight basis.

## Base ring (§7c)

`[CommRing R]`; no field, no fraction.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VIII.2–VIII.3 (hexagon, Yang–Baxter)
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1000000

variable {R : Type*} [CommRing R]

/-! ### Three-fold tensors and legs -/

section Legs

variable (m : ℕ)

/-- `V³ = (V ⊗ V) ⊗ V`. -/
abbrev V3 (R : Type*) [CommRing R] (m : ℕ) := (V R m ⊗[R] V R m) ⊗[R] V R m

/-- The ring of endomorphisms of `V³`.  Instance search does not find it unaided (the
`AddCommMonoid` of the nested tensor product is reached through two paths). -/
noncomputable instance V3.instRing : Ring (Module.End R (V3 R m)) :=
  @Module.End.instRing R (V3 R m) _ TensorProduct.addCommGroup _

noncomputable instance V3.instAlgebra : Algebra R (Module.End R (V3 R m)) :=
  Module.End.instAlgebra R R (V3 R m)

/-- The associator `(V ⊗ V) ⊗ V ≃ V ⊗ (V ⊗ V)`. -/
noncomputable abbrev assocV : V3 R m ≃ₗ[R] V R m ⊗[R] (V R m ⊗[R] V R m) :=
  TensorProduct.assoc R (V R m) (V R m) (V R m)

/-- `τ₁₂ : (x ⊗ y) ⊗ z ↦ (y ⊗ x) ⊗ z`. -/
noncomputable def swap12 : V3 R m ≃ₗ[R] V3 R m :=
  TensorProduct.congr (TensorProduct.comm R (V R m) (V R m)) (LinearEquiv.refl R (V R m))

/-- `τ₂₃ : (x ⊗ y) ⊗ z ↦ (x ⊗ z) ⊗ y`. -/
noncomputable def swap23 : V3 R m ≃ₗ[R] V3 R m :=
  (assocV m).trans ((TensorProduct.congr (LinearEquiv.refl R (V R m))
    (TensorProduct.comm R (V R m) (V R m))).trans (assocV m).symm)

@[simp] theorem swap12_tmul (x y z : V R m) :
    swap12 m ((x ⊗ₜ y) ⊗ₜ z) = (y ⊗ₜ x) ⊗ₜ z := rfl

@[simp] theorem swap23_tmul (x y z : V R m) :
    swap23 m ((x ⊗ₜ y) ⊗ₜ z) = (x ⊗ₜ z) ⊗ₜ y := rfl

/-- `f ↦ f ⊗ 1`. -/
noncomputable def leg12 : Module.End R (V R m ⊗[R] V R m) →ₐ[R] Module.End R (V3 R m) :=
  Module.End.rTensorAlgHom R (V R m ⊗[R] V R m) (V R m)

/-- `f ↦ α⁻¹ (1 ⊗ f) α`. -/
noncomputable def leg23 : Module.End R (V R m ⊗[R] V R m) →ₐ[R] Module.End R (V3 R m) :=
  (((assocV m).symm.conjAlgEquiv R).toAlgHom).comp (Module.End.lTensorAlgHom R (V R m ⊗[R] V R m) (V R m))

/-- `f ↦ τ₂₃ (f ⊗ 1) τ₂₃`. -/
noncomputable def leg13 : Module.End R (V R m ⊗[R] V R m) →ₐ[R] Module.End R (V3 R m) :=
  (((swap23 m).conjAlgEquiv R).toAlgHom).comp (leg12 m)

theorem leg12_apply (f : Module.End R (V R m ⊗[R] V R m)) (x y z : V R m) :
    leg12 m f ((x ⊗ₜ y) ⊗ₜ z) = f (x ⊗ₜ y) ⊗ₜ z := rfl

theorem leg23_apply (f : Module.End R (V R m ⊗[R] V R m)) (x y z : V R m) :
    leg23 m f ((x ⊗ₜ y) ⊗ₜ z) = (assocV m).symm (x ⊗ₜ f (y ⊗ₜ z)) := rfl

theorem leg13_apply (f : Module.End R (V R m ⊗[R] V R m)) (x y z : V R m) :
    leg13 m f ((x ⊗ₜ y) ⊗ₜ z) = swap23 m (f (x ⊗ₜ z) ⊗ₜ y) := rfl

/-- An endomorphism of `V ⊗ V` tensored with one of `V`, acting on `V³`. -/
noncomputable abbrev emb3 :
    Module.End R (V R m ⊗[R] V R m) ⊗[R] Module.End R (V R m) →ₐ[R] Module.End R (V3 R m) :=
  Module.endTensorEndAlgHom

@[simp] theorem emb3_tmul_apply (X : Module.End R (V R m ⊗[R] V R m)) (c : Module.End R (V R m))
    (x y z : V R m) : emb3 m (X ⊗ₜ c) ((x ⊗ₜ y) ⊗ₜ z) = X (x ⊗ₜ y) ⊗ₜ c z := rfl

/-- Endomorphisms of `V³` agreeing on pure tensors are equal. -/
theorem ext3 {f g : Module.End R (V3 R m)}
    (h : ∀ x y z : V R m, f ((x ⊗ₜ y) ⊗ₜ z) = g ((x ⊗ₜ y) ⊗ₜ z)) : f = g :=
  TensorProduct.ext_threefold h

/-- `X ↦ X ⊗ 1`, `a ⊗ b ↦ (a ⊗ 1) ⊗ b`, `a ⊗ b ↦ (1 ⊗ a) ⊗ b` into
`End (V ⊗ V) ⊗ End V`. -/
noncomputable abbrev ι12 : Module.End R (V R m) ⊗[R] Module.End R (V R m) →ₐ[R]
    Module.End R (V R m ⊗[R] V R m) ⊗[R] Module.End R (V R m) :=
  Algebra.TensorProduct.includeLeft.comp (emb m m)

noncomputable abbrev ι13 : Module.End R (V R m) ⊗[R] Module.End R (V R m) →ₐ[R]
    Module.End R (V R m ⊗[R] V R m) ⊗[R] Module.End R (V R m) :=
  Algebra.TensorProduct.map ((emb m m).comp Algebra.TensorProduct.includeLeft) (AlgHom.id R _)

noncomputable abbrev ι23 : Module.End R (V R m) ⊗[R] Module.End R (V R m) →ₐ[R]
    Module.End R (V R m ⊗[R] V R m) ⊗[R] Module.End R (V R m) :=
  Algebra.TensorProduct.map ((emb m m).comp Algebra.TensorProduct.includeRight) (AlgHom.id R _)

theorem leg12_emb (X : Module.End R (V R m) ⊗[R] Module.End R (V R m)) :
    leg12 m (emb m m X) = emb3 m (ι12 m X) := by
  have : (leg12 (R := R) m).comp (emb m m) = (emb3 (R := R) m).comp (ι12 (R := R) m) := by
    refine Algebra.TensorProduct.ext' fun a b => ?_
    exact ext3 m fun x y z => rfl
  exact DFunLike.congr_fun this X

theorem leg13_emb (X : Module.End R (V R m) ⊗[R] Module.End R (V R m)) :
    leg13 m (emb m m X) = emb3 m (ι13 m X) := by
  have : (leg13 (R := R) m).comp (emb m m) = (emb3 (R := R) m).comp (ι13 (R := R) m) := by
    refine Algebra.TensorProduct.ext' fun a b => ?_
    exact ext3 m fun x y z => rfl
  exact DFunLike.congr_fun this X

theorem leg23_emb (X : Module.End R (V R m) ⊗[R] Module.End R (V R m)) :
    leg23 m (emb m m X) = emb3 m (ι23 m X) := by
  have : (leg23 (R := R) m).comp (emb m m) = (emb3 (R := R) m).comp (ι23 (R := R) m) := by
    refine Algebra.TensorProduct.ext' fun a b => ?_
    exact ext3 m fun x y z => rfl
  exact DFunLike.congr_fun this X

/-- `leg₂₃ f` commutes with an operator on the first factor alone. -/
theorem leg23_comm (f : Module.End R (V R m ⊗[R] V R m)) (B : Module.End R (V R m)) :
    Commute (leg23 m f) (emb3 m (emb m m (B ⊗ₜ 1) ⊗ₜ 1)) := by
  refine ext3 m fun x y z => ?_
  simp only [Module.End.mul_apply, emb3_tmul_apply, emb_tmul_apply, Module.End.one_apply,
    leg23_apply]
  induction f (y ⊗ₜ z) using TensorProduct.induction_on with
  | zero => simp only [TensorProduct.tmul_zero, TensorProduct.zero_tmul, LinearEquiv.map_zero,
      LinearMap.map_zero]
  | tmul a b => rfl
  | add u v hu hv =>
    simp only [TensorProduct.tmul_add, TensorProduct.add_tmul, LinearEquiv.map_add,
      LinearMap.map_add, hu, hv]

/-- `leg₁₃ f` commutes with an operator on the second factor alone. -/
theorem leg13_comm (f : Module.End R (V R m ⊗[R] V R m)) (B : Module.End R (V R m)) :
    Commute (leg13 m f) (emb3 m (emb m m (1 ⊗ₜ B) ⊗ₜ 1)) := by
  refine ext3 m fun x y z => ?_
  simp only [Module.End.mul_apply, emb3_tmul_apply, emb_tmul_apply, Module.End.one_apply,
    leg13_apply]
  induction f (x ⊗ₜ z) using TensorProduct.induction_on with
  | zero => simp only [TensorProduct.tmul_zero, TensorProduct.zero_tmul, LinearEquiv.map_zero,
      LinearMap.map_zero]
  | tmul a b => rfl
  | add u v hu hv =>
    simp only [TensorProduct.tmul_add, TensorProduct.add_tmul, LinearEquiv.map_add,
      LinearMap.map_add, hu, hv]

/-- `leg₁₂ f` commutes with an operator on the third factor alone. -/
theorem leg12_comm (f : Module.End R (V R m ⊗[R] V R m)) (B : Module.End R (V R m)) :
    Commute (leg12 m f) (emb3 m (1 ⊗ₜ B)) := by
  refine ext3 m fun x y z => ?_
  simp only [Module.End.mul_apply, emb3_tmul_apply, Module.End.one_apply, leg12_apply]
  induction f (x ⊗ₜ y) using TensorProduct.induction_on with
  | zero => simp only [TensorProduct.tmul_zero, TensorProduct.zero_tmul, LinearEquiv.map_zero,
      LinearMap.map_zero]
  | tmul a b => rfl
  | add u v hu hv =>
    simp only [TensorProduct.tmul_add, TensorProduct.add_tmul, LinearEquiv.map_add,
      LinearMap.map_add, hu, hv]

/-! Conjugating legs by the exchanges. -/

theorem swap23_swap23 (v : V3 R m) : swap23 m (swap23 m v) = v := by
  induction v using TensorProduct.induction_on with
  | zero => simp only [LinearEquiv.map_zero]
  | tmul a z =>
    induction a using TensorProduct.induction_on with
    | zero => simp only [TensorProduct.zero_tmul, LinearEquiv.map_zero]
    | tmul x y => rfl
    | add u w hu hw => rw [TensorProduct.add_tmul, LinearEquiv.map_add, LinearEquiv.map_add, hu, hw]
  | add u w hu hw => rw [LinearEquiv.map_add, LinearEquiv.map_add, hu, hw]

theorem swap12_swap12 (v : V3 R m) : swap12 m (swap12 m v) = v := by
  induction v using TensorProduct.induction_on with
  | zero => simp only [LinearEquiv.map_zero]
  | tmul a z =>
    induction a using TensorProduct.induction_on with
    | zero => simp only [TensorProduct.zero_tmul, LinearEquiv.map_zero]
    | tmul x y => rfl
    | add u w hu hw => rw [TensorProduct.add_tmul, LinearEquiv.map_add, LinearEquiv.map_add, hu, hw]
  | add u w hu hw => rw [LinearEquiv.map_add, LinearEquiv.map_add, hu, hw]

/-- `τ₂₃ ∘ leg₁₃ f = leg₁₂ f ∘ τ₂₃`. -/
theorem swap23_leg13 (f : Module.End R (V R m ⊗[R] V R m)) :
    (swap23 (R := R) m).toLinearMap * leg13 m f
      = leg12 m f * (swap23 (R := R) m).toLinearMap := by
  refine ext3 m fun x y z => ?_
  simp only [Module.End.mul_apply, LinearEquiv.coe_coe, leg13_apply, swap23_swap23]
  rfl

/-- `τ₂₃ ∘ leg₁₂ f = leg₁₃ f ∘ τ₂₃`. -/
theorem swap23_leg12 (f : Module.End R (V R m ⊗[R] V R m)) :
    (swap23 (R := R) m).toLinearMap * leg12 m f
      = leg13 m f * (swap23 (R := R) m).toLinearMap := by
  refine ext3 m fun x y z => ?_
  simp only [Module.End.mul_apply, LinearEquiv.coe_coe, leg13_apply, swap23_tmul]
  rfl

/-- `τ₁₂ ∘ leg₂₃ f = leg₁₃ f ∘ τ₁₂`. -/
theorem swap12_leg23 (f : Module.End R (V R m ⊗[R] V R m)) :
    (swap12 (R := R) m).toLinearMap * leg23 m f
      = leg13 m f * (swap12 (R := R) m).toLinearMap := by
  refine ext3 m fun x y z => ?_
  simp only [Module.End.mul_apply, LinearEquiv.coe_coe, leg23_apply, leg13_apply, swap12_tmul]
  induction f (y ⊗ₜ z) using TensorProduct.induction_on with
  | zero => simp only [TensorProduct.tmul_zero, TensorProduct.zero_tmul, LinearEquiv.map_zero,
      LinearMap.map_zero]
  | tmul a b => rfl
  | add u v hu hv =>
    simp only [TensorProduct.tmul_add, TensorProduct.add_tmul, LinearEquiv.map_add,
      LinearMap.map_add, hu, hv]

/-- `τ₁₂ ∘ leg₁₃ f = leg₂₃ f ∘ τ₁₂`. -/
theorem swap12_leg13 (f : Module.End R (V R m ⊗[R] V R m)) :
    (swap12 (R := R) m).toLinearMap * leg13 m f
      = leg23 m f * (swap12 (R := R) m).toLinearMap := by
  have h := congrArg (fun g => (swap12 (R := R) m).toLinearMap * g
    * (swap12 (R := R) m).toLinearMap) (swap12_leg23 m f)
  have hs : (swap12 (R := R) m).toLinearMap
      * (swap12 (R := R) m).toLinearMap = 1 :=
    LinearMap.ext fun v => swap12_swap12 m v
  simp only [← mul_assoc, hs, one_mul] at h
  rw [mul_assoc, hs, mul_one] at h
  exact h.symm

/-- The exchanges satisfy the braid relation. -/
theorem swap_braid :
    (swap12 (R := R) m).toLinearMap * (swap23 (R := R) m).toLinearMap
        * (swap12 (R := R) m).toLinearMap
      = (swap23 (R := R) m).toLinearMap
          * (swap12 (R := R) m).toLinearMap * (swap23 (R := R) m).toLinearMap :=
  ext3 m fun _ _ _ => rfl

/-! ### Pure three-fold operators -/

/-- `a ⊗ b ⊗ c` acting on `V³`. -/
noncomputable abbrev T3 (a b c : Module.End R (V R m)) : Module.End R (V3 R m) :=
  emb3 m (emb m m (a ⊗ₜ b) ⊗ₜ c)

theorem T3_mul (a b c a' b' c' : Module.End R (V R m)) :
    T3 m a b c * T3 m a' b' c' = T3 m (a * a') (b * b') (c * c') := by
  simp only [T3, ← map_mul, Algebra.TensorProduct.tmul_mul_tmul]

theorem T3_pow (a b c : Module.End R (V R m)) (n : ℕ) :
    T3 m a b c ^ n = T3 m (a ^ n) (b ^ n) (c ^ n) := by
  induction n with
  | zero =>
    simp only [pow_zero]
    exact ext3 m fun _ _ _ => rfl
  | succ n ih => rw [pow_succ, ih, T3_mul, ← pow_succ, ← pow_succ, ← pow_succ]

theorem emb_zero' : emb m m (0 : Module.End R (V R m) ⊗[R] Module.End R (V R m)) = 0 :=
  (emb m m).toRingHom.map_zero

theorem T3_zero_left (b c : Module.End R (V R m)) : T3 m 0 b c = 0 :=
  ext3 m fun _ _ _ => by
    simp only [emb3_tmul_apply, TensorProduct.zero_tmul, emb_zero', LinearMap.zero_apply]

theorem T3_zero_mid (a c : Module.End R (V R m)) : T3 m a 0 c = 0 :=
  ext3 m fun _ _ _ => by
    simp only [emb3_tmul_apply, TensorProduct.tmul_zero, emb_zero', LinearMap.zero_apply,
      TensorProduct.zero_tmul]

theorem leg12_T (a b : Module.End R (V R m)) : leg12 m (emb m m (a ⊗ₜ b)) = T3 m a b 1 :=
  ext3 m fun _ _ _ => rfl

theorem leg23_T (a b : Module.End R (V R m)) : leg23 m (emb m m (a ⊗ₜ b)) = T3 m 1 a b :=
  ext3 m fun _ _ _ => rfl

theorem leg13_T (a b : Module.End R (V R m)) : leg13 m (emb m m (a ⊗ₜ b)) = T3 m a 1 b :=
  ext3 m fun _ _ _ => rfl

theorem leg12_flip : leg12 m (flip (R := R) m m) = (swap12 (R := R) m).toLinearMap :=
  ext3 m fun _ _ _ => rfl

theorem leg23_flip : leg23 m (flip (R := R) m m) = (swap23 (R := R) m).toLinearMap :=
  ext3 m fun _ _ _ => rfl

/-- The truncated power series `Σ_{n ≤ M} c_n xⁿ`. -/
noncomputable def psum {A : Type*} [Ring A] [Algebra R A] (c : ℕ → R) (x : A) (M : ℕ) : A :=
  ∑ n ∈ Finset.range (M + 1), c n • x ^ n

/-- A power series in `x` is moved past `a` when `a x = y a`. -/
theorem psum_semiconj {A : Type*} [Ring A] [Algebra R A] {a x y : A} (h : a * x = y * a)
    (c : ℕ → R) (M : ℕ) : a * psum c x M = psum c y M * a := by
  rw [psum, psum, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, ((show SemiconjBy a x y from h).pow_right n).eq]

/-- A power series in `x` commutes with everything that commutes with `x`. -/
theorem psum_comm {A : Type*} [Ring A] [Algebra R A] {a x : A} (h : Commute a x)
    (c : ℕ → R) (M : ℕ) : Commute a (psum c x M) :=
  psum_semiconj (y := x) h.eq c M

end Legs

/-! ### The Cartan legs on the weight basis -/

section Cartan

variable (s si : R) (hsi : s * si = 1) (m : ℕ)

local notation "Θ" => cartanTheta s si hsi m m
local notation "u" => fun (a b : Fin (m + 1)) => zpowOf s si hsi (wt m a * wt m b)

theorem leg12_theta_tb (p r t : Fin (m + 1)) :
    leg12 m Θ ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) = u p r • ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) := by
  rw [leg12_apply, cartanTheta_tb]
  exact (TensorProduct.smul_tmul' _ _ _).symm

theorem leg23_theta_tb (p r t : Fin (m + 1)) :
    leg23 m Θ ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) = u r t • ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) := by
  rw [leg23_apply, cartanTheta_tb, TensorProduct.tmul_smul, LinearEquiv.map_smul]
  rfl

theorem leg13_theta_tb (p r t : Fin (m + 1)) :
    leg13 m Θ ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) = u p t • ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) := by
  rw [leg13_apply, cartanTheta_tb, ← TensorProduct.smul_tmul', LinearEquiv.map_smul]
  rfl

/-- The triple weight basis. -/
noncomputable def tbasis3 :
    Module.Basis ((Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) R (V3 R m) :=
  (tbasis m m).tensorProduct (Pi.basisFun R (Fin (m + 1)))

theorem tbasis3_apply (x : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    tbasis3 (R := R) m x = (vb m x.1.1 ⊗ₜ vb m x.1.2) ⊗ₜ vb m x.2 := by
  rw [tbasis3, Module.Basis.tensorProduct_apply', tbasis_apply, Pi.basisFun_apply]

/-- Endomorphisms of `V³` agreeing on the triple weight basis are equal. -/
theorem ext_tb3 {f g : Module.End R (V3 R m)}
    (h : ∀ p r t, f ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) = g ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t)) : f = g :=
  (tbasis3 m).ext fun x => by rw [tbasis3_apply]; exact h _ _ _

/-- Operators diagonal on the triple weight basis commute. -/
theorem commute_of_diag {f g : Module.End R (V3 R m)} (cf cg : Fin (m + 1) → Fin (m + 1) →
    Fin (m + 1) → R)
    (hf : ∀ p r t, f ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) = cf p r t • ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t))
    (hg : ∀ p r t, g ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t) = cg p r t • ((vb m p ⊗ₜ vb m r) ⊗ₜ vb m t)) :
    Commute f g :=
  ext_tb3 m fun p r t => by
    simp only [Module.End.mul_apply, hf, hg, LinearMap.map_smul, smul_smul, mul_comm]

theorem theta13_comm_theta23 : Commute (leg13 m Θ) (leg23 m Θ) :=
  commute_of_diag m _ _ (leg13_theta_tb s si hsi m) (leg23_theta_tb s si hsi m)

theorem theta12_comm_theta13 : Commute (leg12 m Θ) (leg13 m Θ) :=
  commute_of_diag m _ _ (leg12_theta_tb s si hsi m) (leg13_theta_tb s si hsi m)

theorem theta12_comm_theta23 : Commute (leg12 m Θ) (leg23 m Θ) :=
  commute_of_diag m _ _ (leg12_theta_tb s si hsi m) (leg23_theta_tb s si hsi m)

local notation "E" => irrepE (s ^ 2) (si ^ 2) m
local notation "F" => irrepF (s ^ 2) (si ^ 2) m
local notation "Kp" => irrepKp (s ^ 2) (si ^ 2) m
local notation "Km" => irrepKm (s ^ 2) (si ^ 2) m

/-- `Θ₁₃ Θ₂₃` commutes with `(E ⊗ F) ⊗ 1`: `E ⊗ F` keeps `wt p + wt r`. -/
theorem theta1323_comm_EF :
    Commute (leg13 m Θ * leg23 m Θ) (emb3 m (emb m m (E ⊗ₜ F) ⊗ₜ 1)) := by
  refine ext_tb3 m fun ⟨p, hp⟩ ⟨r, hr⟩ t => ?_
  simp only [Module.End.mul_apply, emb3_tmul_apply, emb_tmul_apply, Module.End.one_apply,
    leg23_theta_tb, leg13_theta_tb, LinearMap.map_smul, irrepF_vb]
  cases p with
  | zero =>
    simp only [irrepE_vb_zero m ⟨0, hp⟩ rfl, TensorProduct.zero_tmul, LinearMap.map_zero,
      smul_zero]
  | succ p =>
    rw [irrepE_vb_succ]
    split_ifs with h
    · simp only [← TensorProduct.smul_tmul', TensorProduct.tmul_smul, LinearMap.map_smul,
        leg23_theta_tb, leg13_theta_tb, smul_smul]
      congr 1
      have e : ∀ a b : ℤ, zpowOf s si hsi a * zpowOf s si hsi b = zpowOf s si hsi (a + b) :=
        fun a b => (zpowOf_add s si hsi a b).symm
      have key : wt m (r + 1) * wt m t + wt m p * wt m t
          = wt m r * wt m t + wt m (p + 1) * wt m t := by
        unfold wt; push_cast; ring
      simp only [mul_assoc, e]
      rw [key, ← e]
      ring
    · simp only [TensorProduct.tmul_zero, TensorProduct.zero_tmul, LinearMap.map_zero,
        smul_zero]

end Cartan

/-! ### The hexagon identities -/

section Hexagon

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Θ" => cartanTheta s si hsi m m
local notation "E" => irrepE (s ^ 2) (si ^ 2) m
local notation "F" => irrepF (s ^ 2) (si ^ 2) m
local notation "Kp" => irrepKp (s ^ 2) (si ^ 2) m
local notation "Km" => irrepKm (s ^ 2) (si ^ 2) m

private theorem hqi' (hsi : s * si = 1) : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]

include hsi in
theorem Km_Kp_end : Km * Kp = 1 := (irrepEnd (hqi' hsi) m).Km_Kp
include hsi in
theorem Kp_Km_end : Kp * Km = 1 := (irrepEnd (hqi' hsi) m).Kp_Km

/-- `(1 ⊗ F) Θ = Θ (K ⊗ F)` on `V ⊗ V`. -/
theorem one_F_theta : emb m m (1 ⊗ₜ F) * Θ = Θ * emb m m (Kp ⊗ₜ F) := by
  have hcomm : Θ * emb m m (Kp ⊗ₜ 1) = emb m m (Kp ⊗ₜ 1) * Θ :=
    cartanTheta_comm_K s si hsi m m _ _ _ (fun _ => 1) (irrepKp_vb m) (fun r => by simp)
  have h1 := cartanTheta_one_F s si hsi m m
  calc emb m m (1 ⊗ₜ F) * Θ
      = emb m m (Km ⊗ₜ F) * emb m m (Kp ⊗ₜ 1) * Θ := by
        rw [← map_mul, Algebra.TensorProduct.tmul_mul_tmul, Km_Kp_end hsi m, mul_one]
    _ = emb m m (Km ⊗ₜ F) * Θ * emb m m (Kp ⊗ₜ 1) := by rw [mul_assoc, ← hcomm, ← mul_assoc]
    _ = Θ * emb m m (1 ⊗ₜ F) * emb m m (Kp ⊗ₜ 1) := by rw [h1]
    _ = Θ * emb m m (Kp ⊗ₜ F) := by
        rw [mul_assoc, ← map_mul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]

local notation "R₀" => rMat s si hsi m m
local notation "c" => rcoefOf s si
local notation "Ssum" => psum (rcoefOf s si)

theorem rMat_eq : R₀ = Θ * emb m m (rSum s si E F m) := by
  unfold rMat; rw [show rOrder m m = m from max_self m]

theorem leg_rSum (L : Module.End R (V R m ⊗[R] V R m) →ₐ[R] Module.End R (V3 R m))
    (x : Module.End R (V R m) → Module.End R (V R m) → Module.End R (V3 R m))
    (hL : ∀ a b, L (emb m m (a ⊗ₜ b)) = x a b) (hx : ∀ n, x (E ^ n) (F ^ n) = x E F ^ n) :
    L (emb m m (rSum s si E F m)) = Ssum (x E F) m := by
  unfold rSum psum
  simp only [map_sum, map_smul, hL, hx]

theorem leg13_rMat : leg13 m R₀ = leg13 m Θ * Ssum (T3 m E 1 F) m := by
  rw [rMat_eq, map_mul, leg_rSum m (leg13 m) (fun a b => T3 m a 1 b) (leg13_T m)
    (fun n => by rw [T3_pow, one_pow])]

theorem leg23_rMat : leg23 m R₀ = leg23 m Θ * Ssum (T3 m 1 E F) m := by
  rw [rMat_eq, map_mul, leg_rSum m (leg23 m) (fun a b => T3 m 1 a b) (leg23_T m)
    (fun n => by rw [T3_pow, one_pow])]

theorem leg12_rMat : leg12 m R₀ = leg12 m Θ * Ssum (T3 m E F 1) m := by
  rw [rMat_eq, map_mul, leg_rSum m (leg12 m) (fun a b => T3 m a b 1) (leg12_T m)
    (fun n => by rw [T3_pow, one_pow])]

/-- `Θ₂₃ (E ⊗ K ⊗ F) = (E ⊗ 1 ⊗ F) Θ₂₃`. -/
theorem theta23_semiconj :
    leg23 m Θ * T3 m E Kp F = T3 m E 1 F * leg23 m Θ := by
  have h1 : T3 m E Kp F = T3 m E 1 1 * T3 m 1 Kp F := by rw [T3_mul]; simp only [mul_one, one_mul]
  have h2 : T3 m E 1 F = T3 m E 1 1 * T3 m 1 1 F := by rw [T3_mul]; simp only [mul_one, one_mul]
  have hc : leg23 m Θ * T3 m E 1 1 = T3 m E 1 1 * leg23 m Θ := (leg23_comm m Θ E).eq
  have hF : T3 m 1 1 F * leg23 m Θ = leg23 m Θ * T3 m 1 Kp F := by
    have := congrArg (leg23 m) (one_F_theta hsi m)
    simpa only [map_mul, leg23_T] using this
  rw [h1, h2, ← mul_assoc, hc, mul_assoc, ← hF, mul_assoc]

/-- `Θ₁₃ (K ⊗ E ⊗ F) = (1 ⊗ E ⊗ F) Θ₁₃`. -/
theorem theta13_semiconj :
    leg13 m Θ * T3 m Kp E F = T3 m 1 E F * leg13 m Θ := by
  have h1 : T3 m Kp E F = T3 m 1 E 1 * T3 m Kp 1 F := by rw [T3_mul]; simp only [mul_one, one_mul]
  have h2 : T3 m 1 E F = T3 m 1 E 1 * T3 m 1 1 F := by rw [T3_mul]; simp only [mul_one, one_mul]
  have hc : leg13 m Θ * T3 m 1 E 1 = T3 m 1 E 1 * leg13 m Θ := (leg13_comm m Θ E).eq
  have hF : T3 m 1 1 F * leg13 m Θ = leg13 m Θ * T3 m Kp 1 F := by
    have := congrArg (leg13 m) (one_F_theta hsi m)
    simpa only [map_mul, leg13_T] using this
  rw [h1, h2, ← mul_assoc, hc, mul_assoc, ← hF, mul_assoc]

include hsi in
theorem E_Kp_end : E * Kp = (si ^ 2) ^ 2 • (Kp * E) :=
  RepIn.E_Kp (hqi' hsi) (irrepEnd (hqi' hsi) m)

theorem T3_nil1 (b c' : Module.End R (V R m)) : T3 m E b c' ^ (m + 1) = 0 := by
  rw [T3_pow, irrepE_pow_nil, T3_zero_left]

theorem T3_nil2 (a c' : Module.End R (V R m)) : T3 m a E c' ^ (m + 1) = 0 := by
  rw [T3_pow, irrepE_pow_nil, T3_zero_mid]


theorem T3_smul_mid (k : R) (a b c' : Module.End R (V R m)) :
    T3 m a (k • b) c' = k • T3 m a b c' := by
  rw [T3, TensorProduct.tmul_smul, map_smul, ← TensorProduct.smul_tmul', map_smul]

theorem T3_smul_left (k : R) (a b c' : Module.End R (V R m)) :
    T3 m (k • a) b c' = k • T3 m a b c' := by
  rw [T3, ← TensorProduct.smul_tmul', map_smul, ← TensorProduct.smul_tmul', map_smul]

/-- **Hexagon** `(Δ ⊗ 1) R = R₁₃ R₂₃`, with `Δ E = E ⊗ K + 1 ⊗ E`. -/
theorem hexagon_13_23 (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) :
    leg13 m R₀ * leg23 m R₀
      = leg13 m Θ * leg23 m Θ
          * ∑ n ∈ Finset.range (2 * m + 1), c n • (T3 m E Kp F + T3 m 1 E F) ^ n := by
  have hY : T3 m 1 E F * T3 m E Kp F = (si ^ 2) ^ 2 • (T3 m E Kp F * T3 m 1 E F) := by
    rw [T3_mul, T3_mul, one_mul, mul_one, E_Kp_end hsi m, T3_smul_mid]
  calc leg13 m R₀ * leg23 m R₀
      = leg13 m Θ * (Ssum (T3 m E 1 F) m * leg23 m Θ) * Ssum (T3 m 1 E F) m := by
        rw [leg13_rMat hsi m, leg23_rMat hsi m]; simp only [mul_assoc]
    _ = leg13 m Θ * leg23 m Θ * (Ssum (T3 m E Kp F) m * Ssum (T3 m 1 E F) m) := by
        rw [← psum_semiconj (theta23_semiconj hsi m)]; simp only [mul_assoc]
    _ = _ := by
        rw [psum, psum]
        exact congrArg _ (qexp_mul hsi hY m (T3_nil1 (s := s) (si := si) m _ _)
          (T3_nil2 (s := s) (si := si) m _ _) hfact)

/-- **Hexagon** `R₂₃ R₁₃ = Θ₁₃ Θ₂₃ Σ c_n (Δ^{op} E ⊗ F)ⁿ`, with `Δ^{op} E = K ⊗ E + E ⊗ 1`. -/
theorem hexagon_23_13 (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) :
    leg23 m R₀ * leg13 m R₀
      = leg13 m Θ * leg23 m Θ
          * ∑ n ∈ Finset.range (2 * m + 1), c n • (T3 m Kp E F + T3 m E 1 F) ^ n := by
  have hY : T3 m E 1 F * T3 m Kp E F = (si ^ 2) ^ 2 • (T3 m Kp E F * T3 m E 1 F) := by
    rw [T3_mul, T3_mul, one_mul, mul_one, E_Kp_end hsi m, T3_smul_left]
  calc leg23 m R₀ * leg13 m R₀
      = leg23 m Θ * (Ssum (T3 m 1 E F) m * leg13 m Θ) * Ssum (T3 m E 1 F) m := by
        rw [leg13_rMat hsi m, leg23_rMat hsi m]; simp only [mul_assoc]
    _ = leg23 m Θ * leg13 m Θ * (Ssum (T3 m Kp E F) m * Ssum (T3 m E 1 F) m) := by
        rw [← psum_semiconj (theta13_semiconj hsi m)]; simp only [mul_assoc]
    _ = leg13 m Θ * leg23 m Θ * (Ssum (T3 m Kp E F) m * Ssum (T3 m E 1 F) m) := by
        rw [(theta13_comm_theta23 s si hsi m).eq]
    _ = _ := by
        rw [psum, psum]
        exact congrArg _ (qexp_mul hsi hY m (T3_nil2 (s := s) (si := si) m _ _)
          (T3_nil1 (s := s) (si := si) m _ _) hfact)

theorem leg12_eq_emb3 (f : Module.End R (V R m ⊗[R] V R m)) : leg12 m f = emb3 m (f ⊗ₜ 1) :=
  ext3 m fun _ _ _ => rfl

theorem T3_add_mid (a a' b b' c' : Module.End R (V R m)) :
    T3 m a b c' + T3 m a' b' c' = emb3 m (emb m m (a ⊗ₜ b + a' ⊗ₜ b') ⊗ₜ c') := by
  rw [T3, T3, show emb m m (a ⊗ₜ b + a' ⊗ₜ b') = emb m m (a ⊗ₜ b) + emb m m (a' ⊗ₜ b') from
    (emb m m).toRingHom.map_add _ _, TensorProduct.add_tmul]
  exact ((emb3 (R := R) m).toRingHom.map_add _ _).symm

/-- `R₁₂` moves `Δ(E) ⊗ F` to `Δ^{op}(E) ⊗ F`. -/
theorem leg12_rMat_semiconj (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) :
    leg12 m R₀ * (T3 m E Kp F + T3 m 1 E F) = (T3 m Kp E F + T3 m E 1 F) * leg12 m R₀ := by
  have hint : ∀ k < rOrder m m, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1)) := fun k hk =>
    isUnit_qfactOf_of_le (by rw [rOrder, max_self] at hk; omega) hfact
  have h := rMat_E hsi hu m m hint
  rw [T3_add_mid, T3_add_mid, leg12_eq_emb3, ← map_mul, ← map_mul,
    Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, h]

/-- `R₁₂` commutes with `Θ₁₃ Θ₂₃`. -/
theorem leg12_rMat_comm_theta :
    Commute (leg13 m Θ * leg23 m Θ) (leg12 m R₀) := by
  rw [leg12_rMat hsi m]
  refine Commute.mul_right ?_ (psum_comm (theta1323_comm_EF s si hsi m) _ _)
  exact Commute.mul_left (theta12_comm_theta13 s si hsi m).symm
    (theta12_comm_theta23 s si hsi m).symm

/-- **Yang–Baxter** `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` on `V ⊗ V ⊗ V`. -/
theorem yangBaxter (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) :
    leg12 m R₀ * leg13 m R₀ * leg23 m R₀ = leg23 m R₀ * leg13 m R₀ * leg12 m R₀ := by
  calc leg12 m R₀ * leg13 m R₀ * leg23 m R₀
      = leg12 m R₀ * (leg13 m Θ * leg23 m Θ * Ssum (T3 m E Kp F + T3 m 1 E F) (2 * m)) := by
        rw [mul_assoc, hexagon_13_23 hsi m hfact]; rfl
    _ = leg13 m Θ * leg23 m Θ * (leg12 m R₀ * Ssum (T3 m E Kp F + T3 m 1 E F) (2 * m)) := by
        rw [← mul_assoc, ← (leg12_rMat_comm_theta hsi m).eq, mul_assoc]
    _ = leg13 m Θ * leg23 m Θ * (Ssum (T3 m Kp E F + T3 m E 1 F) (2 * m) * leg12 m R₀) := by
        rw [psum_semiconj (leg12_rMat_semiconj hsi m hu hfact)]
    _ = leg23 m R₀ * leg13 m R₀ * leg12 m R₀ := by
        rw [hexagon_23_13 hsi m hfact, mul_assoc]; rfl

local notation "Ř" => rCheck s si hsi m

/-- **The braid relation** `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` with `Ř₁ = Ř ⊗ 1`, `Ř₂ = 1 ⊗ Ř`. -/
theorem rCheck_braid (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) :
    leg12 m Ř * leg23 m Ř * leg12 m Ř = leg23 m Ř * leg12 m Ř * leg23 m Ř := by
  have e1 : leg12 m Ř = (swap12 (R := R) m).toLinearMap * leg12 m R₀ := by
    rw [rCheck, map_mul, leg12_flip]
  have e2 : leg23 m Ř = (swap23 (R := R) m).toLinearMap * leg23 m R₀ := by
    rw [rCheck, map_mul, leg23_flip]
  set s1 : Module.End R (V3 R m) := (swap12 (R := R) m).toLinearMap
  set s2 : Module.End R (V3 R m) := (swap23 (R := R) m).toLinearMap
  set A := leg12 m R₀
  set B := leg13 m R₀
  set C := leg23 m R₀
  have r1 : ∀ X, A * (s2 * X) = s2 * (B * X) := fun X => by
    rw [← mul_assoc, ← swap23_leg13, mul_assoc]
  have r2 : ∀ X, C * (s1 * X) = s1 * (B * X) := fun X => by
    rw [← mul_assoc, ← swap12_leg13, mul_assoc]
  have r3 : ∀ X, B * (s1 * X) = s1 * (C * X) := fun X => by
    rw [← mul_assoc, ← swap12_leg23, mul_assoc]
  have r4 : ∀ X, B * (s2 * X) = s2 * (A * X) := fun X => by
    rw [← mul_assoc, ← swap23_leg12, mul_assoc]
  have ybe : C * (B * A) = A * (B * C) := by
    rw [← mul_assoc, ← mul_assoc]; exact (yangBaxter hsi m hu hfact).symm
  have sb : ∀ X, s1 * (s2 * (s1 * X)) = s2 * (s1 * (s2 * X)) := fun X => by
    simp only [← mul_assoc]; rw [swap_braid]
  rw [e1, e2]
  simp only [mul_assoc, r1, r2, r3, r4]
  rw [ybe, sb]

end Hexagon

end QOU.Mass.QuantumSl2.Alg
