import BraidKnotOctonion.QuantumSl2DecompositionEnd
import Mathlib.LinearAlgebra.Pi
import Mathlib.RingTheory.OrzechProperty

/-!
# `U_q(sl₂)` Clebsch–Gordan over a commutative ring: `V_{n+2} ⊗ V_2 ≅ V_{n+3} ⊕ V_{n+1}`

On the `Module.End` chain (`QuantumSl2IrrepEnd`, unbalanced weight basis
`E v_j = [m−j+1] v_{j−1}`, `F v_j = [j+1] v_{j+1}`, `K v_j = q^{m−j} qi^j v_j`), with
`x_a = v_a ⊗ u₀`, `y_a = v_a ⊗ u₁` in `V_{n+2} ⊗ V_2`:

* the top summand `V_{n+3}` is spanned by `w_0 = x_0`, `w_{k+1} = x_{k+1} + qi^{n+1−k} y_k`
  (`colL`), and the bottom summand `V_{n+1}` by `z_k = [k+1] x_{k+1} − q^{k+1}[n+1−k] y_k`
  (`colR`); no division is needed;
* `cgMap : V_{n+3} ⊕ V_{n+1} → V_{n+2} ⊗ V_2` intertwines `Δ(E), Δ(F), Δ(K^{±1})`
  (`cgMap_E`, `cgMap_F`, `cgMap_Kp`, `cgMap_Km`; packaged as `cgMap_intertwines` with the
  coproduct `RepIn.tensor` and the direct sum `RepIn.sum`);
* when `[n+2]` is a unit, `cgInv` is a right inverse (`cgMap_cgInv`, from
  `[a+b] = q^a [b] + qi^b [a]`, `qintOf_add'`), and Orzech's theorem (a surjective map between free
  modules of the same finite rank is injective) makes `cgMap` an isomorphism (`cgEquiv`), with
  `cgInv` its two-sided inverse (`cgInv_cgMap`).

The case `n = 0` is `V_2 ⊗ V_2 ≅ V_3 ⊕ V_1`. This replaces the field `Matrix` files
`QuantumSl2Irreps` and `QuantumSl2CGGeneral`: the only hypotheses are `q · qi = 1` and, for the
inverse, that `[n+2]` is a unit.

-- Ref: [kassel1995] Kassel, "Quantum Groups", VII.7 (Clebsch–Gordan for `U_q(sl₂)`)
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

/-! ### Direct sums of representation data -/

section SumRep

variable {R : Type*} [CommRing R] {q qi : R} {M N : Type*} [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N]

/-- **The direct sum** of representation data on `M` and on `N`, acting on `M × N`. -/
def RepIn.sum (ρ : RepIn q qi (Module.End R M)) (σ : RepIn q qi (Module.End R N)) :
    RepIn q qi (Module.End R (M × N)) where
  E := ρ.E.prodMap σ.E
  F := ρ.F.prodMap σ.F
  Kp := ρ.Kp.prodMap σ.Kp
  Km := ρ.Km.prodMap σ.Km
  Kp_Km := by rw [LinearMap.prodMap_mul, ρ.Kp_Km, σ.Kp_Km, LinearMap.prodMap_one]
  Km_Kp := by rw [LinearMap.prodMap_mul, ρ.Km_Kp, σ.Km_Kp, LinearMap.prodMap_one]
  KE := by rw [LinearMap.prodMap_mul, LinearMap.prodMap_mul, ρ.KE, σ.KE, LinearMap.prodMap_smul]
  KF := by rw [LinearMap.prodMap_mul, LinearMap.prodMap_mul, ρ.KF, σ.KF, LinearMap.prodMap_smul]
  EF := by
    refine LinearMap.ext fun x => Prod.ext ?_ ?_
    · have h := LinearMap.congr_fun ρ.EF x.1
      simpa [LinearMap.prodMap_apply] using h
    · have h := LinearMap.congr_fun σ.EF x.2
      simpa [LinearMap.prodMap_apply] using h

end SumRep

/-! ### The tensor product `V_{n+2} ⊗ V_2` -/

section CG

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) (n : ℕ)

/-- `x_a = v_a ⊗ u₀`. -/
noncomputable abbrev xv (n a : ℕ) : V R (n + 1) ⊗[R] V R 1 := vbN (n + 1) a ⊗ₜ vbN 1 0

/-- `y_a = v_a ⊗ u₁`. -/
noncomputable abbrev yv (n a : ℕ) : V R (n + 1) ⊗[R] V R 1 := vbN (n + 1) a ⊗ₜ vbN 1 1

variable (q qi)

/-- `Δ(E)` on `V_{n+2} ⊗ V_2`. -/
noncomputable abbrev tE : Module.End R (V R (n + 1) ⊗[R] V R 1) :=
  emb (n + 1) 1 (irrepE q qi (n + 1) ⊗ₜ irrepKp q qi 1 + 1 ⊗ₜ irrepE q qi 1)

