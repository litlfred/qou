import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate

/-!
# The `D_{2n}` commutative algebra `f_0 ⊕ f_k` in the level-`k` Temperley–Lieb data

Kirillov–Ostrik (Adv. Math. 171 (2002), arXiv math/0101219, cited) classify the commutative
(étale) algebras in the level-`k` category of `U_q 𝔰𝔩₂` by `A`, `D_{2n}`, `E₆`, `E₈`. The
`D_{2n}` algebra is `A = f_0 ⊕ f_k` at `k = 4n − 4`. This file proves, over a commutative domain
`R` and with `ζ` a primitive `2(k+2)`-th root of unity (`ζ = ω²`, `ω` a primitive `4(k+2)`-th
root), the exact data that make `f_k` an invertible simple current of trivial twist:

* `qdim_top`: the quantum dimension of `f_k` is `[k+1] = 1`, **at every level**;
* `sMatrix_top_row`: the `S`-row of `f_k` is the vacuum row times `(−1)^j`,
  `[(k+1)(j+1)] = (−1)^j [j+1]`. So the double braiding of `f_k` with `f_j` is the sign `(−1)^j`
  (Verlinde then gives `f_k ⊗ f_k = f_0`; on labels this is `fuses_top_top`): `f_k` is local
  exactly with the even labels, and these are the labels of the `D_{2n}` local modules;
* `ribbonTwist_eq_one_iff`: the ribbon twist `θ_j = ω^{j(j+2)}` is `1` iff `4(k+2) ∣ j(j+2)`;
  for `j = k` this is `4 ∣ k` (`ribbonTwist_top_eq_one_iff`).

A connected commutative algebra `1 ⊕ g` with `g` invertible needs exactly `g ⊗ g ≅ 1`,
`dim g = 1` and `θ_g = 1` (the algebra structure is then unique up to isomorphism; standard,
e.g. Fröhlich–Fuchs–Runkel–Schweigert, simple-current extensions, cited). So the three facts
above give the `D_{2n}` algebra at `k ≡ 0 (mod 4)` and show that `k ≡ 2 (mod 4)` has none
(there `θ_k = −1`: the `D_odd` invariants are type II). At odd `k + 2` the sign-twisted `f_k`
is transparent of dimension `−1` (`TLSignTwist.sMatrix_neg_det_eq_zero_of_odd`, PR 11641):
the obstruction side of the same simple current.

The exceptional `E₆, E₈` data, the `q`-McKay spectra and the binary-icosahedral link to Bring
are in `QOU/BringsSurface/KirillovOstrikADE.lean`.
-/

namespace QOU.HeckeTemperleyLieb.KirillovOstrikDEven

open QOU.HeckeTemperleyLieb.TLRootOfUnity

variable {R : Type*} [CommRing R] [IsDomain R]

/-- The ribbon twist `θ_j = ω^{j(j+2)}` of `f_j` (Kirby–Melvin; `ω² = ζ`). -/
def ribbonTwist (ω : Rˣ) (j : ℕ) : R := ((ω ^ ((j : ℤ) * (j + 2)) : Rˣ) : R)

omit [IsDomain R] in
/-- `θ_j = 1` iff `4(k+2) ∣ j(j+2)`: the conformal weight `j(j+2)/(4(k+2))` is an integer. -/
theorem ribbonTwist_eq_one_iff {ω : Rˣ} {k : ℕ} (hω : IsPrimitiveRoot ω (4 * (k + 2))) (j : ℕ) :
    ribbonTwist ω j = 1 ↔ 4 * (k + 2) ∣ j * (j + 2) := by
  unfold ribbonTwist
  rw [Units.val_eq_one, hω.zpow_eq_one_iff_dvd]
  have : ((j : ℤ) * (j + 2)) = ((j * (j + 2) : ℕ) : ℤ) := by push_cast; ring
  rw [this]
  exact_mod_cast Int.natCast_dvd_natCast

