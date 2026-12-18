import BraidKnotOctonion.QuantumSl2IrrepEnd
import BraidKnotOctonion.QuantumSl2RMatrixRing
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The `U_q(sl₂)` R-matrix and braiding `Ř` as endomorphisms of `V_{m+1} ⊗ V_{m'+1}`

Basis-free form of `rMatOf` (matrix-to-end strangler, Layer A).  Over a commutative ring `R`,
with `s` a unit with inverse `si` and `q = s²`:

* `cartanTheta`: the Cartan factor `Θ = s^{H⊗H}`, the endomorphism of `V ⊗ W` scaling
  `v_p ⊗ v_r` by `s^{(m−2p)(m'−2r)}` (built on the tensor weight basis with `Basis.constr`);
* `rMat = Θ · S`, where `S = Σ c_n Eⁿ ⊗ Fⁿ ∈ End V ⊗ End W` (`Alg.rSum`) acts on `V ⊗ W`
  through `Module.endTensorEndAlgHom` (`emb`);
* `rCheck = τ · R` with `τ = TensorProduct.comm`, the braiding on `V ⊗ V`.

## Results

* `rMat_E`, `rMat_F`, `rMat_Kp`, `rMat_Km`: `R Δ(X) = Δ^op(X) R` for every generator, when
  `s² − si²` and the `[k]!` (`k ≤ max m m'`) are units.
* `isUnit_cartanTheta`, `isUnit_rMat`, `isUnit_rCheck`: `Θ`, `R`, `Ř` are units of
  `Module.End R (V ⊗ W)` over any commutative ring (`S` is unipotent).

## Base ring (§7c)

`[CommRing R]`; no field, no fraction.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

variable {R : Type*} [CommRing R]