/-- `Δ(F)` on `V_{n+2} ⊗ V_2`. -/
noncomputable abbrev tF : Module.End R (V R (n + 1) ⊗[R] V R 1) :=
  emb (n + 1) 1 (irrepF q qi (n + 1) ⊗ₜ 1 + irrepKm q qi (n + 1) ⊗ₜ irrepF q qi 1)

/-- `Δ(K)` on `V_{n+2} ⊗ V_2`. -/
noncomputable abbrev tKp : Module.End R (V R (n + 1) ⊗[R] V R 1) :=
  emb (n + 1) 1 (irrepKp q qi (n + 1) ⊗ₜ irrepKp q qi 1)

/-- `Δ(K⁻¹)` on `V_{n+2} ⊗ V_2`. -/
noncomputable abbrev tKm : Module.End R (V R (n + 1) ⊗[R] V R 1) :=
  emb (n + 1) 1 (irrepKm q qi (n + 1) ⊗ₜ irrepKm q qi 1)

variable {q qi}

theorem tE_tmul (x : V R (n + 1)) (y : V R 1) :
    tE q qi n (x ⊗ₜ y) = irrepE q qi (n + 1) x ⊗ₜ irrepKp q qi 1 y + x ⊗ₜ irrepE q qi 1 y := by
  have e : emb (n + 1) 1 (irrepE q qi (n + 1) ⊗ₜ irrepKp q qi 1
      + (1 : Module.End R (V R (n + 1))) ⊗ₜ irrepE q qi 1)
      = emb (n + 1) 1 (irrepE q qi (n + 1) ⊗ₜ irrepKp q qi 1)
        + emb (n + 1) 1 (1 ⊗ₜ irrepE q qi 1) := (emb (n + 1) 1).toRingHom.map_add _ _
  rw [tE, e, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply, Module.End.one_apply]

theorem tF_tmul (x : V R (n + 1)) (y : V R 1) :
    tF q qi n (x ⊗ₜ y) = irrepF q qi (n + 1) x ⊗ₜ y + irrepKm q qi (n + 1) x ⊗ₜ irrepF q qi 1 y := by
  have e : emb (n + 1) 1 (irrepF q qi (n + 1) ⊗ₜ (1 : Module.End R (V R 1))
      + irrepKm q qi (n + 1) ⊗ₜ irrepF q qi 1)
      = emb (n + 1) 1 (irrepF q qi (n + 1) ⊗ₜ 1)
        + emb (n + 1) 1 (irrepKm q qi (n + 1) ⊗ₜ irrepF q qi 1) :=
    (emb (n + 1) 1).toRingHom.map_add _ _
  rw [tF, e, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply, Module.End.one_apply]

/-! The fundamental `V_2`. -/

theorem E1_u0 : irrepE q qi 1 (vbN 1 0) = (0 : V R 1) := irrepE_vbN_zero q qi 1

theorem E1_u1 : irrepE q qi 1 (vbN 1 1) = (vbN 1 0 : V R 1) := by
  rw [irrepE_vbN, Nat.sub_zero, qintOf_one, one_smul]

theorem F1_u0 : irrepF q qi 1 (vbN 1 0) = (vbN 1 1 : V R 1) := by
  rw [irrepF_vbN, zero_add, qintOf_one, one_smul]

theorem F1_u1 : irrepF q qi 1 (vbN 1 1) = (0 : V R 1) := by
  rw [irrepF_vbN, vbN_of_lt 1 (by omega), smul_zero]

theorem Kp1_u0 : irrepKp q qi 1 (vbN 1 0) = q • (vbN 1 0 : V R 1) := by
  rw [irrepKp_vbN]; simp

theorem Kp1_u1 : irrepKp q qi 1 (vbN 1 1) = qi • (vbN 1 1 : V R 1) := by
  rw [irrepKp_vbN]; simp

theorem Km1_u0 : irrepKm q qi 1 (vbN 1 0) = qi • (vbN 1 0 : V R 1) := by
  rw [irrepKm_vbN]; simp

theorem Km1_u1 : irrepKm q qi 1 (vbN 1 1) = q • (vbN 1 1 : V R 1) := by
  rw [irrepKm_vbN]; simp

/-! The action on `x_a`, `y_a`. -/

theorem tE_x_zero : tE q qi n (xv n 0) = (0 : V R (n + 1) ⊗[R] V R 1) := by
  rw [tE_tmul, irrepE_vbN_zero, E1_u0, TensorProduct.zero_tmul, TensorProduct.tmul_zero, add_zero]

theorem tE_x_succ (a : ℕ) :
    tE q qi n (xv n (a + 1)) = (q * qintOf q qi (n + 1 - a)) • (xv n a : V R (n + 1) ⊗[R] V R 1) := by
  rw [tE_tmul, irrepE_vbN, E1_u0, Kp1_u0, TensorProduct.tmul_zero, add_zero,
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, mul_comm]

