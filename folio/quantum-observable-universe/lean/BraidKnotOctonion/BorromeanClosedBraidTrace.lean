import BraidKnotOctonion.BorromeanQuantumTrace
import BraidKnotOctonion.FigureEightClosure

/-!
# The quantum trace of `(σ₁σ₂⁻¹)³` is the state sum of the closed braid

* `Rc_irrepWt`: on `V_m ⊗ V_m` the braiding of weight modules is the operator `Ř` of the state model.
* `trace_opW`: for every braid word `w` on three strands, the state sum of the closure of `w` is the quantum trace of the
  operator of `w` on `V_m ⊗ V_m ⊗ V_m`.
* `borTr_eq_value`: the quantum trace `borTr` of three copies of `V_m` is the state sum of the closure of `(σ₂⁻¹σ₁)³`,
  which is conjugate to `(σ₁σ₂⁻¹)³` (`markov_borWord`).

-- Ref: [turaev1994]
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset PLDiagram Quasitriangular
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing

universe u

variable {R : Type u} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

/-! ### The braiding -/

theorem irrepWt_P (a : ℤ) (j : Fin (m + 1)) : (irrepWt (R := R) hsi m).P a (vb m j) = if wt m j = a then vb m j else 0 :=
  opOn_vb m _ j

theorem endTensor_theta : endTensor (V R m) (V R m) (theta (irrepWt hsi m) (irrepWt hsi m)) = cartanTheta s si hsi m m := by
  refine ext_tb fun p r => ?_
  rw [cartanTheta_tb, theta]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]
  have hS : ∀ j : Fin (m + 1), wt m j ∈ (irrepWt (R := R) hsi m).S := fun j => mem_image_of_mem _ (mem_univ j)
  have e : ∀ a b : ℤ, endTensor (V R m) (V R m) ((irrepWt hsi m).P a ⊗ₜ[R] (irrepWt hsi m).P b) (vb m p ⊗ₜ vb m r) =
      if wt m p = a then (if wt m r = b then vb m p ⊗ₜ[R] vb m r else 0) else 0 := fun a b => by
    change (irrepWt (R := R) hsi m).P a (vb m p) ⊗ₜ[R] (irrepWt (R := R) hsi m).P b (vb m r) = _
    rw [irrepWt_P, irrepWt_P]
    split_ifs <;> simp
  simp only [e, smul_ite, smul_zero]
  rw [sum_eq_single_of_mem _ (hS p) fun a _ ha => sum_eq_zero fun b _ => if_neg (Ne.symm ha),
    sum_eq_single_of_mem _ (hS r) fun b _ hb => by rw [if_pos rfl, if_neg (Ne.symm hb)], if_pos rfl, if_pos rfl]

/-- **The braiding of weight modules on `V_m ⊗ V_m` is `Ř`.** -/
theorem Rc_irrepWt : (Rc (irrepWt hsi m) (irrepWt hsi m)).toLinearMap = rCheck s si hsi m := by
  rw [Rc_eq (irrepWt hsi m) (irrepWt hsi m) (irrepWt_nil hsi m).1, rCheckWt, rOp, rmat, map_mul, endTensor_theta, rCheck, rMat, rOrder, max_self]
  rfl

theorem Rc_irrepWt_symm : (Rc (irrepWt hsi m) (irrepWt hsi m)).symm.toLinearMap = rCheckInvOf s si hsi m := by
  have h : (Rc (irrepWt hsi m) (irrepWt hsi m)).symm.toLinearMap * rCheck s si hsi m = 1 := by
    rw [← Rc_irrepWt]; exact LinearMap.ext fun x => LinearEquiv.symm_apply_apply _ x
  rw [← mul_one (Rc (irrepWt hsi m) (irrepWt hsi m)).symm.toLinearMap, ← Ring.mul_inverse_cancel _ (isUnit_rCheck s si hsi m), ← mul_assoc, h,
    one_mul]; rfl