omit [IsDomain R] in
/-- `θ_k = 1` iff `4 ∣ k`: the `D_{2n}` levels `k = 4n − 4`. -/
theorem ribbonTwist_top_eq_one_iff {ω : Rˣ} {k : ℕ} (hω : IsPrimitiveRoot ω (4 * (k + 2))) :
    ribbonTwist ω k = 1 ↔ 4 ∣ k := by
  rw [ribbonTwist_eq_one_iff hω]
  exact Nat.mul_dvd_mul_iff_right (by omega : 0 < k + 2)

/-- `(ζ − ζ⁻¹)·[m(k+2) + r] = (−1)^m (ζ − ζ⁻¹)[r]`, cleared form, via `ζ^{k+2} = −1`. -/
theorem qDelta_mul_qInt_shift {ζ : Rˣ} (k : ℕ) (hζ : IsPrimitiveRoot ζ (2 * (k + 2)))
    (n : ℕ) (m : ℕ) (r : ℤ) (hn : (n : ℤ) = m * (k + 2) + r) :
    qDelta ζ * qIntBal ζ n =
      (-1) ^ m * (((ζ ^ r : Rˣ) : R) - ((ζ ^ (-r) : Rˣ) : R)) := by
  rw [qDelta_mul_qInt]
  have hhalf : ζ ^ (k + 2) = -1 := pow_half_eq_neg_one (by omega) hζ
  have hm : ζ ^ ((m : ℤ) * (k + 2)) = (-1) ^ m := by
    rw [mul_comm, zpow_mul]
    have : ζ ^ (((k + 2 : ℕ) : ℤ)) = -1 := by rw [zpow_natCast, hhalf]
    push_cast at this
    rw [this, zpow_natCast]
  have hn' : -(n : ℤ) = -((m : ℤ) * (k + 2)) + -r := by rw [hn]; ring
  rw [hn', hn, zpow_add, zpow_add, hm, zpow_neg, hm]
  have hinv : ((-1 : Rˣ) ^ m)⁻¹ = (-1) ^ m := by
    rw [← inv_pow, inv_neg, inv_one]
  rw [hinv]
  push_cast
  ring

/-- **`dim f_k = [k+1] = 1`** at every level. -/
theorem qdim_top {ζ : Rˣ} (k : ℕ) (hζ : IsPrimitiveRoot ζ (2 * (k + 2))) :
    qIntBal ζ (k + 1) = 1 := by
  have h := qDelta_mul_qInt_shift k hζ (k + 1) 1 (-1) (by push_cast; ring)
  have hne := qDelta_ne_zero k hζ
  have hd : qDelta ζ * qIntBal ζ (k + 1) = qDelta ζ * 1 := by
    rw [h, mul_one]
    unfold qDelta
    simp only [neg_neg, zpow_neg_one, zpow_one, pow_one]
    ring
  exact mul_left_cancel₀ hne hd

/-- **Simple-current `S`-row:** `S_{k j} = [(k+1)(j+1)] = (−1)^j [j+1] = (−1)^j S_{0 j}`. -/
theorem sMatrix_top_row {ζ : Rˣ} (k : ℕ) (hζ : IsPrimitiveRoot ζ (2 * (k + 2))) (j : ℕ) :
    qIntBal ζ ((k + 1) * (j + 1)) = (-1) ^ j * qIntBal ζ (j + 1) := by
  have h := qDelta_mul_qInt_shift k hζ ((k + 1) * (j + 1)) (j + 1) (-((j : ℤ) + 1))
    (by push_cast; ring)
  have hne := qDelta_ne_zero k hζ
  apply mul_left_cancel₀ hne
  rw [h, mul_left_comm, qDelta_mul_qInt]
  simp only [neg_neg]
  push_cast
  ring

/-- Level-`k` fusion on labels: the only channel of `f_k ⊗ f_k` is `f_0`. -/
theorem fuses_top_top (k c : ℕ) :
    ((k ≤ k + c ∧ c ≤ k + k) ∧ (k + k + c) % 2 = 0 ∧ k + k + c ≤ 2 * k) ↔ c = 0 := by
  omega

end QOU.HeckeTemperleyLieb.KirillovOstrikDEven