theorem tE_y_zero : tE q qi n (yv n 0) = (xv n 0 : V R (n + 1) ⊗[R] V R 1) := by
  rw [tE_tmul, irrepE_vbN_zero, E1_u1, TensorProduct.zero_tmul, zero_add]

theorem tE_y_succ (a : ℕ) :
    tE q qi n (yv n (a + 1))
      = (qi * qintOf q qi (n + 1 - a)) • (yv n a : V R (n + 1) ⊗[R] V R 1) + xv n (a + 1) := by
  rw [tE_tmul, irrepE_vbN, E1_u1, Kp1_u1, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul',
    smul_smul, mul_comm]

theorem tF_x (a : ℕ) :
    tF q qi n (xv n a) = qintOf q qi (a + 1) • (xv n (a + 1) : V R (n + 1) ⊗[R] V R 1)
      + (qi ^ (n + 1 - a) * q ^ a) • yv n a := by
  rw [tF_tmul, irrepF_vbN, irrepKm_vbN, F1_u0, ← TensorProduct.smul_tmul',
    ← TensorProduct.smul_tmul']

theorem tF_y (a : ℕ) :
    tF q qi n (yv n a) = qintOf q qi (a + 1) • (yv n (a + 1) : V R (n + 1) ⊗[R] V R 1) := by
  rw [tF_tmul, irrepF_vbN, F1_u1, TensorProduct.tmul_zero, add_zero, ← TensorProduct.smul_tmul']

theorem tKp_x (a : ℕ) :
    tKp q qi n (xv n a) = (q ^ (n + 1 - a) * qi ^ a * q) • (xv n a : V R (n + 1) ⊗[R] V R 1) := by
  rw [tKp, emb_tmul_apply, irrepKp_vbN, Kp1_u0, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', smul_smul, mul_comm]

theorem tKp_y (a : ℕ) :
    tKp q qi n (yv n a) = (q ^ (n + 1 - a) * qi ^ a * qi) • (yv n a : V R (n + 1) ⊗[R] V R 1) := by
  rw [tKp, emb_tmul_apply, irrepKp_vbN, Kp1_u1, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', smul_smul, mul_comm]

theorem tKm_x (a : ℕ) :
    tKm q qi n (xv n a) = (qi ^ (n + 1 - a) * q ^ a * qi) • (xv n a : V R (n + 1) ⊗[R] V R 1) := by
  rw [tKm, emb_tmul_apply, irrepKm_vbN, Km1_u0, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', smul_smul, mul_comm]

theorem tKm_y (a : ℕ) :
    tKm q qi n (yv n a) = (qi ^ (n + 1 - a) * q ^ a * q) • (yv n a : V R (n + 1) ⊗[R] V R 1) := by
  rw [tKm, emb_tmul_apply, irrepKm_vbN, Km1_u1, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', smul_smul, mul_comm]

theorem xv_out {a : ℕ} (h : n + 1 < a) : (xv n a : V R (n + 1) ⊗[R] V R 1) = 0 := by
  rw [xv, vbN_of_lt (n + 1) h, TensorProduct.zero_tmul]

theorem yv_out {a : ℕ} (h : n + 1 < a) : (yv n a : V R (n + 1) ⊗[R] V R 1) = 0 := by
  rw [yv, vbN_of_lt (n + 1) h, TensorProduct.zero_tmul]

/-- The column of the top summand `V_{n+3}`: `w_0 = x_0`, `w_{k+1} = x_{k+1} + qi^{n+1−k} y_k`. -/
noncomputable def colL (_q qi : R) (n : ℕ) : ℕ → V R (n + 1) ⊗[R] V R 1
  | 0 => xv n 0
  | k + 1 => xv n (k + 1) + qi ^ (n + 1 - k) • yv n k

/-- The column of the bottom summand `V_{n+1}`: `z_k = [k+1] x_{k+1} − q^{k+1} [n+1−k] y_k`. -/
noncomputable def colR (q qi : R) (n k : ℕ) : V R (n + 1) ⊗[R] V R 1 :=
  qintOf q qi (k + 1) • xv n (k + 1) - (q ^ (k + 1) * qintOf q qi (n + 1 - k)) • yv n k

theorem colL_F (k : ℕ) :
    tF q qi n (colL q qi n k) = qintOf q qi (k + 1) • colL q qi n (k + 1) := by
  cases k with
  | zero => simp only [colL, tF_x, zero_add, qintOf_one, one_smul, pow_zero, mul_one, Nat.sub_zero]
  | succ k =>
    simp only [colL, LinearMap.map_add, LinearMap.map_smul, tF_x, tF_y]
    by_cases h : k ≤ n
    · rw [show n + 1 - k = n - k + 1 by omega, show n + 1 - (k + 1) = n - k by omega]
      have h1 := qintOf_succ q qi (k + 1)
      match_scalars
      all_goals first | ring1 | linear_combination (-(qi ^ (n - k))) * h1
    · rw [xv_out n (show n + 1 < k + 1 + 1 by omega), yv_out n (show n + 1 < k + 1 by omega)]
      simp

theorem colL_E_zero : tE q qi n (colL q qi n 0) = 0 := tE_x_zero n

theorem colL_E (k : ℕ) :
    tE q qi n (colL q qi n (k + 1)) = qintOf q qi (n + 2 - k) • colL q qi n k := by
  cases k with
  | zero =>
    simp only [colL, LinearMap.map_add, LinearMap.map_smul, tE_x_succ, tE_y_zero, Nat.sub_zero]
    have h1 := qintOf_succ' q qi (n + 1)
    match_scalars
    all_goals first | ring1 | linear_combination h1 | linear_combination -h1
  | succ j =>
    simp only [colL, LinearMap.map_add, LinearMap.map_smul, tE_x_succ, tE_y_succ]
    by_cases h : j ≤ n
    · rw [show n + 1 - (j + 1) = n - j by omega, show n + 1 - j = n - j + 1 by omega,
        show n + 2 - (j + 1) = n - j + 1 by omega]
      have h1 := qintOf_succ' q qi (n - j)
      match_scalars
      all_goals first | ring1 | linear_combination h1 | linear_combination -h1
    · rw [xv_out n (show n + 1 < j + 1 by omega), show n + 1 - j = 0 by omega,
        show n + 2 - (j + 1) = 0 by omega, show n + 1 - (j + 1) = 0 by omega]
      simp

theorem colL_Kp (k : ℕ) :
    tKp q qi n (colL q qi n k) = (q ^ (n + 2 - k) * qi ^ k) • colL q qi n k := by
  cases k with
  | zero =>
    simp only [colL, tKp_x, Nat.sub_zero, pow_zero, mul_one]
    congr 1; ring
  | succ k =>
    simp only [colL, LinearMap.map_add, LinearMap.map_smul, tKp_x, tKp_y]
    by_cases h : k ≤ n
    · rw [show n + 1 - (k + 1) = n - k by omega, show n + 1 - k = n - k + 1 by omega,
        show n + 2 - (k + 1) = n - k + 1 by omega]
      match_scalars
      all_goals ring1
    · rw [xv_out n (show n + 1 < k + 1 by omega), show n + 1 - k = 0 by omega,
        show n + 2 - (k + 1) = 0 by omega]
      match_scalars
      all_goals ring1

theorem colL_Km (k : ℕ) :
    tKm q qi n (colL q qi n k) = (qi ^ (n + 2 - k) * q ^ k) • colL q qi n k := by
  cases k with
  | zero =>
    simp only [colL, tKm_x, Nat.sub_zero, pow_zero, mul_one]
    congr 1; ring
  | succ k =>
    simp only [colL, LinearMap.map_add, LinearMap.map_smul, tKm_x, tKm_y]
    by_cases h : k ≤ n
    · rw [show n + 1 - (k + 1) = n - k by omega, show n + 1 - k = n - k + 1 by omega,
        show n + 2 - (k + 1) = n - k + 1 by omega]
      match_scalars
      all_goals ring1
    · rw [xv_out n (show n + 1 < k + 1 by omega), show n + 1 - k = 0 by omega,
        show n + 2 - (k + 1) = 0 by omega]
      match_scalars
      all_goals ring1

theorem colR_E_zero : tE q qi n (colR q qi n 0) = 0 := by
  simp only [colR, LinearMap.map_sub, LinearMap.map_smul, tE_x_succ, tE_y_zero, qintOf_one,
    Nat.sub_zero, zero_add, pow_one]
  match_scalars
  all_goals ring1

include hqi in
theorem colR_E (k : ℕ) :
    tE q qi n (colR q qi n (k + 1)) = qintOf q qi (n - k) • colR q qi n k := by
  simp only [colR, LinearMap.map_sub, LinearMap.map_smul, tE_x_succ, tE_y_succ,
    show n + 1 - (k + 1) = n - k by omega]
  have h1 := qintOf_succ q qi (k + 1)
  match_scalars
  all_goals first
    | ring1
    | linear_combination (q * qintOf q qi (n - k)) * h1 + qintOf q qi (n - k) * qintOf q qi (k + 1) * hqi
    | linear_combination (q * qintOf q qi (n - k)) * h1 - qintOf q qi (n - k) * qintOf q qi (k + 1) * hqi
    | linear_combination (-(q * qintOf q qi (n - k))) * h1 + qintOf q qi (n - k) * qintOf q qi (k + 1) * hqi
    | linear_combination (-(q * qintOf q qi (n - k))) * h1 - qintOf q qi (n - k) * qintOf q qi (k + 1) * hqi
    | linear_combination (q ^ (k + 1) * qintOf q qi (n - k) * qintOf q qi (n + 1 - k)) * hqi
    | linear_combination (-(q ^ (k + 1) * qintOf q qi (n - k) * qintOf q qi (n + 1 - k))) * hqi

theorem colR_F (k : ℕ) :
    tF q qi n (colR q qi n k) = qintOf q qi (k + 1) • colR q qi n (k + 1) := by
  simp only [colR, LinearMap.map_sub, LinearMap.map_smul, tF_x, tF_y]
  by_cases h : k ≤ n
  · rw [show n + 1 - (k + 1) = n - k by omega, show n + 1 - k = n - k + 1 by omega]
    have h1 := qintOf_succ' q qi (n - k)
    match_scalars
    all_goals first
      | ring1
      | linear_combination (q ^ (k + 1) * qintOf q qi (k + 1)) * h1
      | linear_combination (-(q ^ (k + 1) * qintOf q qi (k + 1))) * h1
  · rw [xv_out n (show n + 1 < k + 1 + 1 by omega), yv_out n (show n + 1 < k + 1 by omega)]
    simp

include hqi in
theorem colR_Kp (k : ℕ) :
    tKp q qi n (colR q qi n k) = (q ^ (n - k) * qi ^ k) • colR q qi n k := by
  simp only [colR, LinearMap.map_sub, LinearMap.map_smul, tKp_x, tKp_y]
  by_cases h : k ≤ n
  · rw [show n + 1 - (k + 1) = n - k by omega, show n + 1 - k = n - k + 1 by omega]
    match_scalars
    all_goals first
      | ring1
      | linear_combination (q ^ (n - k) * qi ^ k * qintOf q qi (k + 1)) * hqi
      | linear_combination (-(q ^ (n - k) * qi ^ k * qintOf q qi (k + 1))) * hqi
      | linear_combination (q ^ (n - k) * qi ^ k * q ^ (k + 1) * qintOf q qi (n - k + 1)) * hqi
      | linear_combination (-(q ^ (n - k) * qi ^ k * q ^ (k + 1) * qintOf q qi (n - k + 1))) * hqi
  · rw [xv_out n (show n + 1 < k + 1 by omega), show n + 1 - k = 0 by omega, qintOf_zero]
    simp

include hqi in
theorem colR_Km (k : ℕ) :
    tKm q qi n (colR q qi n k) = (qi ^ (n - k) * q ^ k) • colR q qi n k := by
  simp only [colR, LinearMap.map_sub, LinearMap.map_smul, tKm_x, tKm_y]
  by_cases h : k ≤ n
  · rw [show n + 1 - (k + 1) = n - k by omega, show n + 1 - k = n - k + 1 by omega]
    match_scalars
    all_goals first
      | ring1
      | linear_combination (qi ^ (n - k) * q ^ k * qintOf q qi (k + 1)) * hqi
      | linear_combination (-(qi ^ (n - k) * q ^ k * qintOf q qi (k + 1))) * hqi
      | linear_combination (qi ^ (n - k) * q ^ k * q ^ (k + 1) * qintOf q qi (n - k + 1)) * hqi
      | linear_combination (-(qi ^ (n - k) * q ^ k * q ^ (k + 1) * qintOf q qi (n - k + 1))) * hqi
  · rw [xv_out n (show n + 1 < k + 1 by omega), show n + 1 - k = 0 by omega, qintOf_zero]
    simp

/-! ### The Clebsch–Gordan map -/

theorem colL_out {k : ℕ} (h : n + 2 < k) : colL q qi n k = 0 := by
  obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  rw [colL, xv_out n (by omega), yv_out n (by omega), smul_zero, add_zero]

theorem colR_out {k : ℕ} (h : n < k) : colR q qi n k = 0 := by
  rw [colR, xv_out n (by omega)]
  by_cases h' : k = n + 1
  · rw [h', show n + 1 - (n + 1) = 0 by omega, qintOf_zero]; simp
  · rw [yv_out n (by omega)]; simp

/-- A linear map out of `V_{m+1}` from the images of the weight basis. -/
noncomputable def fromVb {M : Type*} [AddCommGroup M] [Module R M] (m : ℕ) (f : ℕ → M) :
    V R m →ₗ[R] M :=
  (Pi.basisFun R (Fin (m + 1))).constr R fun j => f j

theorem fromVb_vbN {M : Type*} [AddCommGroup M] [Module R M] (m : ℕ) (f : ℕ → M)
    (hf : ∀ k, m < k → f k = 0) (k : ℕ) : fromVb (R := R) m f (vbN m k) = f k := by
  by_cases h : k ≤ m
  · rw [vbN_of_le m h, fromVb, vb, ← Pi.basisFun_apply, Module.Basis.constr_basis]
  · rw [vbN_of_lt m (by omega), LinearMap.map_zero, hf k (by omega)]

theorem ext_vbN {M : Type*} [AddCommGroup M] [Module R M] {m : ℕ} {f g : V R m →ₗ[R] M}
    (h : ∀ k, f (vbN m k) = g (vbN m k)) : f = g :=
  (Pi.basisFun R (Fin (m + 1))).ext fun j => by
    have := h j
    rwa [vbN_of_le m (Nat.le_of_lt_succ j.isLt), vb, ← Pi.basisFun_apply] at this

variable (q qi) in
/-- **The Clebsch–Gordan map** `V_{n+3} ⊕ V_{n+1} → V_{n+2} ⊗ V_2`, `v_k ↦ w_k` on the top
summand and `v_k ↦ z_k` on the bottom one. -/
noncomputable def cgMap (n : ℕ) : (V R (n + 2) × V R n) →ₗ[R] V R (n + 1) ⊗[R] V R 1 :=
  (fromVb (n + 2) (colL q qi n)).coprod (fromVb n (colR q qi n))

theorem cgMap_inl (k : ℕ) : cgMap q qi n (vbN (n + 2) k, 0) = colL q qi n k := by
  rw [cgMap, LinearMap.coprod_apply]
  dsimp only
  rw [LinearMap.map_zero, add_zero,
    fromVb_vbN _ _ (fun _ h => colL_out n h)]

theorem cgMap_inr (k : ℕ) : cgMap q qi n (0, vbN n k) = colR q qi n k := by
  rw [cgMap, LinearMap.coprod_apply]
  dsimp only
  rw [LinearMap.map_zero, zero_add,
    fromVb_vbN _ _ (fun _ h => colR_out n h)]

theorem cg_ext {M : Type*} [AddCommGroup M] [Module R M] {f g : (V R (n + 2) × V R n) →ₗ[R] M}
    (hl : ∀ k, f (vbN (n + 2) k, 0) = g (vbN (n + 2) k, 0))
    (hr : ∀ k, f (0, vbN n k) = g (0, vbN n k)) : f = g :=
  LinearMap.prod_ext (ext_vbN fun k => hl k) (ext_vbN fun k => hr k)

include hqi in
/-- **`Δ(E)` intertwines.** -/
theorem cgMap_E : tE q qi n ∘ₗ cgMap q qi n
    = cgMap q qi n ∘ₗ (irrepE q qi (n + 2)).prodMap (irrepE q qi n) := by
  refine cg_ext n (fun k => ?_) (fun k => ?_) <;>
    simp only [LinearMap.comp_apply, LinearMap.prodMap_apply, LinearMap.map_zero]
  · rw [cgMap_inl]
    cases k with
    | zero => rw [colL_E_zero, irrepE_vbN_zero, ← Prod.zero_eq_mk, LinearMap.map_zero]
    | succ k =>
      rw [colL_E, irrepE_vbN, ← smul_zero (qintOf q qi (n + 2 - k)), ← Prod.smul_mk,
        LinearMap.map_smul, cgMap_inl]
  · rw [cgMap_inr]
    cases k with
    | zero => rw [colR_E_zero, irrepE_vbN_zero, ← Prod.zero_eq_mk, LinearMap.map_zero]
    | succ k =>
      rw [colR_E hqi, irrepE_vbN, ← smul_zero (qintOf q qi (n - k)), ← Prod.smul_mk,
        LinearMap.map_smul, cgMap_inr]

/-- **`Δ(F)` intertwines.** -/
theorem cgMap_F : tF q qi n ∘ₗ cgMap q qi n
    = cgMap q qi n ∘ₗ (irrepF q qi (n + 2)).prodMap (irrepF q qi n) := by
  refine cg_ext n (fun k => ?_) (fun k => ?_) <;>
    simp only [LinearMap.comp_apply, LinearMap.prodMap_apply, LinearMap.map_zero]
  · rw [cgMap_inl, colL_F, irrepF_vbN, ← smul_zero (qintOf q qi (k + 1)), ← Prod.smul_mk,
      LinearMap.map_smul, cgMap_inl]
  · rw [cgMap_inr, colR_F, irrepF_vbN, ← smul_zero (qintOf q qi (k + 1)), ← Prod.smul_mk,
      LinearMap.map_smul, cgMap_inr]

include hqi in
/-- **`Δ(K)` intertwines.** -/
theorem cgMap_Kp : tKp q qi n ∘ₗ cgMap q qi n
    = cgMap q qi n ∘ₗ (irrepKp q qi (n + 2)).prodMap (irrepKp q qi n) := by
  refine cg_ext n (fun k => ?_) (fun k => ?_) <;>
    simp only [LinearMap.comp_apply, LinearMap.prodMap_apply, LinearMap.map_zero]
  · rw [cgMap_inl, colL_Kp, irrepKp_vbN, ← smul_zero (q ^ (n + 2 - k) * qi ^ k), ← Prod.smul_mk,
      LinearMap.map_smul, cgMap_inl]
  · rw [cgMap_inr, colR_Kp hqi, irrepKp_vbN, ← smul_zero (q ^ (n - k) * qi ^ k), ← Prod.smul_mk,
      LinearMap.map_smul, cgMap_inr]

include hqi in
/-- **`Δ(K⁻¹)` intertwines.** -/
theorem cgMap_Km : tKm q qi n ∘ₗ cgMap q qi n
    = cgMap q qi n ∘ₗ (irrepKm q qi (n + 2)).prodMap (irrepKm q qi n) := by
  refine cg_ext n (fun k => ?_) (fun k => ?_) <;>
    simp only [LinearMap.comp_apply, LinearMap.prodMap_apply, LinearMap.map_zero]
  · rw [cgMap_inl, colL_Km, irrepKm_vbN, ← smul_zero (qi ^ (n + 2 - k) * q ^ k), ← Prod.smul_mk,
      LinearMap.map_smul, cgMap_inl]
  · rw [cgMap_inr, colR_Km hqi, irrepKm_vbN, ← smul_zero (qi ^ (n - k) * q ^ k), ← Prod.smul_mk,
      LinearMap.map_smul, cgMap_inr]

include hqi in
/-- **`cgMap` is a module map** from the direct sum `V_{n+3} ⊕ V_{n+1}` to the tensor product
`V_{n+2} ⊗ V_2`, as representation data: it intertwines all four generators. -/
theorem cgMap_intertwines :
    let ρT := ((irrepEnd hqi (n + 1)).tensor hqi (irrepEnd hqi 1)).map (emb (n + 1) 1)
    let ρS := (irrepEnd hqi (n + 2)).sum (irrepEnd hqi n)
    ρT.E ∘ₗ cgMap q qi n = cgMap q qi n ∘ₗ ρS.E ∧ ρT.F ∘ₗ cgMap q qi n = cgMap q qi n ∘ₗ ρS.F ∧
      ρT.Kp ∘ₗ cgMap q qi n = cgMap q qi n ∘ₗ ρS.Kp ∧
      ρT.Km ∘ₗ cgMap q qi n = cgMap q qi n ∘ₗ ρS.Km :=
  ⟨cgMap_E hqi n, cgMap_F n, cgMap_Kp hqi n, cgMap_Km hqi n⟩

/-! ### The inverse -/

omit [CommRing R] in
theorem qintOf_add' {S : Type*} [CommRing S] (q qi : S) (a b : ℕ) :
    qintOf q qi (a + b) = q ^ a * qintOf q qi b + qi ^ b * qintOf q qi a := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [show a + 1 + b = (a + b) + 1 by omega, qintOf_succ, ih, qintOf_succ q qi a]
    have h := qintOf_mul_sub q qi b
    first
      | linear_combination (q ^ a) * h
      | linear_combination (-(q ^ a)) * h

variable (q qi) in
/-- **The inverse Clebsch–Gordan map**, defined when `[n+2]` is a unit:
`x_0 ↦ v_0`, `x_a ↦ [n+2]⁻¹ (q^a [n+2−a] v_a ⊕ qi^{n+2−a} v_{a−1})`,
`y_c ↦ [n+2]⁻¹ ([c+1] v_{c+1} ⊕ −v_c)`. -/
noncomputable def cgInv (n : ℕ) : V R (n + 1) ⊗[R] V R 1 →ₗ[R] (V R (n + 2) × V R n) :=
  (tbasis (n + 1) 1).constr R fun p =>
    if (p.2 : ℕ) = 0 then
      (if (p.1 : ℕ) = 0 then (vbN (n + 2) 0, 0) else
        Ring.inverse (qintOf q qi (n + 2)) •
          ((q ^ (p.1 : ℕ) * qintOf q qi (n + 2 - p.1)) • (vbN (n + 2) p.1, 0)
            + qi ^ (n + 2 - p.1) • (0, vbN n (p.1 - 1))))
    else
      Ring.inverse (qintOf q qi (n + 2)) •
        (qintOf q qi (p.1 + 1) • (vbN (n + 2) (p.1 + 1), 0) - (0, vbN n p.1))

theorem cgMap_cgInv (hD : IsUnit (qintOf q qi (n + 2))) :
    cgMap q qi n ∘ₗ cgInv q qi n = LinearMap.id := by
  have hDi : Ring.inverse (qintOf q qi (n + 2)) * qintOf q qi (n + 2) = 1 :=
    Ring.inverse_mul_cancel _ hD
  refine (tbasis (n + 1) 1).ext fun p => ?_
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := p
  rw [LinearMap.comp_apply, cgInv, Module.Basis.constr_basis, tbasis_apply, LinearMap.id_apply]
  have hx : (vb (n + 1) ⟨a, ha⟩ : V R (n + 1)) = vbN (n + 1) a := (vbN_of_le (n + 1) (by omega)).symm
  rw [hx]
  dsimp only
  rcases b with _ | _ | b
  · rw [if_pos rfl, show (vb 1 ⟨0, hb⟩ : V R 1) = vbN 1 0 from (vbN_of_le 1 (by omega)).symm]
    rcases a with _ | k
    · rw [if_pos rfl, cgMap_inl]; rfl
    · rw [if_neg (by omega), LinearMap.map_smul, LinearMap.map_add, LinearMap.map_smul,
        LinearMap.map_smul, cgMap_inl, cgMap_inr, colL, colR,
        show n + 2 - (k + 1) = n + 1 - k by omega, Nat.add_sub_cancel]
      have hs := qintOf_add' q qi (k + 1) (n + 1 - k)
      rw [show k + 1 + (n + 1 - k) = n + 2 by omega] at hs
      match_scalars
      all_goals first
        | ring1
        | linear_combination (-(Ring.inverse (qintOf q qi (n + 2)))) * hs + hDi
  · rw [if_neg (by omega), show (vb 1 ⟨1, hb⟩ : V R 1) = vbN 1 1 from (vbN_of_le 1 (by omega)).symm,
      LinearMap.map_smul, LinearMap.map_sub, LinearMap.map_smul, cgMap_inl, cgMap_inr, colL, colR]
    have hs := qintOf_add' q qi (a + 1) (n + 1 - a)
    rw [show a + 1 + (n + 1 - a) = n + 2 by omega] at hs
    match_scalars
    all_goals first
      | ring1
      | linear_combination (-(Ring.inverse (qintOf q qi (n + 2)))) * hs + hDi
  · omega

/-! ### The isomorphism -/

theorem cgMap_surjective (hD : IsUnit (qintOf q qi (n + 2))) :
    Function.Surjective (cgMap q qi n) := fun y =>
  ⟨cgInv q qi n y, by rw [← LinearMap.comp_apply, cgMap_cgInv n hD, LinearMap.id_apply]⟩

theorem card_cg (n : ℕ) :
    Fintype.card (Fin (n + 3) ⊕ Fin (n + 1)) = Fintype.card (Fin (n + 2) × Fin 2) := by
  simp only [Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]; ring

/-- A surjective linear map between free modules of the same finite rank is injective (Orzech). -/
theorem cgMap_injective (hD : IsUnit (qintOf q qi (n + 2))) :
    Function.Injective (cgMap q qi n) := by
  set e1 : (V R (n + 2) × V R n) ≃ₗ[R] (Fin (n + 2) × Fin 2 → R) :=
    (LinearEquiv.sumArrowLequivProdArrow (Fin (n + 3)) (Fin (n + 1)) R R).symm.trans
      (LinearEquiv.funCongrLeft R R (Fintype.equivOfCardEq (card_cg n)).symm)
  set e2 := (tbasis (R := R) (n + 1) 1).equivFun
  set g := e2.toLinearMap ∘ₗ cgMap q qi n ∘ₗ e1.symm.toLinearMap
  have hg : Function.Surjective g :=
    e2.surjective.comp ((cgMap_surjective n hD).comp e1.symm.surjective)
  have hgi := OrzechProperty.injective_of_surjective_endomorphism g hg
  intro x y hxy
  have : g (e1 x) = g (e1 y) := by
    simp only [g, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, hxy]
  exact e1.injective (hgi this)

/-- **Clebsch–Gordan over a commutative ring.** When `[n+2]` is a unit,
`V_{n+3} ⊕ V_{n+1} ≅ V_{n+2} ⊗ V_2` by `cgMap`, an isomorphism of `U_q(sl₂)`-modules
(`cgMap_E`, `cgMap_F`, `cgMap_Kp`, `cgMap_Km`) with inverse `cgInv`. -/
noncomputable def cgEquiv (hD : IsUnit (qintOf q qi (n + 2))) :
    (V R (n + 2) × V R n) ≃ₗ[R] V R (n + 1) ⊗[R] V R 1 :=
  LinearEquiv.ofBijective (cgMap q qi n) ⟨cgMap_injective n hD, cgMap_surjective n hD⟩

theorem cgEquiv_apply (hD : IsUnit (qintOf q qi (n + 2))) (x : V R (n + 2) × V R n) :
    cgEquiv n hD x = cgMap q qi n x := rfl

theorem cgInv_cgMap (hD : IsUnit (qintOf q qi (n + 2))) :
    cgInv q qi n ∘ₗ cgMap q qi n = LinearMap.id := by
  refine LinearMap.ext fun x => cgMap_injective n hD ?_
  rw [LinearMap.comp_apply, ← LinearMap.comp_apply (cgMap q qi n), cgMap_cgInv n hD,
    LinearMap.id_apply, LinearMap.id_apply]

theorem cgEquiv_symm_apply (hD : IsUnit (qintOf q qi (n + 2))) (y : V R (n + 1) ⊗[R] V R 1) :
    (cgEquiv n hD).symm y = cgInv q qi n y := by
  rw [LinearEquiv.symm_apply_eq, cgEquiv_apply, ← LinearMap.comp_apply, cgMap_cgInv n hD,
    LinearMap.id_apply]

end CG

end QOU.Mass.QuantumSl2.Alg
