import BraidKnotOctonion.QuantumSl2RepAlgebra
import Mathlib.LinearAlgebra.StdBasis

/-!
# The irreducible `V_{m+1}` of `U_q(sl₂)` as endomorphisms, over a commutative ring

Basis-free form of the ring irreducible `irrepOf` (matrix-to-end strangler, Layer A).  The
module is the free module `V m = Fin (m + 1) → R` with weight basis `v_j = Pi.single j 1`
(`vb`), and the four generators are endomorphisms built on that basis with `Basis.constr`:

    E v_j = [m − j + 1] v_{j−1},   F v_j = [j + 1] v_{j+1},   K^{±1} v_j = q^{±(m−2j)} v_j,

with `[k] = qintOf q qi k` (`qi` stands for `q⁻¹`, `q * qi = 1`) and `q^{m−2j}` written
`q^{m−j} qi^j`.  `irrepEnd hqi m : RepIn q qi (Module.End R (V R m))` packages them; `E` and
`F` are nilpotent of order `m + 1` (`irrepE_pow_nil`, `irrepF_pow_nil`).

Only the definitions read the basis; every statement is about elements of the ring
`Module.End R (V R m)`.

## Base ring (§7c)

`[CommRing R]`; no field, no fraction.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2

variable {R : Type*} [CommRing R]

/-- The free module `V_{m+1} = R^{m+1}`. -/
abbrev V (R : Type*) [CommRing R] (m : ℕ) := Fin (m + 1) → R

/-- The weight basis vector `v_j`. -/
abbrev vb (m : ℕ) (j : Fin (m + 1)) : V R m := Pi.single j 1

/-- The endomorphism of `V_{m+1}` with `v_j ↦ f j`. -/
noncomputable def opOn (m : ℕ) (f : Fin (m + 1) → V R m) : Module.End R (V R m) :=
  (Pi.basisFun R (Fin (m + 1))).constr R f

@[simp] theorem opOn_vb (m : ℕ) (f : Fin (m + 1) → V R m) (j : Fin (m + 1)) :
    opOn m f (vb m j) = f j := by
  rw [vb, ← Pi.basisFun_apply]
  exact (Pi.basisFun R (Fin (m + 1))).constr_basis R f j

/-- Endomorphisms of `V_{m+1}` agreeing on the weight basis are equal. -/
theorem ext_vb {m : ℕ} {f g : Module.End R (V R m)} (h : ∀ j, f (vb m j) = g (vb m j)) :
    f = g :=
  (Pi.basisFun R (Fin (m + 1))).ext fun j => by rw [Pi.basisFun_apply]; exact h j

variable (q qi : R)

/-- `E` on `V_{m+1}`: `E v_j = [m − j + 1] v_{j−1}`, `E v_0 = 0`. -/
noncomputable def irrepE (m : ℕ) : Module.End R (V R m) :=
  opOn m fun j => if h : (j : ℕ) = 0 then 0 else qintOf q qi (m - j + 1) • vb m ⟨j - 1, by omega⟩

/-- `F` on `V_{m+1}`: `F v_j = [j + 1] v_{j+1}`, `F v_m = 0`. -/
noncomputable def irrepF (m : ℕ) : Module.End R (V R m) :=
  opOn m fun j => if h : (j : ℕ) < m then qintOf q qi (j + 1) • vb m ⟨j + 1, by omega⟩ else 0

/-- `K` on `V_{m+1}`: `K v_j = q^{m−j} qi^j v_j`. -/
noncomputable def irrepKp (m : ℕ) : Module.End R (V R m) :=
  opOn m fun j => (q ^ (m - (j : ℕ)) * qi ^ (j : ℕ)) • vb m j

/-- `K⁻¹` on `V_{m+1}`: `K⁻¹ v_j = qi^{m−j} q^j v_j`. -/
noncomputable def irrepKm (m : ℕ) : Module.End R (V R m) :=
  opOn m fun j => (qi ^ (m - (j : ℕ)) * q ^ (j : ℕ)) • vb m j

variable {q qi}

theorem irrepE_vb (m : ℕ) (j : Fin (m + 1)) :
    irrepE q qi m (vb m j)
      = if h : (j : ℕ) = 0 then 0 else qintOf q qi (m - j + 1) • vb m ⟨j - 1, by omega⟩ :=
  opOn_vb m _ j

theorem irrepF_vb (m : ℕ) (j : Fin (m + 1)) :
    irrepF q qi m (vb m j)
      = if h : (j : ℕ) < m then qintOf q qi (j + 1) • vb m ⟨j + 1, by omega⟩ else 0 :=
  opOn_vb m _ j

