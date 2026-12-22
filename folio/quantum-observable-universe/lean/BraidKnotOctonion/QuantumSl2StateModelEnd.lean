import BraidKnotOctonion.QuantumSl2HexagonEnd

/-!
# The coloured state-sum weights of `Ř`, read on the weight basis, over a commutative ring

The link-diagram state sum needs the coefficients of `Ř` and `Ř⁻¹` on the weight basis
`v_a ⊗ v_b` of `V ⊗ V`.  They are read here through `Basis.repr` (`ent`), so every identity
between them comes from an identity of endomorphisms:

* `ent_mul`: the coefficient of a product is the sum over the middle index;
* `rCheck_r2par`, `rCheck_r2par'`: `Ř Ř⁻¹ = Ř⁻¹ Ř = 1` in coefficients (second Reidemeister move,
  parallel strands);
* `rCheck_r3`: the braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` (`QuantumSl2HexagonEnd`) in coefficients
  (third Reidemeister move).

## Base ring (§7c)

`[CommRing R]`; `Ř⁻¹` is `Ring.inverse Ř`, a two-sided inverse since `Ř` is a unit.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1000000

variable {R : Type*} [CommRing R]

/-! ### Coefficients on the weight basis -/

section Ent

variable {m : ℕ}

/-- The coefficient of `v_i` in `f v_j`, `i, j` pairs of weights. -/
noncomputable def ent (f : Module.End R (V R m ⊗[R] V R m)) (i j : Fin (m + 1) × Fin (m + 1)) : R :=
  (tbasis m m).repr (f (tbasis m m j)) i

theorem ent_mul (f g : Module.End R (V R m ⊗[R] V R m)) (i j : Fin (m + 1) × Fin (m + 1)) :
    ent (f * g) i j = ∑ k, ent f i k * ent g k j := by
  unfold ent
  have h := (tbasis m m).sum_repr (g (tbasis m m j))
  rw [Module.End.mul_apply]
  conv_lhs => rw [← h]
  simp only [map_sum, LinearMap.map_smul, LinearEquiv.map_smul, Finsupp.coe_finset_sum,
    Finset.sum_apply, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

theorem ent_one (i j : Fin (m + 1) × Fin (m + 1)) :
    ent (1 : Module.End R (V R m ⊗[R] V R m)) i j = if i = j then 1 else 0 := by
  unfold ent
  rw [Module.End.one_apply, (tbasis m m).repr_self, Finsupp.single_apply]
  exact if_congr eq_comm rfl rfl

/-- The coefficient of `(v_a ⊗ v_b) ⊗ v_c` in `f ((v_{a'} ⊗ v_{b'}) ⊗ v_{c'})`. -/
noncomputable def ent3 (f : Module.End R (V3 R m))
    (i j : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) : R :=
  (tbasis3 m).repr (f (tbasis3 m j)) i

theorem ent3_mul (f g : Module.End R (V3 R m)) (i j) :
    ent3 (f * g) i j = ∑ k, ent3 f i k * ent3 g k j := by
  unfold ent3
  have h := (tbasis3 m).sum_repr (g (tbasis3 m j))
  rw [Module.End.mul_apply]
  conv_lhs => rw [← h]
  simp only [map_sum, LinearMap.map_smul, LinearEquiv.map_smul, Finsupp.coe_finset_sum,
    Finset.sum_apply, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

theorem tbasis_repr_tmul (x y : V R m) (i : Fin (m + 1) × Fin (m + 1)) :
    (tbasis m m).repr (x ⊗ₜ y) i = x i.1 * y i.2 := by
  obtain ⟨i1, i2⟩ := i
  rw [tbasis, Module.Basis.tensorProduct_repr_tmul_apply, smul_eq_mul, Pi.basisFun_repr,
    Pi.basisFun_repr, mul_comm]

theorem tbasis3_repr_tmul (w : V R m ⊗[R] V R m) (z : V R m)
    (i : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    (tbasis3 m).repr (w ⊗ₜ z) i = (tbasis m m).repr w i.1 * z i.2 := by
  obtain ⟨i1, i2⟩ := i
  rw [tbasis3, Module.Basis.tensorProduct_repr_tmul_apply, smul_eq_mul, Pi.basisFun_repr,
    mul_comm]

theorem tbasis3_repr_assoc (x : V R m) (w : V R m ⊗[R] V R m)
    (i : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    (tbasis3 m).repr ((assocV m).symm (x ⊗ₜ w)) i = x i.1.1 * (tbasis m m).repr w (i.1.2, i.2) := by
  induction w using TensorProduct.induction_on with
  | zero => simp only [TensorProduct.tmul_zero, LinearEquiv.map_zero, Finsupp.coe_zero,
      Pi.zero_apply, mul_zero]
  | tmul y z =>
    rw [show (assocV m).symm (x ⊗ₜ (y ⊗ₜ z)) = (x ⊗ₜ y) ⊗ₜ z from rfl, tbasis3_repr_tmul,
      tbasis_repr_tmul, tbasis_repr_tmul, mul_assoc]
  | add u v hu hv =>
    simp only [TensorProduct.tmul_add, LinearEquiv.map_add, Finsupp.coe_add, Pi.add_apply, hu, hv,
      mul_add]

theorem vb_apply (j c : Fin (m + 1)) : (vb m j : V R m) c = if c = j then 1 else 0 := by
  rw [vb, Pi.single_apply]

theorem ent3_leg12 (f : Module.End R (V R m ⊗[R] V R m)) (a b c a' b' c' : Fin (m + 1)) :
    ent3 (leg12 m f) ((a, b), c) ((a', b'), c')
      = ent f (a, b) (a', b') * if c = c' then 1 else 0 := by
  unfold ent3 ent
  rw [tbasis3_apply, leg12_apply, tbasis3_repr_tmul, tbasis_apply, vb_apply]

theorem ent3_leg23 (f : Module.End R (V R m ⊗[R] V R m)) (a b c a' b' c' : Fin (m + 1)) :
    ent3 (leg23 m f) ((a, b), c) ((a', b'), c')
      = (if a = a' then 1 else 0) * ent f (b, c) (b', c') := by
  unfold ent3 ent
  rw [tbasis3_apply, leg23_apply, tbasis3_repr_assoc, tbasis_apply, vb_apply]

/-- Coefficients of `(f ⊗ 1)(1 ⊗ g)(h ⊗ 1)`. -/
theorem ent3_121 (f g h : Module.End R (V R m ⊗[R] V R m)) (a₀ b₀ c₀ c₂ b₂ a₂ : Fin (m + 1)) :
    ent3 (leg12 m f * leg23 m g * leg12 m h) ((a₀, b₀), c₀) ((c₂, b₂), a₂)
      = ∑ i, ∑ j, ∑ k, ent f (a₀, b₀) (j, i) * ent g (i, c₀) (k, a₂) * ent h (j, k) (c₂, b₂) := by
  simp only [ent3_mul, Fintype.sum_prod_type, ent3_leg12, ent3_leg23, Finset.sum_mul,
    Finset.mul_sum, mul_ite, ite_mul, mul_one, one_mul, mul_zero, zero_mul,
    Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have hc : ∀ x x₁ : Fin (m + 1), (∑ x₂, ∑ x₃, ∑ x₄, if x₂ = a₂ then
      if x₃ = x then ent f (a₀, b₀) (x₃, x₄) * ent g (x₄, c₀) (x₁, x₂) * ent h (x, x₁) (c₂, b₂)
        else 0 else 0) = ∑ x₄, ent f (a₀, b₀) (x, x₄) * ent g (x₄, c₀) (x₁, a₂) * ent h (x, x₁) (c₂, b₂) := by
    intro x x₁
    rw [Fintype.sum_eq_single a₂ (fun y hy => Finset.sum_eq_zero fun _ _ =>
      Finset.sum_eq_zero fun _ _ => if_neg hy)]
    rw [Fintype.sum_eq_single x (fun y hy => Finset.sum_eq_zero fun _ _ => by
      rw [if_pos rfl, if_neg hy])]
    simp only [if_true]
  simp only [hc]
  conv_rhs => rw [Finset.sum_comm]; enter [2, j]; rw [Finset.sum_comm]

/-- Coefficients of `(1 ⊗ f)(g ⊗ 1)(1 ⊗ h)`. -/
theorem ent3_212 (f g h : Module.End R (V R m ⊗[R] V R m)) (a₀ b₀ c₀ c₂ b₂ a₂ : Fin (m + 1)) :
    ent3 (leg23 m f * leg12 m g * leg23 m h) ((a₀, b₀), c₀) ((c₂, b₂), a₂)
      = ∑ i, ∑ j, ∑ k, ent f (b₀, c₀) (k, j) * ent g (a₀, k) (c₂, i) * ent h (i, j) (b₂, a₂) := by
  simp only [ent3_mul, Fintype.sum_prod_type, ent3_leg12, ent3_leg23, Finset.sum_mul,
    Finset.mul_sum, mul_ite, ite_mul, mul_one, one_mul, mul_zero, zero_mul,
    Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Fintype.sum_eq_single c₂ (fun y hy => by simp [hy])]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [Fintype.sum_eq_single a₀ (fun y hy => by simp [Ne.symm hy])]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Fintype.sum_eq_single j (fun y hy => by simp [hy])]
  simp only [if_true]

end Ent

/-! ### The coefficients of `Ř` -/

section RCheck

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- **Second Reidemeister move, parallel strands**: `Ř Ř⁻¹ = 1` in coefficients. -/
theorem rCheck_r2par (i j : Fin (m + 1) × Fin (m + 1)) :
    ∑ k, ent Ř i k * ent (Ring.inverse Ř) k j = if i = j then 1 else 0 := by
  rw [← ent_mul, Ring.mul_inverse_cancel _ (isUnit_rCheck s si hsi m), ent_one]

/-- `Ř⁻¹ Ř = 1` in coefficients. -/
theorem rCheck_r2par' (i j : Fin (m + 1) × Fin (m + 1)) :
    ∑ k, ent (Ring.inverse Ř) i k * ent Ř k j = if i = j then 1 else 0 := by
  rw [← ent_mul, Ring.inverse_mul_cancel _ (isUnit_rCheck s si hsi m), ent_one]

/-- **Third Reidemeister move**: the braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` in coefficients. -/
theorem rCheck_r3 (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m))) (a₀ a₂ b₀ b₂ c₀ c₂ : Fin (m + 1)) :
    ∑ i, ∑ j, ∑ k, ent Ř (a₀, b₀) (j, i) * ent Ř (i, c₀) (k, a₂) * ent Ř (j, k) (c₂, b₂)
      = ∑ i, ∑ j, ∑ k, ent Ř (b₀, c₀) (k, j) * ent Ř (a₀, k) (c₂, i) * ent Ř (i, j) (b₂, a₂) := by
  rw [← ent3_121, ← ent3_212, rCheck_braid hsi m hu hfact]

/-- The `K`-weight `s^{2 wt r}` of `v_r`, as a unit. -/
noncomputable def kU (r : Fin (m + 1)) : Rˣ := Units.mkOfMulEqOne s si hsi ^ (2 * wt m r)

/-- Weight of a pair. -/
noncomputable def kU2 (i : Fin (m + 1) × Fin (m + 1)) : Rˣ := kU hsi m i.1 * kU hsi m i.2

theorem kp_vb (r : Fin (m + 1)) :
    irrepKp (s ^ 2) (si ^ 2) m (vb m r) = ((kU hsi m r : Rˣ) : R) • vb m r := by
  rw [irrepKp_vb]
  congr 1
  exact irrepKpOf_diag_eq s si hsi (by omega)

/-- The diagonal operator `K ⊗ K` on `V ⊗ V`. -/
noncomputable abbrev kk (s si : R) (m : ℕ) : Module.End R (V R m ⊗[R] V R m) :=
  emb m m (irrepKp (s ^ 2) (si ^ 2) m ⊗ₜ irrepKp (s ^ 2) (si ^ 2) m)

theorem ent_kk (i j : Fin (m + 1) × Fin (m + 1)) :
    ent (kk s si m) i j = if i = j then ((kU2 hsi m j : Rˣ) : R) else 0 := by
  unfold ent
  rw [tbasis_apply, emb_tmul_apply, kp_vb, kp_vb, ← TensorProduct.smul_tmul',
    TensorProduct.tmul_smul, smul_smul, ← tbasis_apply, LinearEquiv.map_smul,
    (tbasis m m).repr_self, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, kU2,
    Units.val_mul]
  by_cases h : i = j
  · rw [if_pos h.symm, if_pos h, mul_one]
  · rw [if_neg (Ne.symm h), if_neg h, mul_zero]

/-- An operator commuting with `K ⊗ K` conserves the weight in coefficients. -/
theorem ent_weight {f : Module.End R (V R m ⊗[R] V R m)} (hf : f * kk s si m = kk s si m * f)
    (i j : Fin (m + 1) × Fin (m + 1)) :
    ((kU2 hsi m i : Rˣ) : R) * ent f i j = ent f i j * ((kU2 hsi m j : Rˣ) : R) := by
  have h := congrArg (fun g => ent g i j) hf
  simp only [ent_mul, ent_kk hsi m, mul_ite, ite_mul, mul_zero, zero_mul, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true] at h
  exact h.symm

/-- `μ X = X ν` for units `μ, ν` of a commutative ring gives `μ^t X = X ν^t` for all `t : ℤ`. -/
theorem units_zpow_semiconj {μ ν : Rˣ} {X : R} (h : (μ : R) * X = X * ν) (t : ℤ) :
    ((μ ^ t : Rˣ) : R) * X = X * ((ν ^ t : Rˣ) : R) := by
  have hinv : ((μ⁻¹ : Rˣ) : R) * X = X * ((ν⁻¹ : Rˣ) : R) := by
    calc ((μ⁻¹ : Rˣ) : R) * X = ((μ⁻¹ : Rˣ) : R) * (X * ν) * ((ν⁻¹ : Rˣ) : R) := by
          rw [mul_assoc, mul_assoc, Units.mul_inv, mul_one]
      _ = ((μ⁻¹ : Rˣ) : R) * (μ * X) * ((ν⁻¹ : Rˣ) : R) := by rw [h]
      _ = X * ((ν⁻¹ : Rˣ) : R) := by rw [← mul_assoc, Units.inv_mul, one_mul]
  induction t using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Units.val_mul, Units.val_mul, mul_assoc, h, ← mul_assoc, ih,
      mul_assoc]
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Units.val_mul, Units.val_mul, mul_assoc, hinv, ← mul_assoc,
      ih, mul_assoc]

theorem rCheck_kk : Ř * kk s si m = kk s si m * Ř := by
  unfold rCheck
  rw [mul_assoc, rMat_Kp hsi m m, ← mul_assoc, ← mul_assoc]
  congr 1
  exact ext_tb fun _ _ => rfl

theorem rCheckInv_kk : Ring.inverse Ř * kk s si m = kk s si m * Ring.inverse Ř := by
  have hu := isUnit_rCheck s si hsi m
  calc Ring.inverse Ř * kk s si m = Ring.inverse Ř * kk s si m * (Ř * Ring.inverse Ř) := by
        rw [Ring.mul_inverse_cancel _ hu, mul_one]
    _ = Ring.inverse Ř * (kk s si m * Ř) * Ring.inverse Ř := by simp only [mul_assoc]
    _ = Ring.inverse Ř * (Ř * kk s si m) * Ring.inverse Ř := by rw [rCheck_kk]
    _ = kk s si m * Ring.inverse Ř := by
        rw [← mul_assoc (Ring.inverse Ř), Ring.inverse_mul_cancel _ hu, one_mul]

/-- **Slide**: the coefficients of `Ř` and `Ř⁻¹` conserve the weight, to every power. -/
theorem rCheck_slide (b : Bool) (t : ℤ) (i j : Fin (m + 1) × Fin (m + 1)) :
    ((kU2 hsi m i ^ t : Rˣ) : R) * ent (if b then Ř else Ring.inverse Ř) i j
      = ent (if b then Ř else Ring.inverse Ř) i j * ((kU2 hsi m j ^ t : Rˣ) : R) := by
  refine units_zpow_semiconj (ent_weight hsi m ?_ i j) t
  cases b
  · exact rCheckInv_kk hsi m
  · exact rCheck_kk hsi m

end RCheck

end QOU.Mass.QuantumSl2.Alg
