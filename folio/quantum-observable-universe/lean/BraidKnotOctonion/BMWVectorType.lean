import BraidKnotOctonion.BMWRationalBase
import BraidKnotOctonion.BMWVectorKernel

/-!
# The vector `R`-matrices of `so(N)` and `sp(N)` as one family

`VecType` names the two cases. For each case, `sign` is the symmetry of the form, `weight s` the
weights of Jimbo's `R`-matrix at `q = s²`, and `twist s` the eigenvalue `r` of `Ř` on the invariant
tensor. The two cases are treated together from here on: the Birman–Murakami–Wenzl relations
(`isBMW`), the change of the base ring (`weight_map`), and the value at `s = 1` (`weight_one_sq`).
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

/-- The orthogonal and the symplectic case. -/
inductive VecType
  | so
  | sp

namespace VecType

variable {K L : Type*} [CommRing K] [CommRing L] {N : ℕ}

/-- The symmetry of the form. -/
def sign : VecType → ℤ
  | so => 1
  | sp => -1

/-- `N` is even in the symplectic case. -/
def Valid (N : ℕ) : VecType → Prop
  | so => True
  | sp => Even N

/-- Jimbo's weights. -/
def weight (s : Kˣ) : VecType → Fin N → Kˣ
  | so => soWeight s
  | sp => spWeight s

/-- The eigenvalue `r`: `q^{1−N}` and `−q^{−1−N}` for `q = s²`. -/
def twist (N : ℕ) (s : Kˣ) : VecType → Kˣ
  | so => s ^ 2 * ((s ^ 2)⁻¹) ^ N
  | sp => -(s ^ 2)⁻¹ * ((s ^ 2)⁻¹) ^ N

variable (t : VecType)

lemma sign_mul_sign : t.sign * t.sign = 1 := by cases t <;> rfl

theorem isBMW (ht : t.Valid N) (s : Kˣ) :
    IsBMW (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (t.twist N s : Kˣ).1 ((t.twist N s)⁻¹ : Kˣ).1
      (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (t.weight (N := N) s))
      (cupT (t.weight s)) (capT (t.weight s)) := by
  cases t
  · have h := so_isBMW s N
    have e : ((s ^ 2)⁻¹ : Kˣ).1 * (s ^ 2 : Kˣ).1 ^ N = ((VecType.so.twist N s)⁻¹ : Kˣ).1 := by
      rw [twist, ← Units.val_pow_eq_pow_val, ← Units.val_mul]
      congr 1; rw [mul_inv, inv_pow, inv_inv]
    rw [e] at h
    exact h
  · have h := sp_isBMW s (N := N) ht
    have e : (-(s ^ 2) : Kˣ).1 * (s ^ 2 : Kˣ).1 ^ N = ((VecType.sp.twist N s)⁻¹ : Kˣ).1 := by
      rw [twist, ← Units.val_pow_eq_pow_val, ← Units.val_mul]
      congr 1; rw [mul_inv, inv_neg, inv_pow, inv_inv, inv_inv]
    rw [e] at h
    exact h

theorem weight_map (σ : K →+* L) (s : Kˣ) (i : Fin N) :
    t.weight (Units.map σ.toMonoidHom s) i = Units.map σ.toMonoidHom (t.weight s i) := by
  have hneg (u : Kˣ) : Units.map σ.toMonoidHom (-u) = -Units.map σ.toMonoidHom u :=
    Units.ext (by simp)
  cases t <;> simp only [weight, soWeight, spWeight] <;> split_ifs <;>
    simp only [map_zpow, map_one, hneg]

theorem weight_mul_rev (ht : t.Valid N) (s : Kˣ) (i : Fin N) :
    ((t.weight s i : Kˣ) : K) * (t.weight s i.rev : Kˣ) = (t.sign : K) := by
  cases t
  · have := congrArg Units.val (soWeight_mul_rev s i)
    simpa [weight, sign] using this
  · have := congrArg Units.val (spWeight_mul_rev s ht i)
    simpa [weight, sign] using this

theorem weight_one_sq (i : Fin N) :
    ((t.weight (1 : Kˣ) i : Kˣ) : K) * (t.weight (1 : Kˣ) i : Kˣ) = 1 := by
  cases t <;> simp only [weight, soWeight, spWeight] <;> split_ifs <;> simp

end VecType

end QOU.KohnoBCD.BMWTensor