theorem irrepKp_vb (m : ℕ) (j : Fin (m + 1)) :
    irrepKp q qi m (vb m j) = (q ^ (m - (j : ℕ)) * qi ^ (j : ℕ)) • vb m j :=
  opOn_vb m _ j

theorem irrepKm_vb (m : ℕ) (j : Fin (m + 1)) :
    irrepKm q qi m (vb m j) = (qi ^ (m - (j : ℕ)) * q ^ (j : ℕ)) • vb m j :=
  opOn_vb m _ j

/-- `E v_{j+1} = [m − j] v_j`. -/
theorem irrepE_vb_succ (m : ℕ) (j : ℕ) (hj : j + 1 < m + 1) :
    irrepE q qi m (vb m ⟨j + 1, hj⟩) = qintOf q qi (m - j) • vb m ⟨j, by omega⟩ := by
  rw [irrepE_vb, dif_neg (by simp)]
  congr 1
  · congr 1; simp only; omega

theorem irrepE_vb_zero (m : ℕ) (j : Fin (m + 1)) (h : (j : ℕ) = 0) :
    irrepE q qi m (vb m j) = 0 := by
  rw [irrepE_vb, dif_pos h]

/-- The weight identity `q^{m−j} qi^j` for the product of the `K` and `K⁻¹` eigenvalues. -/
private theorem kk_one (hqi : q * qi = 1) (a b : ℕ) :
    q ^ a * qi ^ b * (qi ^ a * q ^ b) = 1 := by
  rw [show q ^ a * qi ^ b * (qi ^ a * q ^ b) = (q * qi) ^ a * (q * qi) ^ b by ring, hqi,
    one_pow, one_pow, one_mul]

/-- `E^k v_j = 0` when `j < k`. -/
theorem irrepE_pow_vb (m : ℕ) : ∀ (k : ℕ) (j : Fin (m + 1)), (j : ℕ) < k →
    (irrepE q qi m ^ k) (vb m j) = 0 := by
  intro k
  induction k with
  | zero => intro j h; omega
  | succ k ih =>
    intro j hj
    rw [pow_succ, Module.End.mul_apply]
    obtain ⟨j, hjm⟩ := j
    cases j with
    | zero => rw [irrepE_vb_zero m _ rfl, map_zero]
    | succ j =>
      rw [irrepE_vb_succ, map_smul, ih ⟨j, by omega⟩ (by simp at hj ⊢; omega), smul_zero]

theorem irrepE_pow_nil (m : ℕ) : irrepE q qi m ^ (m + 1) = 0 :=
  ext_vb fun j => by rw [irrepE_pow_vb m (m + 1) j (by omega), LinearMap.zero_apply]

/-- `F^k v_j = 0` when `m < j + k`. -/
theorem irrepF_pow_vb (m : ℕ) : ∀ (k : ℕ) (j : Fin (m + 1)), m < (j : ℕ) + k →
    (irrepF q qi m ^ k) (vb m j) = 0 := by
  intro k
  induction k with
  | zero => intro j h; omega
  | succ k ih =>
    intro j hj
    rw [pow_succ, Module.End.mul_apply, irrepF_vb]
    split_ifs with h
    · rw [map_smul, ih ⟨j + 1, by omega⟩ (by simp; omega), smul_zero]
    · rw [map_zero]

theorem irrepF_pow_nil (m : ℕ) : irrepF q qi m ^ (m + 1) = 0 :=
  ext_vb fun j => by rw [irrepF_pow_vb m (m + 1) j (by omega), LinearMap.zero_apply]

/-- `E F v_j = [j+1][m−j] v_j`. -/
theorem irrepE_irrepF_vb (m j : ℕ) (hjm : j < m + 1) :
    irrepE q qi m (irrepF q qi m (vb m ⟨j, hjm⟩))
      = (qintOf q qi (j + 1) * qintOf q qi (m - j)) • vb m ⟨j, hjm⟩ := by
  rw [irrepF_vb]
  split_ifs with h
  · rw [map_smul, irrepE_vb_succ, smul_smul]
  · simp only at h
    rw [map_zero, show m - j = 0 by omega, qintOf_zero, mul_zero, zero_smul]