/-! ### Entries on three strands -/

section Basis

variable {M ι : Type*} [AddCommMonoid M] [Module R M] [Fintype ι] [DecidableEq ι] (b : Module.Basis ι R M)

theorem basis_repr_mul (F G : Module.End R M) (a c : ι) :
    b.repr ((F * G) (b c)) a = ∑ x, b.repr (F (b x)) a * b.repr (G (b c)) x := by
  have h := b.sum_repr (G (b c))
  rw [Module.End.mul_apply]
  conv_lhs => rw [← h]
  simp only [map_sum, map_smul, Finsupp.finset_sum_apply, Finsupp.smul_apply, smul_eq_mul]
  exact sum_congr rfl fun _ _ => mul_comm _ _

omit [Fintype ι] in
theorem basis_repr_smul (r : R) (a c : ι) : b.repr (r • b c) a = if c = a then r else 0 := by
  rw [map_smul, Finsupp.smul_apply, Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]

end Basis

variable (R) in
/-- The weight basis of `V ⊗ V ⊗ V`. -/
noncomputable def b3 : Module.Basis ((Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) R ((V R m ⊗[R] V R m) ⊗[R] V R m) :=
  (tbasis m m).tensorProduct (Pi.basisFun R _)

theorem b3_apply (a : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    b3 R m a = (vb m a.1.1 ⊗ₜ[R] vb m a.1.2) ⊗ₜ[R] vb m a.2 := by
  rw [b3, Module.Basis.tensorProduct_apply', tbasis_apply, Pi.basisFun_apply]

variable {m}

/-- The entries of an operator on `V ⊗ V ⊗ V`. -/
noncomputable def ent3 (F : Module.End R ((V R m ⊗[R] V R m) ⊗[R] V R m)) (a c : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) : R :=
  (b3 R m).repr (F (b3 R m c)) a

theorem ent3_mul (F G : Module.End R ((V R m ⊗[R] V R m) ⊗[R] V R m)) (a c) : ent3 (F * G) a c = ∑ x, ent3 F a x * ent3 G x c := by
  exact basis_repr_mul (b3 R m) F G a c

theorem b3_repr_smul (r : R) (a c) : (b3 R m).repr (r • b3 R m c) a = if c = a then r else 0 := basis_repr_smul (b3 R m) r a c

theorem trace_eq_sum_ent3 (F : Module.End R ((V R m ⊗[R] V R m) ⊗[R] V R m)) : LinearMap.trace R _ F = ∑ x, ent3 F x x := by
  rw [LinearMap.trace_eq_matrix_trace R (b3 R m) F]
  change ∑ x, LinearMap.toMatrix (b3 R m) (b3 R m) F x x = _
  refine sum_congr rfl fun x _ => ?_
  rw [LinearMap.toMatrix_apply]; rfl

/-- An operator on the first two strands. -/
noncomputable def on12 (f : Module.End R (V R m ⊗[R] V R m)) : Module.End R ((V R m ⊗[R] V R m) ⊗[R] V R m) := LinearMap.rTensor _ f

/-- An operator on the last two strands. -/
noncomputable def on23 (f : Module.End R (V R m ⊗[R] V R m)) : Module.End R ((V R m ⊗[R] V R m) ⊗[R] V R m) :=
  (TensorProduct.assoc R _ _ _).symm.toLinearMap ∘ₗ LinearMap.lTensor _ f ∘ₗ (TensorProduct.assoc R _ _ _).toLinearMap

theorem ent3_on12 (f : Module.End R (V R m ⊗[R] V R m)) (a c) : ent3 (on12 f) a c = if a.2 = c.2 then ent f a.1 c.1 else 0 := by
  have h : on12 f (b3 R m c) = f (tbasis m m c.1) ⊗ₜ[R] vb m c.2 := by rw [b3_apply, tbasis_apply]; rfl
  rw [ent3, h, b3, Module.Basis.tensorProduct_repr_tmul_apply]
  change ((Pi.basisFun R (Fin (m + 1))).repr (vb m c.2) a.2) • ent f a.1 c.1 = _
  rw [Pi.basisFun_repr, vb, Pi.single_apply, ite_smul, one_smul, zero_smul]

theorem ent3_on23 (f : Module.End R (V R m ⊗[R] V R m)) (a c) :
    ent3 (on23 f) a c = if a.1.1 = c.1.1 then ent f (a.1.2, a.2) (c.1.2, c.2) else 0 := by
  have h : on23 f (b3 R m c) = (TensorProduct.assoc R _ _ _).symm (vb m c.1.1 ⊗ₜ[R] f (tbasis m m (c.1.2, c.2))) := by
    rw [b3_apply, tbasis_apply]; rfl
  have key : ∀ z : V R m ⊗[R] V R m, (b3 R m).repr ((TensorProduct.assoc R _ _ _).symm (vb m c.1.1 ⊗ₜ[R] z)) a =
      if a.1.1 = c.1.1 then (tbasis m m).repr z (a.1.2, a.2) else 0 := fun z => by
    refine (LinearMap.congr_fun (f := Finsupp.lapply a ∘ₗ (b3 R m).repr.toLinearMap ∘ₗ (TensorProduct.assoc R _ _ _).symm.toLinearMap ∘ₗ
      TensorProduct.mk R _ _ (vb m c.1.1)) (g := (if a.1.1 = c.1.1 then (1 : R) else 0) • (Finsupp.lapply (a.1.2, a.2) ∘ₗ (tbasis m m).repr.toLinearMap))
      (TensorProduct.ext' fun x y => ?_) z).trans ?_
    · change (b3 R m).repr ((vb m c.1.1 ⊗ₜ[R] x) ⊗ₜ[R] y) a = (if a.1.1 = c.1.1 then (1 : R) else 0) • (tbasis m m).repr (x ⊗ₜ[R] y) (a.1.2, a.2)
      rw [b3, tbasis, Module.Basis.tensorProduct_repr_tmul_apply, Module.Basis.tensorProduct_repr_tmul_apply,
        Module.Basis.tensorProduct_repr_tmul_apply, Pi.basisFun_repr, Pi.basisFun_repr, Pi.basisFun_repr, vb, Pi.single_apply]
      split_ifs <;> simp
    · change (if a.1.1 = c.1.1 then (1 : R) else 0) • (tbasis m m).repr z (a.1.2, a.2) = _
      rw [ite_smul, one_smul, zero_smul]
  rw [ent3, h, key]; rfl

variable (m)

/-- The operator of a letter of a braid word on three strands. -/
noncomputable def opW (x : Fin 2 × Bool) : Module.End R ((V R m ⊗[R] V R m) ⊗[R] V R m) :=
  if x.1 = 0 then on12 (if x.2 then rCheck s si hsi m else rCheckInvOf s si hsi m)
  else on23 (if x.2 then rCheck s si hsi m else rCheckInvOf s si hsi m)

theorem ent3_opW (x : Fin 2 × Bool) (a c) : ent3 (opW hsi m x) a c = levelMat (rModelOf s si hsi m) x (fun3 a) (fun3 c) := by
  obtain ⟨i, b⟩ := x
  have h0 : (∀ p, p ≠ (0 : Fin 2).castSucc → p ≠ (0 : Fin 2).succ → fun3 a p = fun3 c p) ↔ a.2 = c.2 := by
    constructor
    · intro h; exact h 2 (by decide) (by decide)
    · intro h p hp hp'
      fin_cases p
      · exact absurd rfl hp
      · exact absurd rfl hp'
      · exact h
  have h1 : (∀ p, p ≠ (1 : Fin 2).castSucc → p ≠ (1 : Fin 2).succ → fun3 a p = fun3 c p) ↔ a.1.1 = c.1.1 := by
    constructor
    · intro h; exact h 0 (by decide) (by decide)
    · intro h p hp hp'
      fin_cases p
      · exact h
      · exact absurd rfl hp
      · exact absurd rfl hp'
  fin_cases i
  · refine (ent3_on12 _ a c).trans (Eq.symm ((if_congr h0 rfl rfl).trans ?_))
    cases b <;> rfl
  · refine (ent3_on23 _ a c).trans (Eq.symm ((if_congr h1 rfl rfl).trans ?_))
    cases b <;> rfl

theorem ent3_word (w : List (Fin 2 × Bool)) (a c) :
    ent3 ((w.map (opW hsi m)).prod) a c = (w.map (levelMat (rModelOf s si hsi m))).prod (fun3 a) (fun3 c) := by
  induction w generalizing a c with
  | nil =>
    rw [List.map_nil, List.map_nil, List.prod_nil, List.prod_nil, ent3, Module.End.one_apply, ← one_smul R (b3 R m c), b3_repr_smul]
    exact if_congr ⟨fun h => h ▸ rfl, fun h => (fun3.injective h).symm⟩ rfl rfl
  | cons x w ih =>
    rw [prod_level_cons, ← fun3.sum_comp, List.map_cons, List.prod_cons, ent3_mul]
    exact sum_congr rfl fun z _ => by rw [ent3_opW, ih]

/-- **The state sum of the closure of a braid word on three strands is a quantum trace.** -/
theorem trace_opW (w : List (Fin 2 × Bool)) :
    LinearMap.trace R _ (k3 (irrepWt hsi m) (irrepWt hsi m) (irrepWt hsi m) * (w.map (opW hsi m)).prod) =
      value (rModelOf s si hsi m) (braidClosure w) := by
  rw [value_braidClosure, ← fun3.sum_comp, trace_eq_sum_ent3]
  refine sum_congr rfl fun a _ => ?_
  have hk : ∀ c, k3 (irrepWt hsi m) (irrepWt hsi m) (irrepWt hsi m) (b3 R m c) =
      (∏ p, (((rModelOf s si hsi m).K (fun3 c p) : Rˣ) : R)) • b3 R m c := fun c => by
    rw [b3_apply, Fin.prod_univ_three]
    change (irrepKp (s ^ 2) (si ^ 2) m (vb m c.1.1) ⊗ₜ[R] irrepKp (s ^ 2) (si ^ 2) m (vb m c.1.2)) ⊗ₜ[R] irrepKp (s ^ 2) (si ^ 2) m (vb m c.2) = _
    rw [kp_vb hsi, kp_vb hsi, kp_vb hsi, TensorProduct.smul_tmul_smul, TensorProduct.smul_tmul_smul]
    rfl
  rw [ent3_mul, sum_eq_single_of_mem a (mem_univ a) fun c _ hc => ?_]
  · rw [ent3_word, ent3, hk, b3_repr_smul, if_pos rfl]
  · rw [ent3, hk, b3_repr_smul, if_neg hc, zero_mul]

/-- The braid word `(σ₂⁻¹σ₁)³`. -/
def borWord : List (Fin 2 × Bool) := [(1, false), (0, true), (1, false), (0, true), (1, false), (0, true)]

theorem borSt_eq : borSt (irrepWt hsi m) (irrepWt hsi m) (irrepWt hsi m) = opW hsi m (1, false) * opW hsi m (0, true) := by
  rw [borSt, Rc_irrepWt, Rc_irrepWt_symm]; rfl

/-- **The quantum trace of three copies of `V_m` is the state sum of the closed braid.** -/
theorem borTr_eq_value : borTr (irrepWt hsi m) (irrepWt hsi m) (irrepWt hsi m) = value (rModelOf s si hsi m) (braidClosure borWord) := by
  rw [← trace_opW, borTr, borBr, borSt_eq]
  simp only [borWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  rfl

end QOU.Mass.QuantumSl2.FigureEightClosure