/-- Endomorphisms of the factors acting on `V ⊗ W`: `f ⊗ g ↦ f ⊗ g`. -/
noncomputable abbrev emb (m m' : ℕ) :
    Module.End R (V R m) ⊗[R] Module.End R (V R m') →ₐ[R] Module.End R (V R m ⊗[R] V R m') :=
  Module.endTensorEndAlgHom

@[simp] theorem emb_tmul_apply {m m' : ℕ} (f : Module.End R (V R m)) (g : Module.End R (V R m'))
    (x : V R m) (y : V R m') : emb m m' (f ⊗ₜ g) (x ⊗ₜ y) = f x ⊗ₜ g y := rfl

/-- The tensor weight basis `v_p ⊗ v_r` of `V ⊗ W`. -/
noncomputable def tbasis (m m' : ℕ) :
    Module.Basis (Fin (m + 1) × Fin (m' + 1)) R (V R m ⊗[R] V R m') :=
  (Pi.basisFun R (Fin (m + 1))).tensorProduct (Pi.basisFun R (Fin (m' + 1)))

theorem tbasis_apply (m m' : ℕ) (x : Fin (m + 1) × Fin (m' + 1)) :
    tbasis (R := R) m m' x = vb m x.1 ⊗ₜ vb m' x.2 := by
  rw [tbasis, Module.Basis.tensorProduct_apply', Pi.basisFun_apply, Pi.basisFun_apply]

/-- Endomorphisms of `V ⊗ W` agreeing on every `v_p ⊗ v_r` are equal. -/
theorem ext_tb {m m' : ℕ} {f g : Module.End R (V R m ⊗[R] V R m')}
    (h : ∀ p r, f (vb m p ⊗ₜ vb m' r) = g (vb m p ⊗ₜ vb m' r)) : f = g :=
  (tbasis m m').ext fun x => by rw [tbasis_apply]; exact h x.1 x.2

section Cartan

variable (s si : R) (hsi : s * si = 1)

/-- **The Cartan factor `Θ = s^{H⊗H}`** on `V_{m+1} ⊗ V_{m'+1}`. -/
noncomputable def cartanTheta (m m' : ℕ) : Module.End R (V R m ⊗[R] V R m') :=
  (tbasis m m').constr R fun x => zpowOf s si hsi (wt m x.1 * wt m' x.2) • tbasis m m' x

theorem cartanTheta_tb (m m' : ℕ) (p : Fin (m + 1)) (r : Fin (m' + 1)) :
    cartanTheta s si hsi m m' (vb m p ⊗ₜ vb m' r)
      = zpowOf s si hsi (wt m p * wt m' r) • (vb m p ⊗ₜ vb m' r) := by
  have h := (tbasis (R := R) m m').constr_basis R
    (fun x => zpowOf s si hsi (wt m x.1 * wt m' x.2) • tbasis (R := R) m m' x) (p, r)
  rw [tbasis_apply] at h
  exact h

/-- The `K` eigenvalue of `v_r` as an integer power of `s`. -/
private theorem kp_eq {m' : ℕ} (r : Fin (m' + 1)) :
    (s ^ 2) ^ (m' - (r : ℕ)) * (si ^ 2) ^ (r : ℕ) = zpowOf s si hsi (2 * wt m' r) :=
  irrepKpOf_diag_eq s si hsi (by omega)

private theorem km_eq {m' : ℕ} (r : Fin (m' + 1)) :
    (si ^ 2) ^ (m' - (r : ℕ)) * (s ^ 2) ^ (r : ℕ) = zpowOf s si hsi (-(2 * wt m' r)) :=
  irrepKmOf_diag_eq s si hsi (by omega)

private theorem zpowOf_mul_zpowOf (a b : ℤ) :
    zpowOf s si hsi a * zpowOf s si hsi b = zpowOf s si hsi (a + b) :=
  (zpowOf_add s si hsi a b).symm

/-- `wt m p = wt m (p + 1) + 2`. -/
private theorem wt_succ (m p : ℕ) : wt m p = wt m (p + 1) + 2 := by
  unfold wt; push_cast; ring

local notation "E" => irrepE (s ^ 2) (si ^ 2)
local notation "F" => irrepF (s ^ 2) (si ^ 2)
local notation "Kp" => irrepKp (s ^ 2) (si ^ 2)
local notation "Km" => irrepKm (s ^ 2) (si ^ 2)

/-- The four weight shifts of `s^{wt·wt}` along `E` and `F` in either factor. -/
private theorem uE {m m' : ℕ} (p : ℕ) (r : Fin (m' + 1)) :
    zpowOf s si hsi (wt m p * wt m' r)
      = zpowOf s si hsi (wt m (p + 1) * wt m' r) * ((s ^ 2) ^ (m' - (r : ℕ)) * (si ^ 2) ^ (r : ℕ)) := by
  rw [kp_eq s si hsi r, ← zpowOf_add]; congr 1; simp only [wt_succ m p]; ring

private theorem uF {m m' : ℕ} (p : ℕ) (r : Fin (m' + 1)) :
    zpowOf s si hsi (wt m (p + 1) * wt m' r)
      = zpowOf s si hsi (wt m p * wt m' r) * ((si ^ 2) ^ (m' - (r : ℕ)) * (s ^ 2) ^ (r : ℕ)) := by
  rw [km_eq s si hsi r, ← zpowOf_add]; congr 1; simp only [wt_succ m p]; ring

private theorem uE' {m m' : ℕ} (p : Fin (m + 1)) (r : ℕ) :
    zpowOf s si hsi (wt m p * wt m' r)
      = zpowOf s si hsi (wt m p * wt m' (r + 1)) * ((s ^ 2) ^ (m - (p : ℕ)) * (si ^ 2) ^ (p : ℕ)) := by
  rw [kp_eq s si hsi p, ← zpowOf_add]; congr 1; simp only [wt_succ m' r]; ring

private theorem uF' {m m' : ℕ} (p : Fin (m + 1)) (r : ℕ) :
    zpowOf s si hsi (wt m p * wt m' (r + 1))
      = zpowOf s si hsi (wt m p * wt m' r) * ((si ^ 2) ^ (m - (p : ℕ)) * (s ^ 2) ^ (p : ℕ)) := by
  rw [km_eq s si hsi p, ← zpowOf_add]; congr 1; simp only [wt_succ m' r]; ring

/-- **`Θ (E⊗1) = (E⊗K) Θ`.** -/
theorem cartanTheta_E_one (m m' : ℕ) :
    cartanTheta s si hsi m m' * emb m m' (E m ⊗ₜ 1)
      = emb m m' (E m ⊗ₜ Kp m') * cartanTheta s si hsi m m' := by
  refine ext_tb fun ⟨p, hp⟩ r => ?_
  cases p with
  | zero => simp only [Module.End.mul_apply, emb_tmul_apply, irrepE_vb_zero m ⟨0, hp⟩ rfl,
      cartanTheta_tb, LinearMap.map_smul, TensorProduct.zero_tmul, LinearMap.map_zero, smul_zero]
  | succ p =>
    simp only [Module.End.mul_apply, emb_tmul_apply, Module.End.one_apply, cartanTheta_tb,
      irrepE_vb_succ, irrepKp_vb, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
      LinearMap.map_smul, smul_smul]
    congr 1
    rw [uE s si hsi p r]; ring

/-- **`Θ (1⊗E) = (K⊗E) Θ`.** -/
theorem cartanTheta_one_E (m m' : ℕ) :
    cartanTheta s si hsi m m' * emb m m' (1 ⊗ₜ E m')
      = emb m m' (Kp m ⊗ₜ E m') * cartanTheta s si hsi m m' := by
  refine ext_tb fun p ⟨r, hr⟩ => ?_
  cases r with
  | zero => simp only [Module.End.mul_apply, emb_tmul_apply, irrepE_vb_zero m' ⟨0, hr⟩ rfl,
      cartanTheta_tb, LinearMap.map_smul, TensorProduct.tmul_zero, LinearMap.map_zero, smul_zero]
  | succ r =>
    simp only [Module.End.mul_apply, emb_tmul_apply, Module.End.one_apply, cartanTheta_tb,
      irrepE_vb_succ, irrepKp_vb, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
      LinearMap.map_smul, smul_smul]
    congr 1
    rw [uE' s si hsi p r]; ring

/-- **`Θ (F⊗1) = (F⊗K⁻¹) Θ`.** -/
theorem cartanTheta_F_one (m m' : ℕ) :
    cartanTheta s si hsi m m' * emb m m' (F m ⊗ₜ 1)
      = emb m m' (F m ⊗ₜ Km m') * cartanTheta s si hsi m m' := by
  refine ext_tb fun ⟨p, hp⟩ r => ?_
  simp only [Module.End.mul_apply, emb_tmul_apply, Module.End.one_apply, cartanTheta_tb,
    LinearMap.map_smul, irrepF_vb]
  split_ifs with h
  · simp only [irrepKm_vb, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
      LinearMap.map_smul, cartanTheta_tb, smul_smul]
    congr 1
    rw [uF s si hsi p r]; ring
  · simp only [TensorProduct.zero_tmul, LinearMap.map_zero, smul_zero]

/-- **`Θ (1⊗F) = (K⁻¹⊗F) Θ`.** -/
theorem cartanTheta_one_F (m m' : ℕ) :
    cartanTheta s si hsi m m' * emb m m' (1 ⊗ₜ F m')
      = emb m m' (Km m ⊗ₜ F m') * cartanTheta s si hsi m m' := by
  refine ext_tb fun p ⟨r, hr⟩ => ?_
  simp only [Module.End.mul_apply, emb_tmul_apply, Module.End.one_apply, cartanTheta_tb,
    LinearMap.map_smul, irrepF_vb]
  split_ifs with h
  · simp only [irrepKm_vb, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
      LinearMap.map_smul, cartanTheta_tb, smul_smul]
    congr 1
    rw [uF' s si hsi p r]; ring
  · simp only [TensorProduct.tmul_zero, LinearMap.map_zero, smul_zero]

/-- **`Θ (E⊗K⁻¹) = (E⊗1) Θ`.** -/
theorem cartanTheta_E_Km (m m' : ℕ) :
    cartanTheta s si hsi m m' * emb m m' (E m ⊗ₜ Km m')
      = emb m m' (E m ⊗ₜ 1) * cartanTheta s si hsi m m' := by
  refine ext_tb fun ⟨p, hp⟩ r => ?_
  cases p with
  | zero => simp only [Module.End.mul_apply, emb_tmul_apply, irrepE_vb_zero m ⟨0, hp⟩ rfl,
      cartanTheta_tb, LinearMap.map_smul, TensorProduct.zero_tmul, LinearMap.map_zero, smul_zero]
  | succ p =>
    simp only [Module.End.mul_apply, emb_tmul_apply, Module.End.one_apply, cartanTheta_tb,
      irrepE_vb_succ, irrepKm_vb, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
      LinearMap.map_smul, smul_smul]
    congr 1
    rw [uF s si hsi p r]; ring

/-- **`Θ (K⊗F) = (1⊗F) Θ`.** -/
theorem cartanTheta_Kp_F (m m' : ℕ) :
    cartanTheta s si hsi m m' * emb m m' (Kp m ⊗ₜ F m')
      = emb m m' (1 ⊗ₜ F m') * cartanTheta s si hsi m m' := by
  refine ext_tb fun p ⟨r, hr⟩ => ?_
  simp only [Module.End.mul_apply, emb_tmul_apply, Module.End.one_apply, cartanTheta_tb,
    LinearMap.map_smul, irrepF_vb, irrepKp_vb]
  split_ifs with h
  · simp only [← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
      LinearMap.map_smul, cartanTheta_tb, smul_smul]
    congr 1
    rw [uE' s si hsi p r]; ring
  · simp only [TensorProduct.tmul_zero, LinearMap.map_zero, smul_zero]

/-- `Θ` commutes with `K^{±1} ⊗ K^{±1}` (all four are diagonal on the weight basis). -/
theorem cartanTheta_comm_K (m m' : ℕ) (a : Module.End R (V R m)) (b : Module.End R (V R m'))
    (ca : Fin (m + 1) → R) (cb : Fin (m' + 1) → R) (ha : ∀ p, a (vb m p) = ca p • vb m p)
    (hb : ∀ r, b (vb m' r) = cb r • vb m' r) :
    cartanTheta s si hsi m m' * emb m m' (a ⊗ₜ b) = emb m m' (a ⊗ₜ b) * cartanTheta s si hsi m m' :=
  ext_tb fun p r => by
    simp only [Module.End.mul_apply, emb_tmul_apply, cartanTheta_tb, LinearMap.map_smul, ha, hb,
      ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_smul]
    rw [mul_comm]

/-- **`Θ` is a unit**: its inverse scales by `s^{−(m−2p)(m'−2r)}`. -/
theorem isUnit_cartanTheta (m m' : ℕ) : IsUnit (cartanTheta s si hsi m m') := by
  let T' : Module.End R (V R m ⊗[R] V R m') :=
    (tbasis m m').constr R fun x => zpowOf s si hsi (-(wt m x.1 * wt m' x.2)) • tbasis m m' x
  have hT' : ∀ p r, T' (vb m p ⊗ₜ vb m' r)
      = zpowOf s si hsi (-(wt m p * wt m' r)) • (vb m p ⊗ₜ vb m' r) := fun p r => by
    have h := (tbasis (R := R) m m').constr_basis R
      (fun x => zpowOf s si hsi (-(wt m x.1 * wt m' x.2)) • tbasis (R := R) m m' x) (p, r)
    rw [tbasis_apply] at h
    exact h
  have h1 : cartanTheta s si hsi m m' * T' = 1 := ext_tb fun p r => by
    rw [Module.End.mul_apply, hT', LinearMap.map_smul, cartanTheta_tb, smul_smul, zpowOf_mul_zpowOf,
      neg_add_cancel, Module.End.one_apply]
    simp [zpowOf]
  have h2 : T' * cartanTheta s si hsi m m' = 1 := ext_tb fun p r => by
    rw [Module.End.mul_apply, cartanTheta_tb, LinearMap.map_smul, hT', smul_smul, zpowOf_mul_zpowOf,
      add_neg_cancel, Module.End.one_apply]
    simp [zpowOf]
  exact ⟨⟨_, T', h1, h2⟩, rfl⟩

end Cartan

/-! ### The R-matrix -/

section RMatrix

variable (s si : R) (hsi : s * si = 1)

local notation "E" => irrepE (s ^ 2) (si ^ 2)
local notation "F" => irrepF (s ^ 2) (si ^ 2)
local notation "Kp" => irrepKp (s ^ 2) (si ^ 2)
local notation "Km" => irrepKm (s ^ 2) (si ^ 2)

/-- **The `U_q(sl₂)` R-matrix `R = Θ S`** on `V_{m+1} ⊗ V_{m'+1}`, over a commutative ring. -/
noncomputable def rMat (m m' : ℕ) : Module.End R (V R m ⊗[R] V R m') :=
  cartanTheta s si hsi m m' * emb m m' (rSum s si (E m) (F m') (rOrder m m'))

private theorem hqi2 (hsi : s * si = 1) : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]

variable {s si}

/-- **`R Δ(E) = Δ^op(E) R`** over a commutative ring. -/
theorem rMat_E (hu : IsUnit (s ^ 2 - si ^ 2)) (m m' : ℕ)
    (hint : ∀ k < rOrder m m', IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rMat s si hsi m m' * emb m m' (E m ⊗ₜ Kp m' + 1 ⊗ₜ E m')
      = emb m m' (Kp m ⊗ₜ E m' + E m ⊗ₜ 1) * rMat s si hsi m m' := by
  have hqi := hqi2 s si hsi
  have hE : (irrepEnd hqi m).E ^ (rOrder m m' + 1) = 0 :=
    pow_eq_zero_of_le (by unfold rOrder; omega) (irrepE_pow_nil m)
  have h := RepIn.rSum_E hsi hu (irrepEnd hqi m) (irrepEnd hqi m') (rOrder m m') hE hint
  unfold rMat
  rw [mul_assoc, ← map_mul]
  erw [h]
  rw [map_mul, ← mul_assoc, map_add, mul_add]
  erw [cartanTheta_one_E s si hsi, cartanTheta_E_Km s si hsi]
  rw [← add_mul, mul_assoc, ← map_add]
  rfl

/-- **`R Δ(F) = Δ^op(F) R`** over a commutative ring. -/
theorem rMat_F (hu : IsUnit (s ^ 2 - si ^ 2)) (m m' : ℕ)
    (hint : ∀ k < rOrder m m', IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rMat s si hsi m m' * emb m m' (Km m ⊗ₜ F m' + F m ⊗ₜ 1)
      = emb m m' (1 ⊗ₜ F m' + F m ⊗ₜ Km m') * rMat s si hsi m m' := by
  have hqi := hqi2 s si hsi
  have hF : (irrepEnd hqi m').F ^ (rOrder m m' + 1) = 0 :=
    pow_eq_zero_of_le (by unfold rOrder; omega) (irrepF_pow_nil m')
  have h := RepIn.rSum_F hsi hu (irrepEnd hqi m) (irrepEnd hqi m') (rOrder m m') hF hint
  unfold rMat
  rw [mul_assoc, ← map_mul]
  erw [h]
  rw [map_mul, ← mul_assoc, map_add, mul_add]
  erw [cartanTheta_F_one s si hsi, cartanTheta_Kp_F s si hsi]
  rw [← add_mul, mul_assoc, ← map_add, add_comm (F m ⊗ₜ[R] Km m') (1 ⊗ₜ[R] F m')]
  rfl

/-- **`R` commutes with `Δ(K) = K⊗K`.** -/
theorem rMat_Kp (m m' : ℕ) :
    rMat s si hsi m m' * emb m m' (Kp m ⊗ₜ Kp m') = emb m m' (Kp m ⊗ₜ Kp m') * rMat s si hsi m m' := by
  have hqi := hqi2 s si hsi
  have h := RepIn.rSum_Kp hsi (irrepEnd hqi m) (irrepEnd hqi m') (rOrder m m')
  unfold rMat
  rw [mul_assoc, ← map_mul]
  erw [h]
  rw [map_mul, ← mul_assoc, ← mul_assoc]
  congr 1
  exact cartanTheta_comm_K s si hsi m m' _ _ _ _ (irrepKp_vb m) (irrepKp_vb m')

/-- **`R` commutes with `Δ(K⁻¹) = K⁻¹⊗K⁻¹`.** -/
theorem rMat_Km (m m' : ℕ) :
    rMat s si hsi m m' * emb m m' (Km m ⊗ₜ Km m') = emb m m' (Km m ⊗ₜ Km m') * rMat s si hsi m m' := by
  have hqi := hqi2 s si hsi
  have h := RepIn.rSum_Km hsi (irrepEnd hqi m) (irrepEnd hqi m') (rOrder m m')
  unfold rMat
  rw [mul_assoc, ← map_mul]
  erw [h]
  rw [map_mul, ← mul_assoc, ← mul_assoc]
  congr 1
  exact cartanTheta_comm_K s si hsi m m' _ _ _ _ (irrepKm_vb m) (irrepKm_vb m')

variable (s si)

/-- **`R` is a unit** of `Module.End R (V ⊗ W)` over any commutative ring. -/
theorem isUnit_rMat (m m' : ℕ) : IsUnit (rMat s si hsi m m') :=
  (isUnit_cartanTheta s si hsi m m').mul
    ((RepIn.isUnit_rSum s si _ _ _ (pow_eq_zero_of_le (by unfold rOrder; omega)
      (irrepE_pow_nil (q := s ^ 2) (qi := si ^ 2) m))).map (emb (R := R) m m').toMonoidHom)

/-- The flip `τ : V ⊗ W → W ⊗ V`. -/
noncomputable abbrev flip (m m' : ℕ) : V R m ⊗[R] V R m' →ₗ[R] V R m' ⊗[R] V R m :=
  (TensorProduct.comm R (V R m) (V R m')).toLinearMap

/-- **The braiding `Ř = τ R`** on `V_{d+1} ⊗ V_{d+1}`. -/
noncomputable def rCheck (d : ℕ) : Module.End R (V R d ⊗[R] V R d) :=
  flip d d * rMat s si hsi d d

theorem isUnit_flip (d : ℕ) : IsUnit (flip (R := R) d d : Module.End R (V R d ⊗[R] V R d)) :=
  ⟨⟨_, flip d d, by ext x y; rfl, by ext x y; rfl⟩, rfl⟩

/-- **`Ř` is a unit** over any commutative ring. -/
theorem isUnit_rCheck (d : ℕ) : IsUnit (rCheck s si hsi d) :=
  (isUnit_flip d).mul (isUnit_rMat s si hsi d d)

end RMatrix

end QOU.Mass.QuantumSl2.Alg