/-- `F E v_j = [m−j+1][j] v_j`. -/
theorem irrepF_irrepE_vb (m j : ℕ) (hjm : j < m + 1) :
    irrepF q qi m (irrepE q qi m (vb m ⟨j, hjm⟩))
      = (qintOf q qi (m - j + 1) * qintOf q qi j) • vb m ⟨j, hjm⟩ := by
  cases j with
  | zero => rw [irrepE_vb_zero m _ rfl, map_zero, qintOf_zero, mul_zero, zero_smul]
  | succ j =>
    rw [irrepE_vb_succ, map_smul, irrepF_vb, dif_pos (show j < m by omega), smul_smul]
    congr 1
    rw [show m - j = m - (j + 1) + 1 by omega, mul_comm]

/-- **The `(m+1)`-dimensional irreducible as endomorphisms over a commutative ring.** -/
noncomputable def irrepEnd (hqi : q * qi = 1) (m : ℕ) : RepIn q qi (Module.End R (V R m)) where
  E := irrepE q qi m
  F := irrepF q qi m
  Kp := irrepKp q qi m
  Km := irrepKm q qi m
  Kp_Km := ext_vb fun j => by
    rw [Module.End.mul_apply, irrepKm_vb, map_smul, irrepKp_vb, smul_smul, Module.End.one_apply,
      mul_comm, kk_one hqi, one_smul]
  Km_Kp := ext_vb fun j => by
    rw [Module.End.mul_apply, irrepKp_vb, map_smul, irrepKm_vb, smul_smul, Module.End.one_apply,
      kk_one hqi, one_smul]
  KE := ext_vb fun j => by
    rw [Module.End.mul_apply, Module.End.mul_apply, irrepKm_vb, map_smul, map_smul,
      LinearMap.smul_apply]
    obtain ⟨j, hjm⟩ := j
    cases j with
    | zero => rw [irrepE_vb_zero m _ rfl, map_zero, smul_zero, smul_zero]
    | succ j =>
      rw [irrepE_vb_succ, map_smul, irrepKp_vb, smul_smul, smul_smul, smul_smul]
      congr 1
      simp only
      obtain ⟨t, rfl⟩ : ∃ t, m = j + 1 + t := ⟨m - (j + 1), by omega⟩
      rw [show j + 1 + t - (j + 1) = t by omega, show j + 1 + t - j = t + 1 by omega]
      have e : (q * qi) ^ (t + j) = 1 := by rw [hqi, one_pow]
      linear_combination q ^ 2 * qintOf q qi (t + 1) * e
  KF := ext_vb fun j => by
    obtain ⟨j, hjm⟩ := j
    rw [Module.End.mul_apply, Module.End.mul_apply, irrepKm_vb, map_smul, map_smul,
      LinearMap.smul_apply, irrepF_vb]
    split_ifs with h
    · rw [map_smul, irrepKp_vb, smul_smul, smul_smul, smul_smul]
      congr 1
      simp only
      have h' : j < m := h
      obtain ⟨t, rfl⟩ : ∃ t, m = j + 1 + t := ⟨m - (j + 1), by omega⟩
      rw [show j + 1 + t - (j + 1) = t by omega, show j + 1 + t - j = t + 1 by omega]
      have e : (q * qi) ^ (t + j) = 1 := by rw [hqi, one_pow]
      linear_combination qi ^ 2 * qintOf q qi (j + 1) * e
    · rw [map_zero, smul_zero, smul_zero]
  EF := ext_vb fun j => by
    rw [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply,
      LinearMap.sub_apply, irrepKp_vb, irrepKm_vb, ← sub_smul]
    obtain ⟨j, hjm⟩ := j
    have hc := qintOf_commutator q qi (m - j) j
    have hEF := irrepE_irrepF_vb (q := q) (qi := qi) m j hjm
    have hFE := irrepF_irrepE_vb (q := q) (qi := qi) m j hjm
    rw [hEF, hFE, ← sub_smul, smul_smul]
    congr 1
    simp only
    linear_combination hc

theorem irrepEnd_E (hqi : q * qi = 1) (m : ℕ) : (irrepEnd hqi m).E = irrepE q qi m := rfl
theorem irrepEnd_F (hqi : q * qi = 1) (m : ℕ) : (irrepEnd hqi m).F = irrepF q qi m := rfl
theorem irrepEnd_Kp (hqi : q * qi = 1) (m : ℕ) : (irrepEnd hqi m).Kp = irrepKp q qi m := rfl
theorem irrepEnd_Km (hqi : q * qi = 1) (m : ℕ) : (irrepEnd hqi m).Km = irrepKm q qi m := rfl

end QOU.Mass.QuantumSl2.Alg
